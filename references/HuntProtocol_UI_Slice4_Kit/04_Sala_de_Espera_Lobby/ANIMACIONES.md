# 04 — SALA DE ESPERA / LOBBY (`04_Sala_Espera_Lobby.png`)

## Estructura Visual
- Arriba izquierda: `SQUAD LOBBY // SECTOR 4`. Arriba derecha: `ROOM CODE: XEN-492 [COPY]`.
- Centro: 4 tarjetas verticales (3 Cazadores con color de clase + 1 Monstruo con borde rojo sangre) con vista previa del personaje.
- Abajo: Preferencia de rol y botón `START MATCH` / `READY`.

## Animaciones Obligatorias
1. **Entrada de Tarjetas:** Las 4 tarjetas aparecen en cascada de izquierda a derecha (`0.06s` entre cada una) con `fade + slide up`.
2. **Cambio de Estado `[ READY ]`:** Cuando un jugador marca Listo, el borde de su tarjeta hace un destello brillante de su color de clase y la etiqueta `[ READY ]` entra con un micro-glitch.
3. **Botón `[COPY]` del Código:** Al hacer clic, copia el código (o lo selecciona), cambia el texto a `[ COPIED! ]` en verde/blanco durante `1.5s` con un pulso de escala.
4. **Vista Previa en Tarjeta:** Si se usa `ViewportFrame`, los modelos 3D reproducen una animación `Idle` sutil o rotación muy lenta.
5. **Botón `START MATCH`:** Cuando los jugadores están listos, emite un pulso constante de brillo rojo sangre (`UIGradient` / `UIStroke` transparency loop) invitando al líder a iniciar.
