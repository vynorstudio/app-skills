---
name: mobile-app-security
description: Segurança de apps mobile baseada em OWASP MASVS/MASTG - armazenamento seguro, autenticação, rede, ofuscação, permissões, deep links, privacidade e testes. Use ao criar, revisar ou auditar a segurança de qualquer app iOS/Android/React Native/Expo, antes de publicar.
---

# Segurança de app mobile (OWASP MASVS)

Regra de ouro: **tudo que está dentro do app pode ser extraído**. O cliente nunca é confiável; a autoridade fica no servidor.

## 1. Segredos
- Nunca coloque no app: chaves secretas (Stripe secret, service_role do Supabase, chaves de LLM, tokens de admin). Em Expo, variáveis `EXPO_PUBLIC_*` ficam **públicas** no bundle.
- Chaves públicas/anon são ok **somente** com regras no servidor (RLS, restrição de chave por bundle id/SHA).
- Chamadas que precisam de segredo vão por backend/Edge Function.

## 2. Armazenamento
- Tokens e credenciais: Keychain (iOS) / Keystore (Android) via `expo-secure-store`. Nunca AsyncStorage/SharedPreferences para segredos.
- Não guarde senha; guarde só token de curta duração + refresh token.
- Excluir dados sensíveis de backups e screenshots do app switcher quando necessário.

## 3. Autenticação e sessão
- Use provedor consolidado (Supabase Auth, Firebase, Auth0). Não invente criptografia.
- Biometria (`expo-local-authentication`) como desbloqueio local, não como substituto do servidor.
- Tokens expiram; logout limpa tudo; exclusão de conta disponível.

## 4. Rede
- Somente HTTPS/TLS; sem `usesCleartextTraffic`/ATS desabilitado.
- Certificate pinning apenas em apps de alto risco (financeiro/saúde), com plano de rotação.
- Valide e sanitize tudo no servidor; autorização por objeto (evite IDOR).

## 5. Código e build
- Ofuscação/minificação (R8/ProGuard, Hermes bytecode); não é segurança, só atrito.
- Detecção de root/jailbreak e integridade (Play Integrity API, App Attest) para apps sensíveis.
- Dependências: `npm audit`, lockfile, evitar pacotes abandonados.
- Remover logs com dados pessoais; desligar debug em produção.

## 6. Deep links, WebView e IPC
- Valide parâmetros de deep link; use App Links/Universal Links verificados.
- WebView: desabilitar JS/file access se não precisar; só carregar domínios confiáveis; nunca expor ponte nativa a conteúdo remoto.

## 7. Permissões e privacidade
- Mínimo necessário, pedido no contexto. Declarar coleta nas lojas. LGPD/GDPR (`leis-privacidade`).
- Criptografar dados sensíveis em repouso quando exigido.

## 8. Verificação antes de publicar
- [ ] Busca por segredos no repositório e no bundle (`gitleaks`, `trufflehog`; inspecionar `.ipa/.aab`)
- [ ] RLS ativo em todas as tabelas expostas
- [ ] Tráfego interceptado com proxy (mitmproxy) não revela dados indevidos
- [ ] Teste de acesso a dados de outro usuário (IDOR) falha
- [ ] Logout/exclusão de conta funciona
- [ ] Análise estática (MobSF) sem críticos

Referências: OWASP MASVS e MASTG (mas.owasp.org).
