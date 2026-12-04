#!/bin/bash

# Filename: check_pi_throttling.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-01T14:15:00+01:00
# Version: 1.1

# Description: This script checks the throttling status of a Raspberry Pi by
# querying the vcgencmd tool.

# Usage: ./check_pi_throttling.sh

# Bits of the value that "vcgencmd get_throttled" returns. Bits 0-3 show the
# state now; bits 16-19 show whether the same state happened since the last
# boot (printed as "Run").
UNDERVOLTED=0x1
CAPPED=0x2
THROTTLED=0x4
SOFT_TEMPLIMIT=0x8
HAS_UNDERVOLTED=0x10000
HAS_CAPPED=0x20000
HAS_THROTTLED=0x40000
HAS_SOFT_TEMPLIMIT=0x80000

# Text Colors
# Empty when NO_COLOR is set (https://no-color.org)
if [[ -n "${NO_COLOR:-}" ]]; then
  GREEN="" RED="" NC=""
else
  GREEN=$(tput setaf 2)
  RED=$(tput setaf 1)
  NC=$(tput sgr0)
fi

# Output Strings
GOOD="${GREEN}NO${NC}"
BAD="${RED}YES${NC}"

# The output is "throttled=0x...". Keep the hex value after the "=".
STATUS=$(vcgencmd get_throttled)
STATUS=${STATUS#*=}

echo -n "Status: "
((STATUS != 0)) && echo "${RED}${STATUS}${NC}" || echo "${GREEN}${STATUS}${NC}"
echo ""

echo "Undervolted:"
echo -n "Now: "
(((STATUS & UNDERVOLTED) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo -n "Run: "
(((STATUS & HAS_UNDERVOLTED) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo ""

echo "Throttled:"
echo -n "Now: "
(((STATUS & THROTTLED) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo -n "Run: "
(((STATUS & HAS_THROTTLED) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo ""

echo "Frequency Capped:"
echo -n "Now: "
(((STATUS & CAPPED) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo -n "Run: "
(((STATUS & HAS_CAPPED) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo ""

echo "Softlimit:"
echo -n "Now: "
(((STATUS & SOFT_TEMPLIMIT) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo -n "Run: "
(((STATUS & HAS_SOFT_TEMPLIMIT) != 0)) && echo "${BAD}" || echo "${GOOD}"
echo ""
