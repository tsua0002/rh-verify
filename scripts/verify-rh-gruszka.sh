#!/usr/bin/env bash
# Rejoue la preuve Lean de RH (export Alpöge) avec le checker indépendant Gruszka.
# Cible : macOS Apple Silicon. Prérequis : git, Rust (rustup), ~8 Go libres.
# Produit un reçu horodaté dans $WORK/receipt.md.
set -euo pipefail

WORK="${WORK:-$HOME/rh-verify}"
WORKERS="${WORKERS:-8}"                      # 8 comme le run de référence ; monter ensuite si voulu
GRUSZKA_REPO="https://github.com/jasisz/gruszka"
GRUSZKA_COMMIT="edd7d47521626f959f23af9a418c32718009d2a9"   # 0.1.1, « the whole RH export is checked »
SUSZ_URL="https://huggingface.co/datasets/jasisz/susz/resolve/main/susz-0.1/rh-alpoge-5ea74b91.susz"
SUSZ_FILE="rh-alpoge-5ea74b91.susz"
SUSZ_SHA256="a5b17c25c97daf1ab1ed69addc1a0be09f1ccdd122e718c3a7670d9044d7aceb"
EXPORT_SHA256="5ea74b912147c5c93cc2b6d70cc727cf908df2f62ac6a20480a3fa02f6be244e"  # NDJSON source, pour le reçu

mkdir -p "$WORK" && cd "$WORK"
echo "== Espace disque disponible"; df -h "$WORK" | tail -1

# 1. Checker, épinglé sur un commit
if [ ! -d gruszka ]; then git clone "$GRUSZKA_REPO" gruszka; fi
git -C gruszka fetch --quiet origin
git -C gruszka checkout --quiet "$GRUSZKA_COMMIT"
( cd gruszka && cargo build --release )
BIN="$WORK/gruszka/target/release/gruszka"

# 2. Entrée, vérifiée par hash avant tout usage
if [ ! -f "$SUSZ_FILE" ]; then curl -L --fail -C - -o "$SUSZ_FILE" "$SUSZ_URL"; fi
ACTUAL_SHA=$(shasum -a 256 "$SUSZ_FILE" | awk '{print $1}')
SIZE=$(stat -f %z "$SUSZ_FILE")
echo "== SHA-256 Susz : $ACTUAL_SHA ($SIZE octets)"
if [ "$ACTUAL_SHA" != "$SUSZ_SHA256" ]; then
  echo "ERREUR : hash inattendu, arrêt." >&2; exit 1
fi

# 3. Run complet (pas de --only), avec temps et pic mémoire
LOG="$WORK/gruszka-run-$(date -u +%Y%m%dT%H%M%SZ).log"
set +e
/usr/bin/time -l "$BIN" "$SUSZ_FILE" "$WORKERS" > "$LOG" 2>&1
STATUS=$?
set -e
echo "== Code de sortie : $STATUS"; tail -40 "$LOG"

# 4. Reçu
{
  echo "# Reçu de vérification RH (Gruszka)"
  echo
  echo "- Date (UTC) : $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Machine : $(sysctl -n machdep.cpu.brand_string), $(( $(sysctl -n hw.memsize) / 1073741824 )) Go RAM, macOS $(sw_vers -productVersion)"
  echo "- Rust : $(rustc --version)"
  echo "- Gruszka : $GRUSZKA_REPO @ $(git -C gruszka rev-parse HEAD)"
  echo "- Entrée : $SUSZ_FILE, $SIZE octets, SHA-256 $ACTUAL_SHA"
  echo "- Export NDJSON source déclaré (métadonnées HF) : SHA-256 $EXPORT_SHA256"
  echo "- Workers : $WORKERS"
  echo "- Code de sortie : $STATUS"
  echo "- Temps réel et pic mémoire : voir « real » et « maximum resident set size » ci-dessous"
  echo
  echo '```'
  tail -40 "$LOG"
  echo '```'
} > "$WORK/receipt.md"
echo "== Reçu écrit dans $WORK/receipt.md"
exit "$STATUS"
