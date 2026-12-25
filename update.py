#!/usr/bin/env python3
"""Points every cask at its app's latest GitHub release. Run: python3 update.py (needs gh)"""
import json, pathlib, re, subprocess, sys

failed = False
for cask in sorted((pathlib.Path(__file__).parent / "Casks").glob("*.rb")):
    try:
        text = cask.read_text()
        url = re.search(r'^  url "(.+)"', text, re.M)[1]
        repo = re.match(r"https://github\.com/([^/]+/[^/]+)/", url)[1]
        release = json.loads(subprocess.check_output(["gh", "api", f"repos/{repo}/releases/latest"]))
        version = release["tag_name"].removeprefix("v")
        # These values are written into Ruby that Homebrew runs, so accept nothing unexpected.
        assert re.fullmatch(r"\d+(\.\d+)+", version), f"unexpected version {version!r}"
        wanted = url.replace("#{version}", version)
        digest = next((a["digest"] or "" for a in release["assets"] if a["browser_download_url"] == wanted), None)
        assert digest is not None, f"release {version} has no {wanted}"
        assert re.fullmatch(r"sha256:[0-9a-f]{64}", digest), f"unexpected digest {digest!r}"
        new = re.sub(r'^  version ".*"', f'  version "{version}"', text, count=1, flags=re.M)
        new = re.sub(r'^  sha256 ".*"', f'  sha256 "{digest[7:]}"', new, count=1, flags=re.M)
        if new != text:
            cask.write_text(new)
        print(cask.stem, version, "updated" if new != text else "already current")
    except Exception as e:  # one broken release must not hold back the other casks
        failed = True
        print(f"{cask.stem}: {e}", file=sys.stderr)
sys.exit(failed)
