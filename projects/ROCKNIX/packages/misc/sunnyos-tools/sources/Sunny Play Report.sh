#!/bin/bash
# SunnyOS Play Report: summarise the library from the gamelist.xml
# metadata EmulationStation maintains per system (playcount /
# lastplayed / favorite are standard ES fields).
#
# Read-only: never writes anything.
#
# UNVERIFIED (needs the real device): the exact metadata fields the
# ROCKNIX ES fork writes into gamelist.xml. playcount/lastplayed are
# standard EmulationStation fields and runemu.sh's exit-code comment
# confirms ES records play count, play time and last-played on a
# clean game exit, but the XML element names on this fork have not
# been inspected on hardware yet.

. /etc/profile

ROMS_DIR="/storage/roms"
EXCLUDE_DIRS=" bios savestates screenshots themes bezels music backup ports imageviewer tools "

echo "=== Sunny Play Report ==="
echo ""

TMP="$(mktemp -d)"
trap 'rm -rf "${TMP}"' EXIT

# One line per game: playcount <TAB> lastplayed <TAB> system <TAB> name
: >"${TMP}/games.tsv"

for gl in "${ROMS_DIR}"/*/gamelist.xml; do
  [ -f "${gl}" ] || continue
  system="$(basename "$(dirname "${gl}")")"
  case "${EXCLUDE_DIRS}" in
    *" ${system} "*) continue ;;
  esac
  awk -v sys="${system}" '
    function tag(line, t,   s) {
      if (match(line, "<" t ">[^<]*</" t ">")) {
        s = substr(line, RSTART, RLENGTH)
        gsub(/<[^>]*>/, "", s)
        return s
      }
      return ""
    }
    function flush() {
      if (path != "") printf "%d\t%s\t%s\t%s\n", count, last, sys, name
      path=""; name=""; count=0; last="-"
    }
    /<game>/ { flush() }
    /<path>/ { path = tag($0, "path") }
    /<name>/ { name = tag($0, "name") }
    /<playcount>/ { count = tag($0, "playcount") }
    /<lastplayed>/ { last = tag($0, "lastplayed") }
    END { flush() }
  ' "${gl}" >>"${TMP}/games.tsv"
done

TOTAL="$(wc -l <"${TMP}/games.tsv")"
PLAYED="$(awk -F'\t' '$1 > 0' "${TMP}/games.tsv" | wc -l)"
NEVER=$((TOTAL - PLAYED))

echo "Games in gamelists : ${TOTAL}"
echo "Played at least once: ${PLAYED}"
echo "Never played        : ${NEVER}"
echo ""
echo "--- Most played ---"
sort -t "$(printf '\t')" -k1,1 -nr "${TMP}/games.tsv" | head -5 | \
  awk -F'\t' '{printf "  %sx  [%s] %s\n", $1, $3, $4}'
echo ""
echo "--- Recently played ---"
awk -F'\t' '$2 != "-"' "${TMP}/games.tsv" | sort -t "$(printf '\t')" -k2,2 -r | head -5 | \
  awk -F'\t' '{printf "  %s  [%s] %s\n", $2, $3, $4}'

echo ""
echo "Press any key / wait to return."
sleep 10
