#!/bin/tcsh

# https://github.com/chvolkmann/code-connect

# Configure this variable to change the install location of code-connect
set CODE_CONNECT_INSTALL_DIR = ~/.code-connect
set CODE_CONNECT_BASE_URL = "https://raw.githubusercontent.com/chvolkmann/code-connect/main"

####

# Fancy output helpers (tcsh doesn't support tput well in scripts, using ANSI codes)
set c_cyan = "%{\033[37m%}"
set c_red = "%{\033[31m%}"
set c_magenta = "%{\033[36m%}"
set c_grey = "%{\033[90m%}"
set c_green = "%{\033[92m%}"
set c_reset = "%{\033[0m%}"

# Simpler output without colors for tcsh compatibility
alias print 'echo'
alias log 'echo'
alias error 'echo "ERROR:"'

####

# Download a file from the repository
# Usage: download-repo-file <repo_path> <output_path>

set version = `curl -sS "$CODE_CONNECT_BASE_URL/VERSION"`
echo ""
echo "code-connect v$version"
echo ""

# Download the required files from the repository

mkdir -p "$CODE_CONNECT_INSTALL_DIR/bin"

set CODE_CONNECT_PY = "$CODE_CONNECT_INSTALL_DIR/bin/code_connect.py"
echo "Downloading bin/code_connect.py from $CODE_CONNECT_BASE_URL/bin/code_connect.py"
curl -sS -o "$CODE_CONNECT_PY" "$CODE_CONNECT_BASE_URL/bin/code_connect.py"
if ( $status != 0 ) then
    echo "ERROR: Could not fetch $CODE_CONNECT_BASE_URL/bin/code_connect.py"
    exit 1
endif
chmod +x "$CODE_CONNECT_PY"

mkdir -p "$CODE_CONNECT_INSTALL_DIR/tcsh"

set CODE_TCSH = "$CODE_CONNECT_INSTALL_DIR/tcsh/code.tcsh"
echo "Downloading tcsh/code.tcsh from $CODE_CONNECT_BASE_URL/tcsh/code.tcsh"
curl -sS -o "$CODE_TCSH" "$CODE_CONNECT_BASE_URL/tcsh/code.tcsh"
if ( $status != 0 ) then
    echo "ERROR: Could not fetch $CODE_CONNECT_BASE_URL/tcsh/code.tcsh"
    exit 1
endif
chmod +x "$CODE_TCSH"

set CODE_CONNECT_TCSH = "$CODE_CONNECT_INSTALL_DIR/tcsh/code-connect.tcsh"
echo "Downloading tcsh/code-connect.tcsh from $CODE_CONNECT_BASE_URL/tcsh/code-connect.tcsh"
curl -sS -o "$CODE_CONNECT_TCSH" "$CODE_CONNECT_BASE_URL/tcsh/code-connect.tcsh"
if ( $status != 0 ) then
    echo "ERROR: Could not fetch $CODE_CONNECT_BASE_URL/tcsh/code-connect.tcsh"
    exit 1
endif
chmod +x "$CODE_CONNECT_TCSH"

echo ""

# Check if aliases already exist in .tcshrc
set has_code_alias = `grep -c "alias code " ~/.tcshrc`
set has_code_connect_alias = `grep -c "alias code-connect " ~/.tcshrc`

if ( "$has_code_alias" == "0" ) then
    echo 'alias code "'"$CODE_TCSH"'"' >> ~/.tcshrc
    echo "Adding alias code to ~/.tcshrc"
else
    echo "Alias code already registered in ~/.tcshrc, skipping"
endif

if ( "$has_code_connect_alias" == "0" ) then
    echo 'alias code-connect "'"$CODE_CONNECT_TCSH"'"' >> ~/.tcshrc
    echo "Adding alias code-connect to ~/.tcshrc"
else
    echo "Alias code-connect already registered in ~/.tcshrc, skipping"
endif

echo ""
echo "code-connect installed to $CODE_CONNECT_INSTALL_DIR successfully!"
echo ""
echo "Restart your shell or reload your .tcshrc to see the changes."
echo ""
echo "  source ~/.tcshrc"
echo ""

set local_code_binary = `which code`
if ( "$local_code_binary" != "" ) then
    echo "Local installation of code detected at $local_code_binary"
    echo "Use the code executable as you would normally."
    echo "If you want to connect to a remote VS Code session, use code-connect as a drop-in replacement for code!"
else
    echo "Use the code executable as you would normally and you will interface with an open VS Code remote session, if available."
    echo "If you want to explicitly connect to a remote VS Code session, use code-connect as a drop-in replacement for code!"
endif
