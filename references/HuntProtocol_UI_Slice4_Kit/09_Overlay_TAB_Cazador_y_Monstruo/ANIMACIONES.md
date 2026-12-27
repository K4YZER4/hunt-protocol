# 09 — OVERLAY TÁCTICO [TAB] — CAZADOR Y MONSTRUO (`09a_TAB_Cazador.png` / `09b_TAB_Monstruo.png`)

## Estructura Visual (Diseño Abierto Unificado)
- **NO separar el modelo 3D en una caja aparte de las habilidades:** Dentro de cada mitad (izquierda y derecha), el modelo 3D grande va a la izquierda y la lista vertical de iconos + descripciones flota directamente a su lado en la misma área oscura abierta.
- **Vista Cazador (`09a`):** Izquierda = `HUNTER SQUAD` con pestañas clicables (`TANK`, `DPS [YOU]`, `TRAPPER`); Derecha = `BOSS INTEL // XENO-ALFA` con pestañas clicables (`STAGE 1`, `STAGE 2`, `STAGE 3`).
- **Vista Monstruo (`09b`):** Izquierda = `YOUR MONSTER // XENO-ALFA` (`STAGE 1`, `STAGE 2`, `STAGE 3`); Derecha = `ENEMY HUNTERS // TARGETS` (`TANK`, `DPS`, `TRAPPER`).
- Barra inferior fina con `ROOM CODE`, `PING` y porcentaje de evolución (en monstruo).

## Animaciones Obligatorias
1. **Apertura Instantánea (`TAB`):** Al mantener o pulsar `TAB` (sin pausar el juego, habilitando el cursor del mouse mientras está abierto), el fondo aplica un `BlurEffect` suave (`0.12s`) y ambos paneles entran con `TransitionPanelIn` + destello glitch.
2. **Modelos 3D en `Idle` (`ViewportFrame`):** Tanto el Cazador como el Monstruo corren su animación `Idle` en vivo dentro del `ViewportFrame` (fondo transparente integrado al panel, sin bordes de caja).
3. **Cambio con Clic (Equipo o Fases del Boss):** Al hacer clic en otra clase (`TANK` / `DPS` / `TRAPPER`) o en otra fase (`STAGE 1` / `STAGE 2` / `STAGE 3`):
   - El modelo 3D anterior hace un micro-glitch de interferencia (`0.08s`) y entra el nuevo modelo 3D.
   - Las filas de habilidades/fortalezas/debilidades a su derecha entran en cascada rápida (`stagger 0.03s`, `slide-in 12px`).
4. **Etiqueta de Alerta Fase 3:** El recuadro rojo `STAGE 3: NEON WEAKPOINTS 1.5X` mantiene un pulso sutil de opacidad en el borde.
