---
name: app-stack-and-architecture
description: Escolhe a tecnologia e a arquitetura de um app mobile (React Native/Expo, Flutter, Swift/Kotlin nativo), backend (Supabase, Firebase, API própria), autenticação, pagamentos e CI/CD. Use quando o usuário perguntar "em que linguagem fazer o app", "Expo ou nativo", ou ao iniciar o projeto técnico.
---

# Stack e arquitetura de apps

## Decisão de framework
| Situação | Escolha |
|---|---|
| Time/dev web (JS/TS), quer iOS+Android com 1 código | **React Native + Expo** (padrão recomendado) |
| UI muito customizada e animada, equipe aceita Dart | Flutter |
| Só iOS, uso profundo de APIs Apple (widgets, Live Activities, visionOS) | Swift/SwiftUI |
| Só Android, APIs profundas | Kotlin/Jetpack Compose |
| Jogo | Unity / Godot / Unreal |
| Conteúdo simples, sem hardware | PWA (mas sem presença nas lojas) |

**Padrão sugerido:** Expo (SDK atual) + TypeScript + Expo Router + EAS Build/Submit. Rode `npx create-expo-app@latest`.

## Camadas
1. **UI:** componentes + design tokens (`mobile-app-design-system`).
2. **Estado:** TanStack Query para dados do servidor; Zustand/Context para estado local.
3. **Dados:** Supabase (Postgres + Auth + Storage + RLS) ou Firebase; API própria só se necessário.
4. **Auth:** Sign in with Apple (obrigatório na App Store se houver login social de terceiros), Google, e-mail/senha ou magic link.
5. **Pagamentos:** compras digitais nas lojas **precisam** usar o billing delas (StoreKit / Google Play Billing), geralmente via RevenueCat. Bens físicos e serviços reais podem usar Stripe/Pix/Mercado Pago.
6. **Push:** Expo Notifications / FCM / APNs.
7. **Observabilidade:** Sentry ou Crashlytics + analytics (PostHog, Firebase).

## Compilando para iOS sem Mac
- Nuvem: **EAS Build** (Expo) faz o build iOS na nuvem.
- Local, em Windows/Linux: **xtool** para apps Swift/SwiftPM (veja a skill `xtool-ios-build`).

## Ambientes
dev / staging / prod, variáveis por ambiente, **segredos nunca no app** (veja `mobile-app-security`).

## CI/CD
GitHub Actions + EAS: lint → typecheck → testes → build de preview → submit manual na release.

## Estrutura de pastas (Expo Router)
```
app/            # rotas
src/components/ # UI reutilizável
src/features/   # por domínio (auth, perfil, ...)
src/lib/        # supabase, api, utils
src/theme/      # tokens
```

## Regras
- Escolha tecnologia pelo time e pelo requisito, não por moda; registre a decisão e o motivo.
- Consulte a documentação atual (Context7) antes de usar API de biblioteca.
