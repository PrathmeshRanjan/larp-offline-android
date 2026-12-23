#!/usr/bin/env python3
"""Score reviewed on-device receipts against the synthetic reminder cases."""
import argparse
import hashlib
import json
import re
import sys
from collections import defaultdict
from datetime import datetime
from pathlib import Path
from zoneinfo import ZoneInfo

CASES = Path(__file__).with_name("cases.json")
SHA256 = re.compile(r"[0-9a-f]{64}")
FINAL = {"proposed", "abstained", "no_speech", "transcribed"}


def digest(value):
    return isinstance(value, str) and SHA256.fullmatch(value) is not None


def due_millis(local, zone):
    if local is None:
        return None
    return int(datetime.fromisoformat(local).replace(tzinfo=zone).timestamp() * 1000)


def score(spec, receipts):
    zone = ZoneInfo(spec["capture_zone"])
    captured = due_millis(spec["capture_local"], zone)
    cases = {case["id"]: case for case in spec["cases"]}
    groups = defaultdict(list)
    experiment = {}
    audio = {}
    keys = set()
    for row in receipts:
        case_id = row["case"]
        case = cases[case_id]
        key = (row["model"], row["structurer"], row["run"], case_id)
        if key in keys:
            raise ValueError(f"Duplicate receipt: {key}")
        keys.add(key)
        if row["run"] not in {"fresh", "repeat"}:
            raise ValueError(f"Unknown run type: {key}")
        if any(not digest(row[name]) for name in ("audio_sha256", "apk_sha256", "stt_build")):
            raise ValueError(f"Expected full SHA-256 values: {key}")
        if row["airplane_mode"] is not True or row["wifi_enabled"] is not False:
            raise ValueError(f"Receipt is not from the offline protocol: {key}")
        cohort = (row["device"], row["os_build"])
        if experiment.setdefault("device", cohort) != cohort:
            raise ValueError("Score different phone/OS builds separately")
        variant = (row["apk_sha256"], row["stt_build"])
        if experiment.setdefault(row["model"], variant) != variant:
            raise ValueError(f"Model label mixes APK or STT builds: {key}")
        if audio.setdefault(case_id, row["audio_sha256"]) != row["audio_sha256"]:
            raise ValueError(f"The same case must use identical WAV bytes: {case_id}")
        stt_only = row["structurer"] == "stt-only"
        if not stt_only and (row["capture_zone"] != spec["capture_zone"] or row["captured_at_ms"] != captured):
            raise ValueError(f"Capture clock differs from the test vector: {key}")

        outcome = row["outcome"]
        allowed = {"transcribed", "no_speech", "pending"} if stt_only else FINAL - {"transcribed"} | {"pending"}
        if outcome not in allowed:
            raise ValueError(f"Unknown outcome: {key}")
        for field in ("stt_ms", "structure_ms", "pipeline_ms", "peak_rss_kib"):
            v = row.get(field)
            if v is not None and (type(v) is not int or v < 0):
                raise ValueError(f"Invalid {field}: {key}")
        expected_due = due_millis(case["due_local"], zone)
        if not case["speech"]:
            correct = outcome == "no_speech" and row.get("text") == ""
        elif stt_only:
            correct = outcome == "transcribed" and row.get("stt_content_matches_reference") is True
        elif expected_due is None:
            correct = outcome == "abstained"
        else:
            quote = row.get("quote")
            correct = (
                outcome == "proposed"
                and row.get("owner") == "self"
                and row.get("due_at_ms") == expected_due
                and row.get("action_matches_reference") is True
                and isinstance(quote, str) and bool(quote) and quote in row.get("text", "")
            )
        groups[key[:3]].append({
            "case": case_id, "passed": correct, "outcome": outcome,
            "false_proposal": outcome == "proposed" and expected_due is None,
            "stt_ms": row.get("stt_ms"), "structure_ms": row.get("structure_ms"),
            "pipeline_ms": row.get("pipeline_ms"), "peak_rss_kib": row.get("peak_rss_kib"),
        })

    return {
        "/".join(group): {
            "pass_count": sum(row["passed"] for row in rows),
            "false_proposals": sum(row["false_proposal"] for row in rows),
            "missing_cases": sorted(cases.keys() - {row["case"] for row in rows}),
            "cases": sorted(rows, key=lambda row: row["case"]),
        }
        for group, rows in sorted(groups.items())
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("receipts", type=Path, nargs="?")
    parser.add_argument("--apk", type=Path, help="print the SHA-256 of the APK used for this run")
    args = parser.parse_args()
    if args.apk:
        with args.apk.open("rb") as apk:
            print(hashlib.file_digest(apk, "sha256").hexdigest())
        return
    if not args.receipts:
        parser.error("provide a JSON-lines receipt file or --apk")
    try:
        with args.receipts.open() as file:
            rows = [json.loads(line) for line in file if line.strip()]
        if not rows:
            raise ValueError("No receipts")
        print(json.dumps(score(json.loads(CASES.read_text()), rows), indent=2))
    except (ValueError, KeyError, TypeError) as error:
        sys.exit(str(error))


if __name__ == "__main__":
    main()
