# 08 — HUD DEL MONSTRUO EN 3RA PERSONA (`08_HUD_Monstruo_3raPersona.png`)

## Estructura Visual
- Cámara 3ra persona sobre el hombro estilo Fortnite enfocando a Xeno-Alfa.
- Arriba centro: Reloj + objetivo (`EVOLVE TO STAGE 3`). Arriba derecha: Iconos de los 3 cazadores (vivos / derribados).
- Abajo izquierda: Barras segmentadas de `HEALTH`, `ARMOR` y barra de `EVOLUTION: 72%`.
- Abajo derecha: 4 habilidades (`Q`, `E`, `R`, `F`) + barra de `TRAVERSAL` de 3 segmentos (`3/3`).

## Animaciones Obligatorias
1. **Barra de Evolución:** Al consumir biomasa, la barra llena suavemente con un brillo pulsante. Al llegar a `100%`, todo el marco de evolución pulsa en rojo sangre con texto glitcheado `PRESS [V] TO EVOLVE`.
2. **Cargas de Desplazamiento (`TRAVERSAL 3/3`):** Cada segmento se vacía al instante al saltar/embestir y se rellena progresivamente con un destello al completar cada carga.
3. **Estado de Cazadores (Arriba Derecha):** Cuando un cazador es derribado, su icono parpadea en rojo sangre; si muere, se tacha con una X oscura.
4. **Alerta de Fase 3:** Al evolucionar a Fase 3, el borde superior hace un barrido glitch intenso y avisa que los **Puntos Débiles Neon** están expuestos.
