#!/bin/bash
# harbor run -a oracle [--ae SOLUTION=<name>]: correct solutions must score 1, known-wrong ones 0.
set -euo pipefail
case "${SOLUTION:-formulas}" in
    formulas) python3 /solution/apply_edits.py --filled-formats-only /solution/shipped_input.xlsx /solution/golden.xlsx /mnt/spreadsheet_data/input.xlsx /mnt/spreadsheet_output/16_12_output.xlsx ;;                            # correct: the golden's formulas and formatting on the agent's input
    edits) python3 /solution/apply_edits.py --filled-formats-only /solution/shipped_input.xlsx /solution/golden.xlsx /mnt/spreadsheet_data/input.xlsx /mnt/spreadsheet_output/16_12_output.xlsx --with-constants ;;              # correct: every edit, plain values included
    unchanged) cp /mnt/spreadsheet_data/input.xlsx /mnt/spreadsheet_output/16_12_output.xlsx ;;       # wrong: the input handed back, nothing done
    blank-tables|swap-tables) python3 /solution/apply_edits.py --filled-formats-only /solution/shipped_input.xlsx /solution/golden.xlsx /mnt/spreadsheet_data/input.xlsx /mnt/spreadsheet_output/16_12_output.xlsx && python3 /solution/break_tables.py "$SOLUTION" /mnt/spreadsheet_output/16_12_output.xlsx ;;  # wrong tables
    *) echo "unknown SOLUTION=$SOLUTION" >&2; exit 2 ;;
esac
