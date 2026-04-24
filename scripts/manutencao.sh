#!/bin/bash

echo "--- INICIANDO MANUTENÇÃO DO MINT ---"

echo "1. Limpando lixo do sistema..."
sudo apt-get autoremove -y 2>/dev/null
sudo apt-get autoclean 2>/dev/null

echo "2. Status da sua zRAM (importante para os jogos):"
zramctl

echo "3. Temperatura do processador:"
# O comando sensors vem do pacote lm-sensors
sensors | grep -E 'Package id 0|Tctl|edge' || echo "Não foi possível ler a temperatura."

echo "--- TUDO PRONTO! ---"
