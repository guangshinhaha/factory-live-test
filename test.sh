#!/bin/sh
set -eu
[ "$(sh greet.sh)" = "Hello, world" ]
[ "$(sh greet.sh Ada)" = "Hello, Ada" ]
[ "$(sh greet.sh --shout)" = "HELLO, WORLD" ]
[ "$(sh greet.sh --shout Ada)" = "HELLO, ADA" ]
# Assigning first makes set -e fail the run on a non-zero exit status.
version=$(sh greet.sh --version)
[ "$version" = "0.1.0" ]
echo "tests passed"
