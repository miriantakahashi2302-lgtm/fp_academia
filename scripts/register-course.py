#!/usr/bin/env python3
"""Registra un curso completo en content/index.ts y lo marca 'complete' en el catálogo.
Uso: python3 scripts/register-course.py CS-003 CS-003-proteccion-datos-confidencialidad"""
import re, sys
code, fname = sys.argv[1], sys.argv[2]
var = code.lower().replace("-", "")
p = "content/index.ts"; s = open(p).read()
if f'./courses/{fname}"' not in s:
    s = s.replace('\n\n/**', f'\nimport {var} from "./courses/{fname}";\n\n/**', 1)
    s = re.sub(r"\[([^\]]*)\]\.map\(withShuffledOptions\)", lambda m: "[" + ", ".join(sorted(set([x.strip() for x in m.group(1).split(",")] + [var]))) + "].map(withShuffledOptions)", s)
    open(p, "w").write(s)
p = "content/catalog.ts"; s = open(p).read()
s2 = re.sub(r'(code: "' + code + r'",[^}]*?status: )"planned"', r'\1"complete"', s)
open(p, "w").write(s2)
print("ok", code, "complete" if s2 != s or f'"{code}"' in s else "?")
