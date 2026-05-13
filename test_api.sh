#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${BASE_URL:-http://localhost:8000}"

usage() {
  cat <<EOF
Usage: $0 <command> [options]

Commands:
  create   --username <u> --email <e> --first-name <f> --surname <s>
  get      --id <id>
  get-all
  delete   --id <id>

Options:
  --base-url <url>   API base URL (default: $BASE_URL)

Examples:
  $0 create --username jdoe --email john@example.com --first-name John --surname Doe
  $0 get --id 1
  $0 get-all
  $0 delete --id 1
EOF
  exit 1
}

[[ $# -lt 1 ]] && usage
COMMAND="$1"; shift

USERNAME="" EMAIL="" FIRST_NAME="" SURNAME="" ID=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --username)    USERNAME="$2";    shift 2 ;;
    --email)       EMAIL="$2";       shift 2 ;;
    --first-name)  FIRST_NAME="$2";  shift 2 ;;
    --surname)     SURNAME="$2";     shift 2 ;;
    --id)          ID="$2";          shift 2 ;;
    --base-url)    BASE_URL="$2";    shift 2 ;;
    *) echo "Unknown option: $1"; usage ;;
  esac
done

case "$COMMAND" in
  create)
    [[ -z "$USERNAME" || -z "$EMAIL" || -z "$FIRST_NAME" || -z "$SURNAME" ]] && {
      echo "Error: create requires --username, --email, --first-name, and --surname"
      exit 1
    }
    curl -s -w "\nHTTP %{http_code}\n" \
      -X POST "$BASE_URL/users/" \
      -H "Content-Type: application/json" \
      -d "{\"username\":\"$USERNAME\",\"email\":\"$EMAIL\",\"first_name\":\"$FIRST_NAME\",\"surname\":\"$SURNAME\"}" \
      | python3 -c "
import sys, json
lines = sys.stdin.read().rsplit('\n', 2)
body, status = lines[0], lines[1]
try:
    print(json.dumps(json.loads(body), indent=2))
except Exception:
    print(body)
print(status)
"
    ;;

  get)
    [[ -z "$ID" ]] && { echo "Error: get requires --id"; exit 1; }
    curl -s -w "\nHTTP %{http_code}\n" \
      "$BASE_URL/users/$ID" \
      | python3 -c "
import sys, json
lines = sys.stdin.read().rsplit('\n', 2)
body, status = lines[0], lines[1]
try:
    print(json.dumps(json.loads(body), indent=2))
except Exception:
    print(body)
print(status)
"
    ;;

  get-all)
    curl -s -w "\nHTTP %{http_code}\n" \
      "$BASE_URL/users/" \
      | python3 -c "
import sys, json
lines = sys.stdin.read().rsplit('\n', 2)
body, status = lines[0], lines[1]
try:
    print(json.dumps(json.loads(body), indent=2))
except Exception:
    print(body)
print(status)
"
    ;;

  delete)
    [[ -z "$ID" ]] && { echo "Error: delete requires --id"; exit 1; }
    HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" \
      -X DELETE "$BASE_URL/users/$ID")
    if [[ "$HTTP_CODE" == "204" ]]; then
      echo "User $ID deleted successfully."
    else
      echo "Failed to delete user $ID. HTTP $HTTP_CODE"
    fi
    ;;

  *) echo "Unknown command: $COMMAND"; usage ;;
esac
