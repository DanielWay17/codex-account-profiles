#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/home"

for client in omp pi; do
  cat > "$tmp/bin/$client" <<'STUB'
#!/usr/bin/env bash
printf '%s\n' "$0" "$@"
STUB
  chmod 700 "$tmp/bin/$client"
done

run() {
  PATH="$tmp/bin:$PATH" HOME="$tmp/home" CODEX_PI_PROFILE_ROOT="$tmp/pi-profiles" \
    "$root/codex-profile" "$@"
}

omp_output=$(run omp personal --model openai-codex/gpt-6-luna)
[[ "$omp_output" == "$(printf '%s\n' "$tmp/bin/omp" '--profile=codex-personal' '--model' 'openai-codex/gpt-6-luna')" ]]

pi_output=$(run pi work --resume)
[[ "$pi_output" == "$(printf '%s\n' "$tmp/bin/pi" '--agent-dir' "$tmp/pi-profiles/work" '--resume')" ]]
[[ $(stat -c '%a' "$tmp/pi-profiles/work") == 700 ]]

if run omp '../other' >/dev/null 2>&1; then
  echo 'unsafe profile name was accepted' >&2
  exit 1
fi

echo 'Profile selection, argument forwarding, private Pi directory, and invalid-name checks passed.'
