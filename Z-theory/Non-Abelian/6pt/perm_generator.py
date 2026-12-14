import itertools

elems = [2, 3, 4, 5, 6]
terms = [f"Zint(1,2,3,4,5,6,[p],1,{','.join(map(str, p))})" for p in itertools.permutations(elems)]

lines = []

for i in range(0, len(terms)):
    line = f"L [{terms[i]}] = " + terms[i] + ";"
    lines.append(line)

print("\n".join(lines))