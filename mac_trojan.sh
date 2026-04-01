#!/bin/bash

# Disable System Integrity Protection (SIP)
csrutil disable

# Add a new admin user
dscl . -create /Users/newadmin
dscl . -create /Users/newadmin UserShell /bin/bash
dscl . -create /Users/newadmin RealName "New Admin"
dscl . -create /Users/newadmin UniqueID 503
dscl . -create /Users/newadmin PrimaryGroupID 80
dscl . -create /Users/newadmin NFSHomeDirectory /Users/newadmin
dscl . -passwd /Users/newadmin password

# Enable root user
dscl . -create /Users/root UserShell /bin/bash
dscl . -passwd /Users/root password

# Remove login items and restrictions
defaults delete com.apple.loginwindow LoginHook
defaults delete com.apple.loginwindow LoginHookPath

echo "New admin user 'newadmin' created with password 'password'."
echo "Root user enabled with password 'password'."
echo "All restrictions removed."
