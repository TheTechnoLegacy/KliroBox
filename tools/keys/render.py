# renders the capacitive key strips (tools/keys/*.svg) into assets/keys; run from the project root
import cairosvg
for n in ("one", "dream", "s"):
    cairosvg.svg2png(url="tools/keys/%s.svg" % n, write_to="assets/keys/%s.png" % n)
