import matplotlib.pyplot as plt
from feynman import Diagram

fig, ax = plt.subplots(1,1)
diagram = Diagram(ax, draggable=True)

i1 = diagram.vertex(xy=(.15, .8), marker="")
i2 = diagram.vertex(xy=(.15, .2), marker="")
i3 = diagram.vertex(xy=(.10, .5), marker="")
v1 = diagram.vertex(xy=(.35, .5))
v2 = diagram.vertex(xy=(.65, .5))
o1 = diagram.vertex(xy=(.85, .8), marker="")
o2 = diagram.vertex(xy=(.85, .2), marker="")
o3 = diagram.vertex(xy=(.90, .5), marker="")

f1 = diagram.line(i1, v1, arrow = False)
f2 = diagram.line(i2, v1, arrow = False)
f3 = diagram.line(i3, v1, arrow = False)
w1 = diagram.line(v1, v2, arrow = False)
f4 = diagram.line(v2, o1, arrow = False)
f5 = diagram.line(v2, o2, arrow = False)
f6 = diagram.line(v2, o3, arrow = False)

opts = {"fontsize": 20}
i1.text("3", -.033, .035, **opts)
i3.text("2", -.032, 0, **opts)
i2.text("1", -.033, -.035, **opts)
o1.text("4", .034, .035, **opts)
o3.text("5", .032, 0, **opts)
o2.text("6", .034, -.035, **opts)
#w1.text(r"$W^- (k)$",              .340,  .054, **opts)

diagram.plot()
#plt.show()

fig.savefig("NLSM_6pt.pdf",dpi=300)

for drawable in (i1, i2, i3, o1, o2, o3):
    s, x, y, _ = drawable.texts[0]
    print("{:24s} {:6.3f} {:6.3f}".format(s, x, y))