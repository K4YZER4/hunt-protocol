# 03 — MATCHMAKING Y CÓDIGO DE PARTIDA (`03_Matchmaking_Codigo.png`)

## Estructura Visual
- Panel izquierdo: `QUICK MATCH` (Preferencia de rol `HUNTER`, `MONSTER`, `ANY` + botón grande `FIND MATCH`).
- Panel derecho: `PRIVATE MATCH` (`ENTER ROOM CODE` + `JOIN` + `CREATE PRIVATE LOBBY`).
- Panel inferior: `OPEN LOBBIES` con salas abiertas y estado `JOINABLE`.

## Animaciones Obligatorias
1. **Entrada Dual:** Panel izquierdo entra desde la izquierda, panel derecho desde la derecha y `OPEN LOBBIES` desde abajo (`stagger 0.08s`, `0.18s`).
2. **Selector de Rol (`HUNTER / MONSTER / ANY`):** Al cambiar, el marco de esquinas rojas `[ ]` se interpola (`TweenService`) al botón activo con sonido mecánico corto.
3. **Estado "Buscando Partida" (`FIND MATCH`):** Al presionar, el texto cambia a `SEARCHING... 00:00` (contador en `RobotoMono`), un gradiente brillante (`UIGradient`) recorre el botón horizontalmente en bucle y el botón permite cancelar (`CANCEL`).
4. **Código de Sala:** Al enfocar el `TextBox`, el borde se ilumina en rojo sangre. Si el código no existe, el cuadro hace una sacudida horizontal rápida (*shake* `±6px` en `0.25s`) y muestra `INVALID CODE`.
5. **Filas de Salas Abiertas:** Al pasar el cursor sobre una sala, se resalta el fondo y el punto verde/rojo pulsa suavemente.
