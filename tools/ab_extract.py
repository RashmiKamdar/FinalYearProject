"""Extract an unencrypted `adb backup` (.ab) file.
Usage: py -3.13 ab_extract.py backup.ab outdir
Prints every file inside the backup and unpacks them to outdir."""
import sys, zlib, tarfile, io, os
src, out = sys.argv[1], sys.argv[2]
data = open(src, "rb").read()
lines = data.split(b"\n", 4)          # magic, version, compressed, encryption, rest
magic, ver, comp, enc, body = lines[0], lines[1], lines[2], lines[3], lines[4]
print("header:", magic.decode(), "version", ver.decode(), "compressed", comp.decode(), "encryption", enc.decode())
if enc != b"none": sys.exit("Backup is encrypted - not supported")
if comp == b"1": body = zlib.decompress(body)
os.makedirs(out, exist_ok=True)
t = tarfile.open(fileobj=io.BytesIO(body))
for m in t.getmembers(): print("%8d  %s" % (m.size, m.name))
t.extractall(out)
print("\nextracted to", out)