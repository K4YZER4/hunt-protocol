# 02 — CONFIGURACIÓN (`02_Configuracion.png`)

## Estructura Visual
- Fondo desenfocado (`Lighting.BlurEffect` animado a `Size = 14`).
- Panel central obsidiana con pestañas superiores: `GENERAL`, `GRAPHICS`, `AUDIO`, `CONTROLS`.
- Filas limpias con sliders rojos y toggles `OFF / ON`, más botones `RESET` y `APPLY`.

## Animaciones Obligatorias
1. **Apertura / Cierre:** `TransitionPanelIn` (`0.15s`) expandiendo ligeramente la escala desde `0.96` a `1.0` con un micro-destello glitch en el borde rojo.
2. **Cambio de Pestaña:** Al hacer clic en `GENERAL / GRAPHICS / AUDIO / CONTROLS`, la pestaña activa se ilumina en rojo sangre con transición de `0.12s` y las filas internas hacen un barrido rápido de entrada (`fade-in` en `0.10s`).
3. **Sliders Interactivos:** Al arrastrar un slider, la barra roja se actualiza suavemente, el indicador (*knob*) crece `1.15x` y el valor numérico en `RobotoMono` (`85%`, `90`, `2.5`) brilla en blanco puro.
4. **Toggles `OFF / ON`:** Deslizamiento elástico (`TweenService`, `0.14s`, `Quad.Out`) cambiando de gris acero a rojo sangre brillante.
5. **Botón `APPLY`:** Al presionar, parpadea un texto breve `[ SAVED ]` en el botón durante `0.8s` antes de cerrar o volver a `APPLY`.
