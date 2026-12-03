#!/bin/sh
# greet.sh [--shout] [name]: print a greeting.
# greet.sh --version: print the version.
greet() { printf 'Hello, %s\n' "${1:-world}"; }
if [ "${1-}" = "--version" ]; then
  echo "0.1.0"
elif [ "${1-}" = "--shout" ]; then
  shift
  greet "$@" | tr '[:lower:]' '[:upper:]'
else
  greet "$@"
fi
