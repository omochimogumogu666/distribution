#!/bin/bash
# SunnyOS Gacha: pick one random game from the ROM library and launch it.
# Runs as a Tools module (ES system "tools", /storage/.config/modules).
#
# The launch reuses ROCKNIX's own entry point with the same argument
# shape EmulationStation generates for a normal game launch:
#   /usr/bin/runemu.sh %ROM% -P%SYSTEM% --core=%CORE% --emulator=%EMULATOR%
# (see distributions/ROCKNIX/config/functions, add_es_system RUNCMD).
# Default core/emulator per system are read from the generated
# es_systems.cfg on the device (core element with default="true").
#
# UNVERIFIED (needs the real device):
#   - Whether runemu.sh behaves correctly when invoked from a Tools
#     terminal (foot) while ES is resident. ES blocks on the launched
#     process, so this is expected to work, but it has not been run.
#   - Whether an empty --controllers value is accepted. ES normally
#     passes a controller config string; runemu.sh forwards it to
#     setsettings.sh. If launching misbehaves, this is a prime suspect.
#   - Per-game core overrides set in ES are NOT honoured here; the
#     system default from es_systems.cfg is always used.

. /etc/profile

ROMS_DIR="/storage/roms"
ES_SYSTEMS="/storage/.config/emulationstation/es_systems.cfg"

# Directories under roms/ that are not game systems.
EXCLUDE_DIRS=" bios savestates screenshots themes bezels music backup ports imageviewer tools "

# Fallback extension list, used only if a system has no entry in
# es_systems.cfg. Deliberately excludes .sh/.txt/.xml/.png etc.
FALLBACK_EXTS="zip 7z gb gbc gba nes smc sfc n64 z64 v64 nds gg sms md smd 32x pce cue bin iso chd pbp cso"

echo "=== Sunny Gacha ==="

# --- Collect candidate systems and their extensions -------------------
# es_systems.cfg <extension> holds a space separated list like
# ".gb .gbc .zip .7z". We parse it with awk over the <system> block
# whose <name> matches the directory name.
system_extensions() {
  local system="$1"
  [ -f "${ES_SYSTEMS}" ] || return 1
  awk -v sys="${system}" '
    /<system>/ { buf=""; inblock=1 }
    inblock { buf = buf $0 "\n" }
    /<\/system>/ {
      if (inblock && buf ~ "<name>" sys "</name>") { print buf; exit }
      inblock=0
    }' "${ES_SYSTEMS}" | sed -n 's:.*<extension>\(.*\)</extension>.*:\1:p'
}

# Default emulator/core for a system: the <core default="true"> entry
# and the name of the <emulator> element that contains it.
system_default_core() {
  local system="$1"
  [ -f "${ES_SYSTEMS}" ] || return 1
  awk -v sys="${system}" '
    /<system>/ { buf=""; inblock=1 }
    inblock { buf = buf $0 "\n" }
    /<\/system>/ {
      if (inblock && buf ~ "<name>" sys "</name>") { print buf; exit }
      inblock=0
    }' "${ES_SYSTEMS}" | awk '
    /<emulator name="/ {
      line=$0; sub(/.*<emulator name="/, "", line); sub(/".*/, "", line); emu=line
    }
    /<core default="true">/ {
      line=$0; sub(/.*<core default="true">/, "", line); sub(/<\/core>.*/, "", line)
      print emu " " line; exit
    }'
}

# --- Build the candidate list -----------------------------------------
CANDIDATES="$(mktemp)"
trap 'rm -f "${CANDIDATES}"' EXIT

for dir in "${ROMS_DIR}"/*/; do
  system="$(basename "${dir}")"
  case "${EXCLUDE_DIRS}" in
    *" ${system} "*) continue ;;
  esac
  exts="$(system_extensions "${system}")"
  if [ -z "${exts}" ]; then
    exts=""
    for e in ${FALLBACK_EXTS}; do exts="${exts} .${e}"; done
  fi
  for ext in ${exts}; do
    # Skip script/image extensions even if a system claims them.
    case "${ext}" in
      .sh|.xml|.png|.jpg|.txt|.cfg) continue ;;
    esac
    find "${dir}" -maxdepth 1 -type f -iname "*${ext}" ! -name ".*" >>"${CANDIDATES}" 2>/dev/null
  done
done

# De-duplicate (a file can match both .zip and a second listing pass).
sort -u "${CANDIDATES}" -o "${CANDIDATES}"

TOTAL="$(wc -l <"${CANDIDATES}")"
if [ "${TOTAL}" -eq 0 ]; then
  echo "No games found under ${ROMS_DIR}."
  sleep 3
  exit 1
fi

# --- Draw one ----------------------------------------------------------
PICK_INDEX=$((RANDOM % TOTAL + 1))
ROM="$(sed -n "${PICK_INDEX}p" "${CANDIDATES}")"
SYSTEM="$(basename "$(dirname "${ROM}")")"

echo "Library: ${TOTAL} games"
echo "Today's pick: [${SYSTEM}] $(basename "${ROM}")"
sleep 2

# --- Resolve default emulator/core -------------------------------------
read -r EMULATOR CORE <<EOF
$(system_default_core "${SYSTEM}")
EOF

if [ -z "${CORE}" ] || [ -z "${EMULATOR}" ]; then
  echo "Could not find a default core for system '${SYSTEM}' in"
  echo "${ES_SYSTEMS}. Not launching."
  sleep 3
  exit 1
fi

echo "Launching with ${EMULATOR} / ${CORE} ..."
sleep 1

set_kill set "runemu.sh"
exec /usr/bin/runemu.sh "${ROM}" -P"${SYSTEM}" --core="${CORE}" --emulator="${EMULATOR}" --controllers=""
