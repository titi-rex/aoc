#!/bin/zsh
# jour 2!

# actual = r
# next:
# r -> 6: 1 - 1: 0 + 6
# o -> 1: 2 - 1
# y -> 2: 3 - 1
# g -> 3: 4 - 1
# b -> 4: 5 - 1
# v -> 5: 6 - 1

# actual = o, ? - 2
# r -> 5: 1 - 2: -1 + 6
# o -> 6: 2 - 2: 0 + 6
# y -> 1: 3 - 2
# g -> 2: 4 - 2
# b -> 3: 5 - 2
# v -> 4: 6 - 2

# actual = b
# r -> 2: 1 - 5: -4 + 6
# o -> 3: 2 - 5: -3 + 6
# y -> 4: 3 - 5: -2
# g -> 5: 4 - 5: -1 +6
# b -> 6: 5 - 5: 0 + 6
# v -> 1: 6 - 5

declare -A wpt=(
	r 1
	o 2
	y 3
	g 4
	b 5
	v 6
)

local NEXT_VAL=0
# $1: position
# $2: target
function next() {
	local travel=$(($wpt[$2] - $wpt[$1]))

	if [[ $travel -le 0 ]]; then
		travel=$(($travel + 6))
	fi

	NEXT_VAL=$travel
}

function get_travel_distance() {

	local pos="r"
	local travel=0

	while read -u3 -k1 STEP && [[ $STEP != $'\n' ]]; do
		# echo "dbg: pos: $pos, step: $STEP, travel: $travel"

		next $pos $STEP
		travel=$(($travel + $NEXT_VAL))
		pos=$STEP

		# echo "dbg: avance: $NEXT_VAL"
		# echo

	done 3<$1

	echo $travel
}


declare -A counts=(
	r 0
	o 0
	y 0
	g 0
	b 0
	v 0
)

function repX() {
	if [[ $counts[$1] -le 0 ]]; then
		return
	fi

	printf -- "$1%.0s" {1..$counts[$1]}
}

function optimise_travel() {

	while read -u3 -k1 STEP && [[ $STEP != $'\n' ]]; do

		counts[$STEP]=$(($counts[$STEP] + 1))

	done 3<$1


# r o y g b v
# optimised order: r -> v -> b -> g -> y -> o
	repX r
	repX v
	repX b
	repX g
	repX y
	repX o
}

echo -n "Initial travel distance: "

get_travel_distance $1

optimise_travel $1 > optimised.txt

# echo "dbg: counts: ${(kv)counts}"

echo
echo -n "Optimized travel distance: "

get_travel_distance optimised.txt
