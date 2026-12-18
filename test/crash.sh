#!/bin/sh
# A forced crash (SIGSEGV) during the Daily's fetch must leave "crash: signal 11 while fetching ..." in the log.
B=/home/claude/q2-wordle/build/host
T=$(mktemp -d); mkdir -p $T/.wordle; cp $B/q2-wordle $T/.wordle/
cd $T
LD_PRELOAD=$B/fbshim.so FB_DUMP=$T/fb.raw FB_FINAL=$T/fb.final WORDLE_URL_BASE=file:///nonexistent/ WD_SCREEN=daily ./.wordle/q2-wordle &
P=$!
sleep 1.5; kill -SEGV $P; wait $P; echo "exit $?"
tail -2 $T/.wordle/wordle.log; cat $T/fb.final
ls /tmp/q2-wordle.input.sock /tmp/q2-devices.pad 2>/dev/null | wc -l
