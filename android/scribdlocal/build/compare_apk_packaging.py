#!/usr/bin/env python3
"""Read-only comparison of original and test APK packaging; no authentication changes."""
import argparse
import hashlib
import json
import pathlib
import re
import subprocess
import zipfile

def sha(data):
    return hashlib.sha256(data).hexdigest()

def inspect(path, aapt, apksigner):
    with zipfile.ZipFile(path) as z:
        names = [i.filename for i in z.infolist() if not i.is_dir()]
        if len(set(names)) != len(names):
            raise ValueError("Duplicate ZIP entries: " + str(path))
        entries = {n: sha(z.read(n)) for n in names}
        dex = {}
        for n in names:
            if re.fullmatch(r"classes\d*\.dex", n):
                data = z.read(n)
                if not re.fullmatch(rb"dex\n\d{3}\x00", data[:8]):
                    raise ValueError("Invalid DEX header: " + n)
                dex[n] = data[4:7].decode()
        badging = subprocess.check_output([aapt, "dump", "badging", str(path)], text=True)
        signatures = subprocess.run([apksigner, "verify", "--print-certs", str(path)],
                                    text=True, capture_output=True)
        if signatures.returncode:
            raise ValueError("APK signature verification failed: " + str(path))
        return {
            "metadata": [l for l in badging.splitlines() if l.startswith(("package:", "sdkVersion:", "targetSdkVersion:", "native-code:"))],
            "signer_sha256": re.findall(r"certificate SHA-256 digest:\s*([0-9a-fA-F]+)", signatures.stdout),
            "dex_versions": dex,
            "entries": entries,
        }

def compare(base, candidate):
    a, b = base["entries"], candidate["entries"]
    return {
        "original_metadata": base["metadata"],
        "candidate_metadata": candidate["metadata"],
        "same_signer": bool(base["signer_sha256"]) and base["signer_sha256"] == candidate["signer_sha256"],
        "original_dex_versions": base["dex_versions"],
        "candidate_dex_versions": candidate["dex_versions"],
        "changed_entries": sorted(k for k in a.keys() & b.keys() if a[k] != b[k]),
        "added_entries": sorted(b.keys() - a.keys()),
        "removed_entries": sorted(a.keys() - b.keys()),
    }

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("original", type=pathlib.Path)
    parser.add_argument("candidate", type=pathlib.Path)
    parser.add_argument("--aapt", default="aapt")
    parser.add_argument("--apksigner", default="apksigner")
    args = parser.parse_args()
    original = inspect(args.original, args.aapt, args.apksigner)
    candidate = inspect(args.candidate, args.aapt, args.apksigner)
    print(json.dumps(compare(original, candidate), indent=2))
