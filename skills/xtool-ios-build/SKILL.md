---
name: xtool-ios-build
description: Usa o xtool (xtool-org/xtool), substituto multiplataforma do Xcode, para criar, compilar, assinar e instalar apps iOS em Swift/SwiftPM a partir de Windows (via WSL), Linux ou macOS, sem abrir o Xcode. Use quando o usuário quiser fazer app iPhone sem Mac, mencionar xtool, SwiftPM para iOS, ou instalar app em iPhone pelo Windows.
---

# xtool: desenvolver apps iOS sem Xcode

Repositório oficial: https://github.com/xtool-org/xtool (licença MIT) · docs: https://xtool.sh

## O que faz
Constrói um pacote **SwiftPM** como app iOS, assina, instala e roda em iPhone, e fala com os Apple Developer Services. Plataformas: Linux, WSL e macOS (README); no Windows use **WSL**. A versão 2.0 (beta) adiciona hot reload e compilação de projetos Xcode.

## O que NÃO faz
- Não é um simulador de iOS (teste em iPhone real).
- Não substitui o envio para a App Store (use Xcode/Transporter ou um macOS na nuvem/EAS Submit). Confirme limites na documentação.
- Apps em React Native/Expo não usam xtool; use EAS Build.

## Instalação (confira sempre o guia atual: https://xtool.sh/documentation/xtooldocs/installation-linux)
1. Windows: `wsl --install` (Ubuntu) e abra o terminal WSL.
2. Instale o toolchain Swift (6.3+ segundo a documentação) via swift.org ou swiftly.
3. Baixe o binário/AppImage do xtool em https://github.com/xtool-org/xtool/releases e coloque no PATH (`chmod +x`).
4. `xtool setup` (guia de configuração, inclui o Darwin Swift SDK, que exige baixar o Xcode .xip da Apple com sua conta, uma única vez).
5. `xtool auth` para entrar com o Apple ID (conta gratuita instala por 7 dias; Developer Program US$ 99/ano dura 1 ano).

## Comandos (de `xtool --help`)
- `xtool new MeuApp` — cria projeto SwiftPM.
- `xtool dev` — compila e roda no dispositivo.
- `xtool devices` — lista dispositivos.
- `xtool install app.ipa` / `uninstall` / `launch`.
- `xtool sdk` — gerencia o Darwin SDK; `xtool auth` — autenticação; `xtool ds` — Developer Services.
- `xtool help <subcomando>` para sintaxe exata.

## Fluxo recomendado
1. `xtool new` → editar código SwiftUI em `Sources/`.
2. Conectar iPhone por USB (WSL precisa de `usbipd-win` para enxergar o USB) e confiar no computador.
3. `xtool dev`.
4. Para a App Store, exporte o `.ipa` e envie por macOS/CI.

## Regras
- Nunca peça nem guarde a senha do Apple ID do usuário: o login é feito por ele no terminal.
- Verifique a versão do xtool e do Swift antes de dar comandos; documentação muda.
- Se algo falhar, leia o erro completo e consulte as issues do repositório antes de improvisar.
