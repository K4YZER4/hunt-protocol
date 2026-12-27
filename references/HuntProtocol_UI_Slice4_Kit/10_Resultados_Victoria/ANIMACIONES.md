# 10 — PANTALLA DE RESULTADOS (`10a_Victoria_Cazadores.png` / `10b_Victoria_Monstruo.png`)

## Estructura Visual
- Encabezado gigante metálico con corte glitch: `HUNTERS VICTORY` (`10a`) o `MONSTER VICTORY` (`10b`) + subtítulo con el motivo exacto (`XENO-ALFA ELIMINATED`, `SURVIVED STAGE 3 TIMER` o `HUNTER SQUAD ELIMINATED`) y duración.
- Tabla central obsidiana con borde rojo sangre: `PLAYER`, `ROLE`, `DAMAGE`, `HEALING`, `DOWNS` (resaltando al jugador local `[YOU]`).
- Botones abajo a la derecha: `MAIN MENU` y `REMATCH` (resaltado en rojo sangre).

## Animaciones Obligatorias
1. **Impacto del Título:** El título `HUNTERS VICTORY` / `MONSTER VICTORY` entra con golpe de escala (`1.25x` -> `1.0x` en `0.22s`, `Back.Out`) acompañado de un `PlayGlitchText` fuerte y un impacto sonoro dramático.
2. **Decodificación del Motivo:** El subtítulo (`XENO-ALFA ELIMINATED // DURATION 09:42`) se decodifica con `DecodeText` en `0.30s`.
3. **Cascada de Estadísticas + Conteo:** Las 4 filas de jugadores entran de arriba hacia abajo (`stagger 0.08s`) y los números de `DAMAGE`, `HEALING` y `DOWNS` hacen un conteo animado (*count-up* desde `0` hasta el valor final en `0.6s`).
4. **Botón `REMATCH`:** Pulsa suavemente en rojo sangre una vez terminada la animación de la tabla.
