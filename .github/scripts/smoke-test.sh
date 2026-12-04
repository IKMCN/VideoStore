#!/usr/bin/env bash
# Smoke test: film CRUD end to end against a running API.
# Usage: bash .github/scripts/smoke-test.sh http://localhost:5000
# Expects the database to hold the post-deployment test data (Jaws has copies).

set -uo pipefail

BASE="${1:-http://localhost:5000}/api/films"
FAILED=0
BODY_FILE=$(mktemp)

# request METHOD URL [JSON]  -> sets STATUS, and the body is in $BODY_FILE
request() {
  local method=$1 url=$2 data=${3:-}
  if [ -n "$data" ]; then
    STATUS=$(curl -s -o "$BODY_FILE" -w '%{http_code}' -X "$method" "$url" \
             -H 'Content-Type: application/json' -d "$data")
  else
    STATUS=$(curl -s -o "$BODY_FILE" -w '%{http_code}' -X "$method" "$url")
  fi
}

# check "description" EXPECTED
check() {
  if [ "$STATUS" = "$2" ]; then
    echo "PASS  $1 ($STATUS)"
  else
    echo "FAIL  $1: expected $2, got $STATUS"
    echo "      body: $(cat "$BODY_FILE")"
    FAILED=1
  fi
}

film_json() {   # film_json ID TITLE
  cat <<EOF
{"id": $1, "title": "$2", "genre": "Test", "rating": "PG",
 "releaseYear": 2000, "runningTimeMins": 90, "rentalPrice": 1.99}
EOF
}

echo "Smoke testing $BASE"

# 1. List films: the seeded data should be there
request GET "$BASE"
check "GET all films" 200
COUNT=$(jq 'length' "$BODY_FILE" 2>/dev/null || echo 0)
if [ "$COUNT" -ge 1 ]; then echo "PASS  list has $COUNT films"; else echo "FAIL  list is empty"; FAILED=1; fi

# 2. Create a film and keep its new Id
request POST "$BASE" "$(film_json 0 'CI Smoke Test Film')"
check "POST a new film" 201
NEW_ID=$(jq -r '.id' "$BODY_FILE" 2>/dev/null)
echo "      new film id: $NEW_ID"

# 3. Read it back
request GET "$BASE/$NEW_ID"
check "GET the new film by id" 200

# 4. Update it
request PUT "$BASE/$NEW_ID" "$(film_json "$NEW_ID" 'CI Smoke Test Film (updated)')"
check "PUT an update" 200
TITLE=$(jq -r '.title' "$BODY_FILE" 2>/dev/null)
if [ "$TITLE" = "CI Smoke Test Film (updated)" ]; then echo "PASS  title was updated"; else echo "FAIL  title is '$TITLE'"; FAILED=1; fi

# 5. Mismatched ids are rejected
request PUT "$BASE/$NEW_ID" "$(film_json 999999 'Wrong Id')"
check "PUT with mismatched ids" 400

# 6. Delete it, then it's gone
request DELETE "$BASE/$NEW_ID"
check "DELETE the new film" 204
request GET "$BASE/$NEW_ID"
check "GET the deleted film" 404
request DELETE "$BASE/$NEW_ID"
check "DELETE it again" 404

# 7. A film with copies in inventory can't be deleted
request GET "$BASE"
JAWS_ID=$(jq -r '.[] | select(.title == "Jaws") | .id' "$BODY_FILE" 2>/dev/null | head -n 1)
if [ -n "$JAWS_ID" ]; then
  request DELETE "$BASE/$JAWS_ID"
  check "DELETE a film with copies (Jaws)" 409
else
  echo "FAIL  Jaws not found in the test data"
  FAILED=1
fi

rm -f "$BODY_FILE"

if [ "$FAILED" -ne 0 ]; then
  echo "Smoke test FAILED"
  exit 1
fi
echo "Smoke test passed"
