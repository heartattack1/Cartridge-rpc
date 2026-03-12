#!/usr/bin/env bash
set -euo pipefail

rm -rf tmp
cartridge start

echo 'WebUI router1: http://localhost:8081/admin'
echo 'WebUI router2: http://localhost:8082/admin'
