---
name: app-cybersecurity-checklist
description: Cibersegurança de backend, APIs, banco de dados (Supabase/Postgres/Firebase), cadeia de suprimentos, CI/CD, contas e resposta a incidentes para apps e sites. Use ao projetar ou auditar o servidor de um app, configurar RLS, secrets, deploy, ou quando houver suspeita de vazamento/ataque.
---

# Cibersegurança para apps (lado servidor e operação)

Base: OWASP Top 10 / API Security Top 10. Complementa `mobile-app-security`.

## 1. Controle de acesso (maior causa de vazamentos)
- Autorização em **toda** rota e linha de dados. Padrão: negar.
- Supabase: **RLS habilitado em todas as tabelas**, políticas por `auth.uid()`; nunca `using (true)` em dados privados; `service_role` só no servidor; views com `security_invoker`; revisar com o advisor de segurança do Supabase.
- Firebase: regras de Firestore/Storage restritas; nunca `allow read, write: if true`.
- Teste manual: usuário A tenta ler/alterar dado do usuário B.

## 2. Entrada e saída
- Validar com schema (zod). Consultas parametrizadas (sem concatenar SQL).
- Evitar XSS (escapar saída), SSRF (lista de destinos permitidos), upload (tipo, tamanho, antivírus, bucket privado).
- Limitar taxa (rate limiting) em login, OTP, reset de senha e APIs caras (LLM).

## 3. Segredos e configuração
- Segredos em cofre/variáveis do provedor, nunca no git. Rotacione se vazar (assuma comprometida).
- `.env` no `.gitignore`; scanner de segredos no CI e pre-commit (gitleaks).
- Cabeçalhos: HSTS, CSP, X-Content-Type-Options, CORS restrito.

## 4. Cadeia de suprimentos e CI/CD
- Fixar versões, lockfile, Dependabot/Renovate, `npm audit`. Cuidado com pacotes de nome parecido (typosquatting) e scripts `postinstall`.
- GitHub: 2FA, branch protection, secrets do Actions com escopo mínimo, ações fixadas por SHA.
- Nunca execute script baixado de fonte desconhecida.

## 5. Contas e infraestrutura
- 2FA/passkeys em GitHub, Apple, Google Play, Supabase, domínio, e-mail.
- Princípio do menor privilégio; contas de serviço separadas por ambiente.
- Backups testados; logs de auditoria ligados; alertas de erro e de picos.

## 6. Privacidade e conformidade
- Minimizar dados; criptografar em trânsito e em repouso; retenção definida; exclusão a pedido do titular (LGPD/GDPR). Veja `leis-privacidade`.

## 7. Resposta a incidente
1. Conter (revogar chaves/sessões, bloquear acesso).
2. Preservar logs. 3. Avaliar quais dados foram expostos.
4. Notificar titulares/ANPD quando houver risco relevante (LGPD).
5. Corrigir a causa-raiz, documentar lições.

## Checklist final
- [ ] RLS/regras testadas com 2 usuários
- [ ] Nenhum segredo no repositório nem no bundle
- [ ] Rate limit em login e endpoints sensíveis
- [ ] 2FA nas contas críticas
- [ ] Dependências sem vulnerabilidade crítica
- [ ] Backup restaurado ao menos uma vez
