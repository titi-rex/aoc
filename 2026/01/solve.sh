#!/bin/zsh
# aoc - jour 1

# $1: file
# $2:
#   r     -> most frequent
#   empty -> least frequent
function freq3() {
	cat $1 |            # read input
		sort |            # sort so all ids are cotigent
		uniq -c |         # count repetition
		sort -n$2 |       # sort by count
		head -n 3 |       # take first 3
		awk '{print $2}'  # extract ids (drop count)
}

# 3 number mult
function mul3() {
	autoload -U zcalc

	zcalc -e "${1:-oops} * ${2:-missing 2} * ${3:-one more..}"
}

mul3 $(freq3 ids.txt r)
mul3 $(freq3 ids.txt)
