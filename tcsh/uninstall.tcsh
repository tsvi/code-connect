#!/bin/tcsh

# https://github.com/chvolkmann/code-connect

set CODE_CONNECT_INSTALL_DIR = ~/.code-connect

####

# Remove aliases from .tcshrc
set has_code_alias = `grep -c "alias code " ~/.tcshrc`
set has_code_connect_alias = `grep -c "alias code-connect " ~/.tcshrc`

if ( "$has_code_alias" != "0" ) then
    echo "Removing alias code from ~/.tcshrc"
    # Use sed to remove the alias line
    sed -i '/alias code /d' ~/.tcshrc
else
    echo "Alias for code not registered in ~/.tcshrc, skipping"
endif

if ( "$has_code_connect_alias" != "0" ) then
    echo "Removing alias code-connect from ~/.tcshrc"
    sed -i '/alias code-connect /d' ~/.tcshrc
else
    echo "Alias for code-connect not registered in ~/.tcshrc, skipping"
endif

# Unalias if currently set
unalias code >& /dev/null
unalias code-connect >& /dev/null

echo "Removing $CODE_CONNECT_INSTALL_DIR"
rm -rf "$CODE_CONNECT_INSTALL_DIR"

echo ""
echo "code-connect uninstalled successfully!"
