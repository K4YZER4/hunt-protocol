# 01 — MENÚ PRINCIPAL (`01_Menu_Principal.png`)

## Estructura Visual
- Título gigante `HUNT PROTOCOL` arriba a la izquierda (SIN subtítulo debajo).
- Botones verticales biselados oscuros a la izquierda: `PLAY` (resaltado en rojo sangre), `HUNTERS`, `MONSTERS`, `SETTINGS`, `QUIT`.
- Sin cuadro de `SQUAD STATUS` (la esquina inferior derecha queda libre para ver al monstruo en el escenario 3D).
- Micro-datos en consola: `NET: CONNECTED // PING` arriba derecha y `CLIENT v1.0.4` abajo izquierda.

## Animaciones Obligatorias
1. **Glitch Ambiental en `HUNT PROTOCOL`:** Cada `3.5` a `6.5` segundos (aleatorio), ejecutar `PlayGlitchText` con aberración cromática rojo sangre y un corte horizontal rápido (`ClipsDescendants` slice) de `0.10s`.
2. **Entrada del Menú:** Al cargar, `HUNT PROTOCOL` hace un `DecodeText` rápido (`0.35s`) y los 5 botones entran en cascada (`stagger` de `0.05s` cada uno) deslizándose desde la izquierda.
3. **Hover en Botones:** `TweenService` desliza el botón `+8px` a la derecha en `0.12s`, enciende el borde y el relleno translúcido en rojo sangre `#D90429`, y muestra las esquinas tácticas `[ ]`.
4. **Fondo 3D Vivo:** Cámara fija en la Base Industrial con movimiento suave de respiración (*camera sway* sinusoidal lento) enfocando la silueta del monstruo en la niebla con luces de emergencia rojas parpadeando.
5. **Capa CRT:** Scanlines sutiles moviéndose lento encima de toda la interfaz.
