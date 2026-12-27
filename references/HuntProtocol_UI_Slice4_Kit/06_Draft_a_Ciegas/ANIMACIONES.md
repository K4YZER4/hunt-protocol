# 06 — DRAFT A CIEGAS — 20 SEGUNDOS (`06_Draft_Ciegas.png`)

## Estructura Visual
- Arriba centro: `BLIND DRAFT // SELECT HUNTER` y reloj rojo grande `00:20`.
- Centro: 3 tarjetas grandes (`TANK - COLOSSUS`, `DPS - PYRO-PLASMA`, `TRAPPER - STASIS RECON`) con modelo 3D en `ViewportFrame` (para el Monstruo, muestra a Xeno-Alfa y selector de punto de aparición).
- Barra inferior: Resumen de habilidades de la clase seleccionada + botón `LOCK IN`.

## Animaciones Obligatorias
1. **Modelos 3D Vivos (`ViewportFrame`):** Cada tarjeta muestra el modelo 3D del Cazador en pose `Idle`. Al seleccionar una tarjeta, la cámara del `ViewportFrame` hace un leve zoom-in (`0.2s`) y el personaje ejecuta un gesto rápido de combate/saludo.
2. **Selección y Hover:** La tarjeta seleccionada sube `1.03x` en escala, ilumina su borde completo en el color de clase (Ámbar / Rojo / Cian) y muestra el banner `CURRENT CHOICE`.
3. **Bloqueo de Compañero (`[ TAKEN ]`):** Si otro jugador ya confirmó una clase, su tarjeta se desatura/oscurece (`0.2s`) y estampa `[ TAKEN ]` para impedir duplicados.
4. **Barra de Habilidades Inferior:** Al cambiar de clase, los 6 bloques de habilidades (`LMB`, `RMB`, `Q`, `E`, `R`, `SHIFT`) se actualizan con un barrido rápido de izquierda a derecha (`0.12s`).
5. **Urgencia (< 5 segundos):** Cuando el reloj baja de `00:05`, el temporizador parpadea con micro-glitches rojos y pulso de escala cada segundo. Al pulsar `LOCK IN`, la tarjeta emite un destello de confirmación y un golpe sonoro metálico.
