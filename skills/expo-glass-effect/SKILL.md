---
name: expo-glass-effect
description: Ensina quando e como usar o expo-glass-effect (Liquid Glass do iOS 26) em apps Expo/React Native - GlassView, GlassContainer, checagem de disponibilidade, fallback e acessibilidade. Use ao desenhar barras, botões flutuantes, cartões sobre conteúdo, ou quando o usuário pedir efeito vidro, liquid glass, blur translúcido no iOS.
---

# expo-glass-effect (Liquid Glass)

Docs: https://docs.expo.dev/versions/latest/sdk/glass-effect/ (valide na versão do SDK do projeto; verificado no SDK 58).

## Instalar
```sh
npx expo install expo-glass-effect
```
Incluído no Expo Go. Em iOS < 26 e em outras plataformas o `GlassView` vira um `View` comum, então **sempre projete um fallback**.

## API
```tsx
import { GlassView, GlassContainer, isLiquidGlassAvailable, isGlassEffectAPIAvailable } from 'expo-glass-effect';
```
- `GlassView`: `glassEffectStyle` (`'regular'` padrão, `'clear'`, `'none'` ou `{ style, animate, animationDuration }`), `isInteractive` (reage ao toque), `tintColor`, `colorScheme` (`'auto' | 'light' | 'dark'`).
- `GlassContainer`: `spacing` — distância em que vidros vizinhos se fundem.
- `isLiquidGlassAvailable()` + `isGlassEffectAPIAvailable()`: use as duas (algumas betas do iOS 26 não têm a API e podem crashar).

## Quando usar (na hora certa)
Use vidro em **camadas flutuantes sobre conteúdo**: tab bar/toolbars, botões de ação flutuantes, controles de player, cartões de resumo sobre imagem/mapa, sheets.
Evite: fundo de tela inteira, listas longas (cada célula), texto longo sobre vidro, vidro sobre vidro (use `GlassContainer`), telas sobre fundo liso (o efeito some), e quando "reduzir transparência" está ligado.

## Padrão com fallback
```tsx
import { AccessibilityInfo, View } from 'react-native';
import { useEffect, useState } from 'react';

function useGlass() {
  const [reduce, setReduce] = useState(false);
  useEffect(() => { AccessibilityInfo.isReduceTransparencyEnabled().then(setReduce); }, []);
  return isLiquidGlassAvailable() && isGlassEffectAPIAvailable() && !reduce;
}

export function FloatingBar({ children }: { children: React.ReactNode }) {
  const glass = useGlass();
  const style = { borderRadius: 24, padding: 12 };
  return glass
    ? <GlassView style={style} isInteractive>{children}</GlassView>
    : <View style={[style, { backgroundColor: 'rgba(255,255,255,0.92)' }]}>{children}</View>;
}
```

Botões que se fundem:
```tsx
<GlassContainer spacing={10} style={{ flexDirection: 'row', gap: 8 }}>
  <GlassView style={{ width: 56, height: 56, borderRadius: 28 }} isInteractive />
  <GlassView style={{ width: 56, height: 56, borderRadius: 28 }} isInteractive />
</GlassContainer>
```
Animar entrada/saída: `glassEffectStyle={{ style: visible ? 'regular' : 'none', animate: true, animationDuration: 0.3 }}`.

## Regras
- Não use `opacity < 1` no `GlassView` nem em seus pais (a Apple desaconselha; o efeito pode não renderizar). Anime a opacidade de um wrapper e alterne o `glassEffectStyle`.
- Garanta contraste do texto sobre o vidro (teste sobre fundos claros e escuros) e respeite "reduzir transparência" e "reduzir movimento".
- Android/web: ofereça visual equivalente (blur com `expo-blur` ou superfície translúcida), não deixe a tela quebrada.
- Teste em iPhone real com iOS 26+; o simulador pode diferir.
