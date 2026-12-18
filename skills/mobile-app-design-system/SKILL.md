---
name: mobile-app-design-system
description: Design de interface de apps mobile (iOS e Android) com Apple HIG, Material 3, tokens, tipografia, cores, espaçamento, navegação, estados, acessibilidade e movimento. Use ao desenhar telas, protótipos no Figma, ícone, onboarding, ou revisar a UI de um app.
---

# Design de app mobile

## Princípios
1. **Plataforma primeiro:** respeite padrões (iOS: Human Interface Guidelines; Android: Material 3). Barra de abas inferior, gestos de voltar, fontes do sistema.
2. **Uma ação principal por tela.** Hierarquia clara: título > conteúdo > ação.
3. **Polegar:** ações frequentes na metade inferior da tela. Alvos de toque ≥ 44×44 pt (iOS) / 48×48 dp (Android).
4. **Conteúdo real, não lorem ipsum.** Teste com textos longos, nomes grandes e listas vazias.

## Tokens (defina antes de desenhar telas)
- **Espaçamento:** escala de 4 (4, 8, 12, 16, 24, 32, 48).
- **Raios:** 8 / 12 / 16 / pill. Use 1 ou 2 por app.
- **Cores:** 1 cor de marca, neutros (7 tons), semânticas (sucesso, erro, aviso). Contraste de texto ≥ 4.5:1 (WCAG AA). Modo claro e escuro desde o início.
- **Tipografia:** 1 família (San Francisco/Roboto/Inter). Escala: 34/28/22/17/15/13. Suporte a Dynamic Type / escala de fonte do sistema.
- **Elevação/sombra:** no máximo 3 níveis.

## Navegação
- 2–5 destinos → tab bar. Mais que isso → "Mais" ou menu.
- Fluxo modal para tarefas curtas; push para hierarquia.
- Onboarding: máximo 3 telas, pule por padrão; peça permissões **no momento de uso**, com explicação prévia.

## Estados obrigatórios em toda tela
Carregando (skeleton) · vazio (com ação) · erro (com "tentar de novo") · offline · sucesso · desabilitado.

## Acessibilidade
- Rótulos para leitores de tela (VoiceOver/TalkBack), ordem de foco lógica.
- Nunca só cor para transmitir informação.
- Respeitar "reduzir movimento" e "reduzir transparência".

## Movimento
- 150–300 ms, ease-out para entrada, ease-in para saída; animar só opacidade/transform.
- Feedback tátil sutil (haptics) em confirmações. Nada de animação decorativa que atrase a tarefa.
- Efeito vidro (iOS 26): veja `expo-glass-effect`.

## Ícone e loja
- Ícone 1024×1024 sem transparência (iOS), adaptive icon (Android), sem texto pequeno.
- Screenshots: 1ª imagem comunica o valor em 3 segundos; legenda curta + tela real.

## Ferramentas
Figma (protótipo + variáveis de design), `figma` MCP quando disponível, Canva para materiais de loja.

## Checklist antes de entregar
- [ ] Todos os estados desenhados
- [ ] Claro/escuro verificado
- [ ] Contraste e tamanhos de toque verificados
- [ ] Testado em tela pequena (iPhone SE / 360 dp) e grande
- [ ] Nenhuma tela com mais de uma ação primária
