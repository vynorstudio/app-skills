---
name: store-publishing-and-pricing
description: Publicação de apps na Google Play Store e na Apple App Store - contas de desenvolvedor, valores (taxa de inscrição e comissões), requisitos, checklist, revisão e motivos de rejeição. Use quando perguntarem quanto custa publicar app, taxas das lojas, como publicar, ou ao preparar o lançamento.
---

# Publicar nas lojas: valores e passo a passo

> Valores verificados em **18/12/2026** (Apple Developer, Apple Newsroom, MacRumors citando o blog Android Developers). **Taxas mudam**: antes de dar um número final ao usuário, reconfirme nas páginas oficiais listadas no fim.

## Custo de entrada
| Loja | Valor | Observação |
|---|---|---|
| Apple Developer Program | **US$ 99 por ano** (Enterprise: US$ 299/ano) | Obrigatório para publicar. Se não renovar, o app sai da loja. |
| Google Play Console | **US$ 25, pagamento único** | Valor histórico; não reconfirmado em 2026 nas fontes lidas, confira no Console. |

Outros custos típicos: Mac ou build na nuvem (EAS) para iOS, domínio para política de privacidade, D-U-N-S (contas de organização Apple, grátis), imposto/IOF sobre pagamentos em dólar no Brasil, e conversão do cartão.

## Comissão sobre vendas (só se o app vender algo digital)
**Apple (global):**
- Programa Small Business: **15%** se a receita (proceeds) for ≤ US$ 1 mi/ano. Acima disso, taxa padrão (historicamente **30%**; confirme).
- UE (a partir de 1º/out/2026, anúncio de 18/ago/2026): IAP da Apple **26%** (15% para a maioria dos desenvolvedores, Small Business e assinaturas após o 1º ano); pagamento alternativo 20% (10%); link externo 15% (10%); distribuição fora da loja: Core Technology Commission de 5%.

**Google Play:**
- Desde 30/jun/2026 em **EUA, Reino Unido e EEE**: **10%** sobre os primeiros US$ 1 mi/ano; acima: **20%** (novas instalações) ou **25%** (instalações existentes); **+5%** quando usa o billing do Google Play. Assinaturas recorrentes têm regra própria. Programas "Games Level Up"/"Apps Experience": 10–20%.
- Austrália, Japão e Coreia do Sul até o fim de 2026; resto do mundo até set/2027. **Até lá, em outros países (inclui Brasil) vale a tabela anterior: 15% até US$ 1 mi, 30% acima; assinaturas 15%.** Confirme na página oficial.

**Exemplo:** app com assinatura de R$ 20/mês, Brasil, receita < US$ 1 mi → você recebe ≈ R$ 17 por assinante (menos impostos).

**Apps gratuitos sem compras digitais (ou só com bens físicos/serviços reais): sem comissão.**

## Passo a passo – Google Play
1. Criar conta Play Console (pessoal ou organização; organização exige D-U-N-S). Verificação de identidade.
2. Criar app → ficha da loja (título ≤ 30, descrição curta ≤ 80, completa ≤ 4000, ícone 512×512, feature graphic 1024×500, ≥ 2 screenshots).
3. Declarações: política de privacidade (URL), Segurança dos dados, classificação etária, público-alvo, anúncios, permissões sensíveis.
4. Subir **AAB** (Android App Bundle), assinatura Play App Signing.
5. Testes: interno → fechado → produção. Contas pessoais novas têm exigência de teste fechado com testadores por período mínimo (confirme número e dias no Console).
6. Enviar para revisão.

## Passo a passo – App Store
1. Inscrever-se no Apple Developer Program (US$ 99).
2. App Store Connect → novo app (Bundle ID, nome, SKU).
3. Build via Xcode/Transporter/EAS Submit. **Enviar à App Store exige ferramentas Apple (Xcode/Transporter) ou serviço na nuvem com macOS** - o xtool serve para build/instalação em dispositivo, não substitui o envio.
4. TestFlight (teste interno e externo).
5. Metadados: nome ≤ 30, subtítulo ≤ 30, palavras-chave ≤ 100 caracteres, descrição, screenshots (6,9" obrigatório), URL de suporte e privacidade, Privacy Nutrition Labels, classificação etária.
6. Conta demo para o revisor se houver login; notas de revisão.
7. Submeter. Revisão costuma levar 24–48 h.

## Motivos comuns de rejeição
- Crash/bug na revisão; links quebrados; conta demo ausente.
- Compra digital fora do IAP/Play Billing (quando exigido).
- Sem exclusão de conta no app (obrigatório se há criação de conta).
- Sem Sign in with Apple quando há login social.
- Permissões pedidas sem explicação; política de privacidade ausente.
- Conteúdo gerado por usuário sem denúncia/bloqueio.
- Metadados enganosos, screenshots que não mostram o app.

## Fontes oficiais para reconfirmar
- https://developer.apple.com/programs/ · https://developer.apple.com/app-store/small-business-program/
- https://support.google.com/googleplay/android-developer/answer/112622
- https://android-developers.googleblog.com/2026/06/play-expanded-billing.html
