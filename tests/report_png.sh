#!/bin/bash
# Exercise the embedded renderer without probing hardware or contacting NodeImage.
set -eu
cd "$(dirname "$0")/.."
source <(sed -n '/^Font_B=/,/^Font_LineUp=/p; /^score_bar(){/,/^}/p; /^print_report(){/,/^upload_report_image(){/{ /^upload_report_image(){/!p; }' hardware.sh)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
render_report_png --check
sample(){
    print_report "$2" >"$tmp/report"
    render_report_png "$tmp/report" "$tmp/$1.png"
}
sample single X
sample symbols "中✔✘╠═℃→$(printf '%200s')"
sample colors "${Font_Black}${Back_White}${Font_B}中$Font_Suffix$Back_Green ✔ $Font_Suffix$Back_Red ✘ $Font_Suffix"
sample cursor $'123\rA\tX\bY\n\n   '
sample bar "$(score_bar 100 0 20 40 100)"
sample extended '\033[38;5;9;48;2;10;20;30;4mX\033[0mY'
python3 - "$tmp" <<'PY'
from pathlib import Path
import sys
from PIL import Image

def read(name):
    return Image.open(Path(sys.argv[1]) / (name + '.png'))

pad = 4
w, h = (d - 2*pad for d in read('single').size)
def check(name, cols):
    im = read(name)
    assert im.size == (cols*w + 2*pad, h + 2*pad), (name, im.size)
    return im

def pixels(im, start, end):
    return set(im.crop((pad+start*w, pad, pad+end*w, pad+h)).getdata())

symbols = check('symbols', 8)
for i in range(2, 8):
    assert len(pixels(symbols, i, i+1)) > 1
colors = check('colors', 8)
assert {(0,0,0), (229,229,229)} <= pixels(colors, 0, 2)
assert pixels(colors, 4, 5) == {(0,205,0)}
assert pixels(colors, 7, 8) == {(205,0,0)}
check('cursor', 9)
bar = check('bar', 63)
assert pixels(bar, 0, 20) == {(205,0,0)}
assert pixels(bar, 20, 40) == {(205,205,0)}
assert pixels(bar, 40, 59) == {(0,205,0)}
assert len(pixels(bar, 59, 60)) > 1
extended = check('extended', 2)
assert {(255,0,0), (10,20,30)} <= pixels(extended, 0, 1)
assert (10,20,30) not in pixels(extended, 1, 2)
PY
