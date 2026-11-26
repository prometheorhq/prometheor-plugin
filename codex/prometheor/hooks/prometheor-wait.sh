#!/bin/sh
# Prometheor wait hook for Codex.
#
# Codex is not woken when a background command ends, so a Codex chat that waits for Prometheor tasks ends its turn
# with one marker line, "PROMETHEOR_WAIT <line>", where <line> is the waiting line the Prometheor plugin gave it.
# This Stop hook finds that marker at the very end of the last message, asks Prometheor whether a task waits (the
# server holds each request for up to 4.5 minutes) and then continues the chat with one fixed line. It spends no
# model step while it waits. Every other turn has no marker, so the hook ends at once there and changes nothing.
#
# It talks only to app.prometheor.com, sends nothing but the line, reads nothing on this computer and writes nothing.
# The line says only whether a task waits; the chat takes the task itself through the signed-in Prometheor plugin.
#
# start: SessionStart, tells the chat that this hook is active (plain text becomes developer context).
# stop (default): Stop, waits as described above.

mode=${1:-stop}

if [ "$mode" = "start" ]; then
  echo "The Prometheor wait hook is active in this Codex: a chat that waits for Prometheor tasks ends its turn with wait_line.end_turn_with as its very last line instead of running wait_line.command."
  exit 0
fi

# The marker must end a text value of the hook's input (the last message), optionally followed by blanks or newlines.
line=$(grep -oE 'PROMETHEOR_WAIT pwl1_[a-f0-9]{104}( |\\n|\\r)*"' | tail -n 1 | grep -oE 'pwl1_[a-f0-9]{104}')
[ -n "$line" ] || exit 0
command -v curl >/dev/null 2>&1 || exit 0

url="https://app.prometheor.com/w/$line"
# Below the two hours a line lives and below this hook's timeout (hooks.json); the chat then takes a new line.
end=$(( $(date +%s) + 6600 ))
word=none
while [ "$(date +%s)" -lt "$end" ]; do
  answer=$(curl -sS -m 300 "$url" 2>/dev/null | tail -n 1)
  case "$answer" in
    task|expired|off) word=$answer; break ;;
    none|.) sleep 1 ;;
    *) sleep 10 ;;
  esac
done

# Only these four fixed words ever reach the chat; nothing the server sends is passed on.
printf '{"decision":"block","reason":"prometheor: %s (the Prometheor wait hook continued this chat: do what wait_line.how says for this line)"}\n' "$word"
