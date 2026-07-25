#!/usr/bin/env bash
set -euo pipefail

channel="${1:-cxc}"
message_limit="${2:-20}"
codor_data_dir="${CODOR_DATA_DIR:-${HOME}/.codor}"
database="${codor_data_dir}/switchboard.sqlite"

if [[ ! "$channel" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    printf 'invalid channel: %s\n' "$channel" >&2
    exit 2
fi

if [[ ! "$message_limit" =~ ^[1-9][0-9]*$ ]] || (( message_limit > 200 )); then
    printf 'message limit must be an integer from 1 to 200\n' >&2
    exit 2
fi

if [[ ! -f "$database" ]]; then
    printf 'Codor database not found: %s\n' "$database" >&2
    exit 1
fi

printf 'Codor channel: %s\nSnapshot: %s\n\n' "$channel" "$(date --iso-8601=seconds)"

/usr/bin/sqlite3 -readonly -header -column "$database" <<SQL
SELECT handle,
       harness,
       COALESCE(model, '') AS model,
       state,
       COALESCE(purpose, '') AS purpose
FROM members
WHERE room = '$channel'
  AND kind = 'agent'
  AND removed_ts IS NULL
  AND parent IS NULL
ORDER BY CASE state
           WHEN 'running' THEN 0
           WHEN 'queued' THEN 1
           WHEN 'awaiting_input' THEN 2
           WHEN 'idle' THEN 3
           ELSE 4
         END,
         handle;

SELECT COALESCE(sender.handle, source.author) AS sender,
       COALESCE(recipient.handle, delivery.recipient) AS recipient,
       delivery.state,
       delivery.run_msg_id,
       delivery.attempt_count,
       delivery.ts
FROM deliveries AS delivery
JOIN messages AS source
  ON source.room = delivery.room
 AND source.id = delivery.message_id
LEFT JOIN members AS sender ON sender.id = source.author
LEFT JOIN members AS recipient ON recipient.id = delivery.recipient
WHERE delivery.room = '$channel'
  AND delivery.state IN ('queued', 'delivering', 'held')
ORDER BY delivery.queue_seq;

SELECT message.id,
       COALESCE(member.handle, message.author) AS author,
       message.kind,
       COALESCE(json_extract(message.run, '$.status'), '') AS run_status,
       substr(replace(message.body, char(10), ' '), 1, 240) AS summary,
       message.ts
FROM messages AS message
LEFT JOIN members AS member ON member.id = message.author
WHERE message.room = '$channel'
ORDER BY message.id DESC
LIMIT $message_limit;
SQL
