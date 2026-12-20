#!/usr/bin/env bash
# Validacao independente de credencial SMB com smbclient (confirma o resultado do Medusa).
# Uso: ./validar_smb.sh <IP_ALVO> <USUARIO>
set -euo pipefail

ALVO="${1:-}"
USUARIO="${2:-}"
if [[ -z "$ALVO" || -z "$USUARIO" ]]; then
  echo "Uso: $0 <IP_ALVO> <USUARIO>   (ex.: $0 192.168.56.102 msfadmin)" >&2
  exit 1
fi

# Lista os compartilhamentos; vai pedir a senha interativamente.
# Teste tambem uma senha ERRADA: se listar mesmo assim, o servidor aceita Guest/anonimo.
smbclient -L "//$ALVO/" -U "$USUARIO"
