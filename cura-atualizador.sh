#!/usr/bin/env bash
# Aposentado na 2.7.31: consertava o atualizador das releases 2.4.14 a 2.4.19, mas o pino dele parou na 2.4.48 e toda execucao abortava.
# O arquivo e a rota da central ficam (publicador, manifesto e espelho os exigem) e so apontam o caminho que funciona. Nao mexe em nada.
cat >&2 <<'AVISO'
Este conserto foi aposentado e não mudou nada nesta máquina.
Para liberar a atualização do LEON, rode o instalador de novo. Suas conversas, memória e configuração ficam:
  curl -fsSL https://raw.githubusercontent.com/molinateston/leon-espelho/main/leon.sh | bash
AVISO
exit 1
