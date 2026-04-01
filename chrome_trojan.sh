#!/bin/bash

# Enable developer mode
crossystem dev_sw_boot=1
reboot

# Once in developer mode, open a crouton terminal and run:
sudo su
echo "Root access gained. You can now modify system settings."
