#!/bin/sh
# Author: Athmane Madjoudj <athmanem@gmail.com>

# Skip if after CentOS 8
if [ "$centos_ver" -gt "8" ]
then
  t_Log "Snmpwal doesn't work post-c8 => SKIP"
  exit 0
fi


t_Log "Running $0 - snmpv1 test"

snmpwalk -v 1 -c public 127.0.0.1 > /dev/null 2>&1

t_CheckExitStatus $?
