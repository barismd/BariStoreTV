"""Checks every app in apps.json: is its IPA still there, with the size and SHA-256 written down? No IPA is downloaded.
GITHUB_TOKEN is optional and only raises GitHub's limit of requests."""
import json
import os
import pathlib
import re
import sys
import urllib.parse
import urllib.request

ASSET = re.compile(r"https://github\.com/([^/]+/[^/]+)/releases/download/(.+)/([^/]+)")


def get(url, method="GET"):
    headers = {"User-Agent": "BariStoreTV"}
    if url.startswith("https://api.github.com/") and os.environ.get("GITHUB_TOKEN"):
        headers["Authorization"] = "Bearer " + os.environ["GITHUB_TOKEN"]
    return urllib.request.urlopen(urllib.request.Request(url, method=method, headers=headers), timeout=60)


def problem(app):
    at = ASSET.fullmatch(app["ipa"])
    if not at:
        size, digest = int(get(app["ipa"], "HEAD").headers["Content-Length"]), None
    else:
        repo, tag, name = at.groups()
        release = json.load(get("https://api.github.com/repos/%s/releases/tags/%s" % (repo, urllib.parse.quote(tag, safe=""))))
        asset = next((a for a in release["assets"] if a["name"] == urllib.parse.unquote(name)), None)
        if asset is None:
            return "the IPA is gone"
        size, digest = asset["size"], (asset.get("digest") or "").removeprefix("sha256:")
    if "size" in app and size != app["size"]:
        return "the size is %d now" % size
    if "sha256" in app and digest != app["sha256"]:
        return "the SHA-256 is %s now" % digest


bad = 0
for app in json.loads((pathlib.Path(__file__).resolve().parent / "apps.json").read_text("utf-8")):
    try:
        why = problem(app)
    except OSError as e:
        why = str(e)
    bad += bool(why)
    print("%-20s %s" % (app["name"], why or "ok"))
sys.exit(bool(bad))
