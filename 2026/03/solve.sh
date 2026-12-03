#!/bin/zsh
# jour 3 - yiipii!
#

# array with each input lines
# $(<$1) read inut file
# (f) split on newlines
# @ keep the split
lines=("${(@f)$(<$1)}")

H=$#lines
W=$#lines[1]
count=0
for ((y = 1; y < H + 1; y++)); do
	for ((x = 1; x < W + 1; x++)); do
		[[ ${${lines[y]}[x]} == '#' ]] || continue
		# (x, y)   (x+k, y)
		# (x, y+K) (x+k, y+k)
		for ((k = 1; y + k < W + 1 && x + k < H + 1; k++)); do
			[[ ${${lines[y]}[x+k]} == '#' ]] &&
				[[ ${${lines[y+k]}[x]} == '#' ]] &&
				[[ ${${lines[y+k]}[x+k]} == '#' ]] &&
				((count++))
		done
	done
done

echo "part one $count"
