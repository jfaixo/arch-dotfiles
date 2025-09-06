#!/usr/bin/env sh

# Define the variable that holds the last result
LAST=""
# Used to feed back the last expression
PREFILL=""
# Store the last expression
PREVIOUS=""

# Don't stop until the user hits escape or clicks off of fuzzel
while true; do
	# Add a space on the first run
	[ -z "$LAST" ] && SPACE=" "
	# Get user input
	NEXT="$(echo "" | fuzzel -l 0 --dmenu -p "${LAST}${SPACE}" --search="$PREFILL")"
	# Quit if empty
	[ -z "$NEXT" ] && exit 1
	# Copy and exit if y is entered
	[ "$NEXT" = "y" ] && wl-copy "$LAST" && exit 0

    if [ "$NEXT" = ":" ]; then
        PREFILL="$PREVIOUS"
        LAST=""
    else
	    # Pipe the expression into bc and strip off trailing zeroes
        PREVIOUS="$LAST$NEXT"
	    LAST="$(echo "$LAST$NEXT" | fend)"
        PREFILL=""
    fi
done