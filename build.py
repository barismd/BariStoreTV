"""Builds BariStoreTV.bsm from module.json, apps.json, icons, assets and logo.png.

    python3 build.py --key /path/to/module.pem

Without a key the package is unsigned. The key is an Ed25519 private key and never belongs in this folder."""
import argparse
import base64
import getpass
import hashlib
import io
import json
import pathlib
import zipfile

HERE = pathlib.Path(__file__).resolve().parent
ICONS = "https://raw.githubusercontent.com/barismd/BariStoreTV/main/icons/%s.png"
OURS = ("source", "licence")        # for README.md and check.py, not fields of a module


def manifest():
    m = json.loads((HERE / "module.json").read_text("utf-8"))
    m["icon"] = base64.b64encode((HERE / "icon.png").read_bytes()).decode()
    m["assets"] = {f.name: hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((HERE / "assets").iterdir())}
    m["featured"] = []
    for app in json.loads((HERE / "apps.json").read_text("utf-8")):
        if not (HERE / "icons" / (app["icon"] + ".png")).is_file():
            raise SystemExit("No icon for " + app["name"])
        item = {k: v for k, v in app.items() if k not in OURS}
        item.update(platform="tv", icon=ICONS % app["icon"],
                    description="%s\n\n%s\n%s" % (app["description"], app["source"], app["licence"]))
        m["featured"].append(item)
    return m


def signature(raw, path):
    from cryptography.hazmat.primitives import serialization as s
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
    pem = path.read_bytes()
    key = s.load_pem_private_key(pem, getpass.getpass("Key password: ").encode() if b"ENCRYPTED" in pem else None)
    if not isinstance(key, Ed25519PrivateKey):
        raise SystemExit("Expected an Ed25519 private key.")
    public = key.public_key().public_bytes(s.Encoding.Raw, s.PublicFormat.Raw)
    print("Signing key", hashlib.sha256(public).hexdigest())
    return json.dumps({"key": base64.b64encode(public).decode(), "signature": base64.b64encode(key.sign(raw)).decode()})


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--key", type=pathlib.Path)
    args = parser.parse_args()
    m = manifest()
    raw = json.dumps(m, ensure_ascii=False, separators=(",", ":")).encode()
    files = {"module.json": raw}
    if args.key:
        files["signature.json"] = signature(raw, args.key).encode()
    files.update({"assets/" + name: (HERE / "assets" / name).read_bytes() for name in m["assets"]})
    out = io.BytesIO()
    with zipfile.ZipFile(out, "w") as z:
        for name, data in files.items():        # the same input gives the same package
            z.writestr(zipfile.ZipInfo(name), data, zipfile.ZIP_DEFLATED)
    (HERE / "BariStoreTV.bsm").write_bytes(out.getvalue())
    print("BariStoreTV.bsm", m["version"], "signed" if args.key else "unsigned", len(m["featured"]), "apps")
    print("SHA-256", hashlib.sha256(out.getvalue()).hexdigest())


if __name__ == "__main__":
    main()
