#!/usr/bin/env python3
"""Verify XGC Debian Maintainer while preserving upstream Livox package.xml attribution."""
from pathlib import Path
import re
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
deb_script = (ROOT / ".xgc2/scripts/package_debs.sh").read_text(encoding="utf-8")
maintainers = re.findall(r"^[ \t]*Maintainer:[ \t]*(.*)$", deb_script, re.M)
assert maintainers == ["XGroundControl Maintainers <apt@xgroundcontrol.com>"], maintainers

ms = [(m.get("email"), (m.text or "").strip()) for m in ET.parse(ROOT / "livox_ros_driver/package.xml").getroot().findall("maintainer")]
assert ms == [("dev@livoxtech.com", "Livox Dev Team")], f"upstream maintainer drifted: {ms}"
print("livox-ros-driver maintainer identity check passed")
