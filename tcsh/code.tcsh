#!/bin/tcsh

# https://github.com/chvolkmann/code-connect

# Use this script through an alias
#   alias code "/path/to/code.tcsh"

set local_code_executable = `which code`
if ( "$local_code_executable" != "" && ! ( $?SSH_CLIENT || $?SSH_TTY ) ) then
    # code is in the PATH and we're not in an SSH session, use that binary instead of the code-connect
    $local_code_executable $argv:q
else
    # code not locally installed, use code-connect
    ~/.code-connect/bin/code_connect.py $argv:q
endif
