---
name: app-creation-roadmap
description: Guia o ciclo completo de criação de um app mobile (iOS e Android), da ideia ao lançamento e pós-lançamento. Use SEMPRE que o usuário quiser criar, planejar, estimar ou lançar um app, perguntar "como se cria um app", "por onde começo", "quais as etapas", ou pedir um plano de projeto de aplicativo.
---

# Roadmap de criação de app (ideia → loja → crescimento)

Siga as fases em ordem. Em cada fase, entregue o "artefato de saída" antes de avançar.

## Fase 0 — Ideia e validação (1–2 semanas)
- Escreva em uma frase: "Para [público], que [problema], o app [nome] [solução], diferente de [alternativa]".
- Pesquise 5 concorrentes nas lojas (nota, reviews de 1–3 estrelas = oportunidades).
- Valide com 5–10 pessoas reais (conversa, landing page com lista de espera, protótipo).
- **Saída:** problema, público, 3 funções do MVP, modelo de ganho (ver `app-monetization-and-aso`).

## Fase 1 — Escopo do MVP
- Máximo 3–5 telas/fluxos essenciais. Tudo o mais vai para "v2".
- Defina métrica de sucesso (ex.: 40% dos usuários completam o fluxo principal).
- **Saída:** lista de user stories priorizadas (MoSCoW).

## Fase 2 — Design (UX/UI)
- Fluxos → wireframes → protótipo clicável (Figma) → design system mínimo.
- Use a skill `mobile-app-design-system`.
- **Saída:** protótipo aprovado, tokens (cores, tipografia, espaçamento), ícone e screenshots-base.

## Fase 3 — Stack e arquitetura
- Use a skill `app-stack-and-architecture` para escolher tecnologia e backend.
- **Saída:** decisão registrada (stack, backend, auth, pagamentos, analytics).

## Fase 4 — Desenvolvimento
- Ciclos de 1 semana, build instalável a cada ciclo (TestFlight / teste interno do Google Play).
- Segurança desde o início: skills `mobile-app-security` e `app-cybersecurity-checklist`.
- Logs de crash (Sentry/Crashlytics) e analytics desde a primeira build.

## Fase 5 — Testes
- Dispositivos reais (pelo menos 1 Android antigo, 1 iPhone pequeno, 1 tela grande), modo escuro, fonte grande, sem internet, interrupções (ligação, bateria baixa).
- Beta fechado com 10–20 pessoas. Google Play exige período de teste fechado para contas pessoais novas (confirmar regra atual no Play Console).

## Fase 6 — Publicação
- Use a skill `store-publishing-and-pricing` (contas, custos, taxas, checklists, revisão).
- Privacidade: política de privacidade pública, formulário de segurança de dados (Play) e Privacy Nutrition Labels (Apple). Veja também a skill `leis-privacidade`, se instalada.

## Fase 7 — Pós-lançamento
- Semana 1: monitore crashes, reviews e retenção D1/D7/D30; responda todas as avaliações.
- Itere em ciclos de 2 semanas. ASO contínuo (skill `app-monetization-and-aso`).

## Ordem de tempo realista (MVP simples, 1 dev)
Validação 2 sem · design 2–3 sem · desenvolvimento 6–10 sem · testes 2 sem · revisão das lojas 1–7 dias (Apple em geral 24–48 h; Google pode levar dias na 1ª vez).

## Regras
- Nunca prometa prazo ou custo sem declarar premissas.
- Não pule a Fase 0: a maior causa de fracasso é app que ninguém pediu.
- Sempre termine a resposta com "próximo passo concreto".
