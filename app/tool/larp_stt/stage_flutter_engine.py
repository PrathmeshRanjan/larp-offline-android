#!/usr/bin/env python3
"""Stage just the ARM64 Flutter engine. The lab does not ship Vulkan validation layers."""

from pathlib import Path
import shutil
import subprocess
import sys
from zipfile import ZipFile


def main(archive, destination, ndk):
    strip = next(ndk.glob("toolchains/llvm/prebuilt/*/bin/llvm-strip*"))
    temporary = destination.with_suffix(".part")
    try:
        with ZipFile(archive) as engine, engine.open("lib/arm64-v8a/libflutter.so") as source:
            # LLVM accepts ELF input on stdin. Keep the large debug sections off disk.
            with subprocess.Popen([strip, "--strip-debug", "-o", temporary, "-"],
                                  stdin=subprocess.PIPE) as process:
                shutil.copyfileobj(source, process.stdin)
                process.stdin.close()
                if process.wait():
                    raise subprocess.CalledProcessError(process.returncode, process.args)
        temporary.replace(destination)
    finally:
        temporary.unlink(missing_ok=True)


if __name__ == "__main__":
    main(*map(Path, sys.argv[1:]))
