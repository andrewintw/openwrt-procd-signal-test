#!/bin/sh

handle_signal() {
    local sig="$1"
    echo "========= [TRAP] Received signal: $sig =========" >> /tmp/mytest.log
    exit 0
}

# Define traps to catch the signals
trap 'handle_signal arg-TERM'    TERM 
trap 'handle_signal arg-SIGINT'  INT
trap 'handle_signal arg-SIGHUP'  HUP
trap 'handle_signal arg-SIGKILL' KILL

echo "Service started at $(date +'%H:%M:%S'), PID: $$" > /tmp/mytest.log

# Loop with background sleep and wait to allow immediate trap handling
while true; do
    sleep 1 &
    wait $!
done
