import json
import pathlib
import sys

root = pathlib.Path(__file__).resolve().parents[1]
d = json.loads((root / "data/dashboard_2025.json").read_text(encoding="utf-8"))
g = json.loads((root / "data/indonesia-38-provinces.geojson").read_text(encoding="utf-8"))

names = {p["name"] for p in d["provinces"]}
geo = {f["properties"]["PROVINSI"].replace("Daerah Istimewa Yogyakarta", "DI Yogyakarta") for f in g["features"]}
k2 = next(c for c in d["clusters"] if c["k"] == 2)

checks = {
    "38 provinces": len(d["provinces"]) == 38,
    "every province has a boundary": names == geo,
    "k = 2 to 8 present": [c["k"] for c in d["clusters"]] == list(range(2, 9)),
    "K-Means k = 2 splits 11 / 27": [k2["kmeans"].count(1), k2["kmeans"].count(2)] == [11, 27],
    "Ward.D2 k = 2 splits 4 / 34": [k2["ward"].count(1), k2["ward"].count(2)] == [4, 34],
    "Aceh has the highest impact score": max(d["provinces"], key=lambda p: p["s"])["name"] == "Aceh",
    "no em dash in the dashboard": "—" not in (root / "dashboard/index.html").read_text(encoding="utf-8"),
}
for name, ok in checks.items():
    print(("PASS " if ok else "FAIL ") + name)
if not all(checks.values()):
    sys.exit(1)
print("OK: data and dashboard checks passed")
