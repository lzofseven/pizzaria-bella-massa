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

# Promoção de terça: valor e aviso "somente às terças"
if grep 'id="promo"' index.html | grep -q 'R\$ 39,90' && grep 'id="promo"' index.html | grep -q 'somente às terças'; then
  echo "OK: promoção de terça (R\$ 39,90, somente às terças) presente"
else
  echo "ERRO: promoção de terça (R\$ 39,90, somente às terças) ausente"
  erro=1
fi

# A promoção precisa vir antes do cabeçalho (topo da página)
promo_linha=$(grep -n 'id="promo"' index.html | head -1 | cut -d: -f1)
header_linha=$(grep -n '<header>' index.html | head -1 | cut -d: -f1)
if [ -n "$promo_linha" ] && [ -n "$header_linha" ] && [ "$promo_linha" -lt "$header_linha" ]; then
  echo "OK: promoção está no topo da página"
else
  echo "ERRO: promoção não está no topo da página"
  erro=1
fi

exit $erro
