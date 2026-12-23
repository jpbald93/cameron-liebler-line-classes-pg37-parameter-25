#!/bin/bash
cd "$(dirname "$0")"
D=../../tools/dispatch.py
( python3 $D --model gpt-6.3-astra --effort high --prompt prompt_full_r3.txt --out REVIEW_ASTRA63_R3.md --max-tokens 32000 > log_r3_astra63.txt 2>&1; echo "astra r3 rc=$?" >> status_r3.txt ) &
( python3 $D --model claude-opus-5-5 --effort low --prompt prompt_full_r3.txt --out REVIEW_OPUS55_R3.md --max-tokens 32000 > log_r3_opus55.txt 2>&1; echo "opus r3 rc=$?" >> status_r3.txt ) &
( python3 $D --model claude-fable-5-2 --effort medium --prompt prompt_full_r3.txt --out REVIEW_FABLE52_R3.md --max-tokens 128000 > log_r3_fable52.txt 2>&1; echo "fable r3 rc=$?" >> status_r3.txt ) &
( python3 run_argon_full_r3.py r3 > log_r3_argon.txt 2>&1; echo "argon r3 rc=$?" >> status_r3.txt ) &
wait
