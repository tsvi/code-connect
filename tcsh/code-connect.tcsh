#!/bin/tcsh

# https://github.com/chvolkmann/code-connect

# Use this script through an alias
#   alias code-connect "/path/to/code-connect.tcsh"

~/.code-connect/bin/code_connect.py $argv:q
exit $status
