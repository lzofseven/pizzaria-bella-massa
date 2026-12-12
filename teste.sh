#!/usr/bin/env bash
# Confere preços (6) e o link do botão de pedido no index.html
cd "$(dirname "$0")" || exit 1
erro=0

precos=$(grep -o 'class="price">R\$ [0-9]*' index.html | wc -l)
if [ "$precos" -eq 6 ]; then
  echo "OK: 6 preços encontrados"
else
  echo "ERRO: esperava 6 preços, achei $precos"
  erro=1
fi

if grep -E '<a[^>]*id="order"[^>]*href="https://wa\.me/5511999999999[?"]' index.html >/dev/null; then
  echo "OK: botão aponta para wa.me/5511999999999"
else
  echo "ERRO: botão não aponta para wa.me/5511999999999"
  erro=1
fi

exit $erro
