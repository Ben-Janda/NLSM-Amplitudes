import itertools

elems = [2, 3, 4, 5, 6]
terms = [f"perm({','.join(map(str, p))})" for p in itertools.permutations(elems)]

lines = []

for i in range(0, len(terms), 4):
    chunk = " + ".join(terms[i:i+4])
    prefix = "L [Z_X(1,2,3,4,5,6)] = " if i == 0 else "                     + "
    suffix = ";" if i + 4 >= len(terms) else ""
    lines.append(f"{prefix}{chunk}{suffix}")

print("\n".join(lines))