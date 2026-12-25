#!/bin/sh

# Vars
src=say.c
bin=./say
stdout_file=actual.out
stderr_file=actual.err
failed=0

# Remove any found from previous tests.
rm -f "$stdout_file" "$stderr_file"

# Build gate: stop if compilation fails, even if an old say binary exists.
if ! cc -std=c17 -Wall -Wextra -g "$src" -o "$bin"; then
    echo "Build: FAIL"
    exit 1
fi

# Fixture 1: no arguments
"$bin" > "$stdout_file" 2> "$stderr_file"
status=$?
if [ "$status" -ne 0 ]; then
    echo "no-args: FAIL (exit status $status)"
    failed=1
elif ! diff -u ../01b/fixture-1.txt "$stdout_file"; then
    echo "no-args: FAIL (stdout differs)"
    failed=1
elif [ -s "$stderr_file" ]; then
    echo "no-args: FAIL (non-empty stderr)"
    cat "$stderr_file"
    failed=1
else
    echo "no-args: PASS"
fi

# Fixture 2: one word
"$bin" Hello > "$stdout_file" 2> "$stderr_file"
status=$?
if [ "$status" -ne 0 ]; then
    echo "one-word: FAIL (exit status $status)"
    failed=1
elif ! diff -u ../01b/fixture-2.txt "$stdout_file"; then
    echo "one-word: FAIL (stdout differs)"
    failed=1
elif [ -s "$stderr_file" ]; then
    echo "one-word: FAIL (non-empty stderr)"
    cat "$stderr_file"
    failed=1
else
    echo "one-word: PASS"
fi

# Fixture 3: two words
"$bin" Hello, World! > "$stdout_file" 2> "$stderr_file"
status=$?
if [ "$status" -ne 0 ]; then
    echo "two-word: FAIL (exit status $status)"
    failed=1
elif ! diff -u ../01b/fixture-3.txt "$stdout_file"; then
    echo "two-word: FAIL (stdout differs)"
    failed=1
elif [ -s "$stderr_file" ]; then
    echo "two-word: FAIL (non-empty stderr)"
    cat "$stderr_file"
    failed=1
else
    echo "two-word: PASS"
fi

rm -f "$stdout_file" "$stderr_file"

if [ "$failed" -ne 0 ]; then
    echo "RESULT: FAIL"
    exit 1
fi

echo "RESULT: PASS"
exit 0
