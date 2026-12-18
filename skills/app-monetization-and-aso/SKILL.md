---
name: app-monetization-and-aso
description: Monetização de apps (assinatura, compra única, anúncios, freemium, B2B) e ASO (otimização para lojas), métricas de crescimento e retenção. Use ao definir como o app ganha dinheiro, precificar, escrever título/palavras-chave/screenshots, ou analisar métricas.
---

# Monetização, ASO e crescimento

## Modelos de ganho
| Modelo | Quando usar | Cuidado |
|---|---|---|
| Assinatura (mensal/anual) | Valor contínuo (conteúdo, saúde, produtividade) | Teste grátis 3–7 dias; mostre preço claro; facilite cancelar |
| Compra única | Utilitários, ferramentas | Sem receita recorrente |
| Freemium | Base grande, upgrade por limite/recurso | Defina bem o que é grátis |
| Anúncios (AdMob) | Muito volume, jogos casuais | Prejudica UX; exige consentimento (LGPD/GDPR) |
| Comissão/marketplace | Intermediação de bens físicos/serviços | Fora do IAP quando é bem físico |
| B2B / SaaS com app | Cobrança fora do app | Não direcione compra digital para fora onde a loja proíbe |

## Precificação
- Teste 3 preços (A/B). Plano anual com ~30–40% de desconto vs. mensal.
- Mostre o preço local; use RevenueCat para assinaturas multi-loja.
- Lembre da comissão (veja `store-publishing-and-pricing`): receita líquida = preço × (1 − comissão) − impostos.

## ASO (loja)
- **Título + subtítulo:** palavra-chave principal + benefício. Não encher de palavras.
- **Apple:** campo de palavras-chave de 100 caracteres, separadas por vírgula, sem repetir título.
- **Google:** descrição completa indexa; use a palavra-chave naturalmente.
- **Ícone e 3 primeiros screenshots** decidem a conversão; teste variações (Custom Product Pages / Store Listing Experiments).
- Avaliações: peça no momento de sucesso (API nativa de review), nunca no 1º uso.
- Localize (pt-BR, en, es) título, descrição e screenshots.

## Métricas (comece a medir antes de lançar)
- Aquisição: visualizações → instalações (conversão da loja 25–35% é saudável).
- Ativação: % que completa o fluxo principal em 24 h.
- Retenção: D1 ≥ 25%, D7 ≥ 10%, D30 ≥ 5% (referências gerais; variam por categoria).
- Receita: conversão grátis→pago, ARPU, churn, LTV vs. CAC.
- Qualidade: taxa de crash-free sessions ≥ 99,5%.

## Privacidade e anúncios
Declare coleta de dados nas lojas e peça consentimento onde exigido (ATT na Apple para rastreamento, LGPD/GDPR). Use a skill `leis-privacidade`.

## Plano dos primeiros 30 dias
Semana 1: lançamento suave + correção de bugs · Semana 2: pedir reviews, ajustar ASO · Semana 3: testar preço/paywall · Semana 4: decidir canal de aquisição que funcionou.
