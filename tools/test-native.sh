#!/usr/bin/env bash
set -euo pipefail

project=$(cd "$(dirname "$0")/.." && pwd)
lab="$project/app/tool/larp_stt"
src="$lab/src/ai/larp/sttlab"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

javac -d "$work" "$src"/{ReplayStore,StructureStore,ReminderStructurer,ReminderProposal,ReminderLedger,Romanizer}.java \
  "$lab"/test/*.java
java -cp "$work" ai.larp.sttlab.ReplayStoreTest "$work/state" "$lab/fixtures"
java -cp "$work" ai.larp.sttlab.StructureStoreTest "$work/structures"
java -cp "$work" ai.larp.sttlab.ReminderStructurerTest
java -cp "$work" ai.larp.sttlab.ReminderTest "$work/reminders"
java -cp "$work" ai.larp.sttlab.RomanizerTest
