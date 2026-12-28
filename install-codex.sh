#!/usr/bin/env bash
# LEON com o motor Codex. O instalador e um so (install-leon.sh); este endereco continua valendo para o comando antigo:
# escolhe o Codex e passa a vez ao leon.sh, que confere a assinatura do instalador, reaproveita o que a casa ja tem e pergunta o que faltar.
# Aceita as mesmas variaveis de antes: EMAIL, NOME, GENDER, BOT_TOKEN (ou LEON_TOKEN_STDIN=1 com o token no stdin), OWNER_CHAT_ID, LEON_TROCA_MOTOR.
{ set -uo pipefail
if [ "${LEON_TOKEN_STDIN:-}" = 1 ] && [ -z "${BOT_TOKEN:-}" ]; then IFS= read -r BOT_TOKEN || true; export BOT_TOKEN="${BOT_TOKEN%$'\r'}"; fi
T="$(mktemp -d)" || exit 1; trap 'rm -rf -- "$T"' EXIT
for b in "${LEON_ESPELHO:-https://raw.githubusercontent.com/molinateston/leon-espelho/main}" "${LEON_CENTRAL:-https://licenca.leonardomolina.com.br}"; do
  curl -fsSL --max-filesize 1048576 --retry 3 --connect-timeout 20 --max-time 120 "$b/leon.sh" -o "$T/leon.sh" </dev/null 2>/dev/null \
    && grep -q '^FP_INSTALADOR=' "$T/leon.sh" && bash -n "$T/leon.sh" 2>/dev/null || continue
  ENGINE=codex LEON_ENGINE=codex bash "$T/leon.sh"; exit $?
done
echo "ERRO: nao consegui baixar o instalador do LEON (sem internet, ou o endereco fora do ar). Nada foi mexido; rode de novo daqui a pouco. suporte: https://wa.me/5511988890934" >&2
exit 1; }
