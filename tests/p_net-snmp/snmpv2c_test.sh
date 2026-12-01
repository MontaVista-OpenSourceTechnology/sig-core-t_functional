#!/bin/sh
# Author: Athmane Madjoudj <athmanem@gmail.com>
# Author: Christoph Galuschka <christoph.galuschka@chello.at>

# Skip if after CentOS 8
if [ "$centos_ver" -gt "8" ]
then
  t_Log "Snmpwal doesn't work post-c8 => SKIP"
  exit 0
fi

t_Log "Running $0 - snmpv2c test"

snmpwalk -v 2c -c public 127.0.0.1 > /dev/null 2>&1

t_CheckExitStatus $?
