# 07 — HUD DEL CAZADOR EN 3RA PERSONA (`07_HUD_Cazador_3raPersona.png`)

## Estructura Visual
- Cámara 3ra persona sobre el hombro derecho estilo Fortnite (`CameraOffset = Vector3.new(2.0, 0.5, 0)`).
- Arriba centro: Reloj de partida + barra de fase del monstruo (`STAGE 2 - XENO-ALFA`) y distancia.
- Arriba izquierda: Estado del escuadrón (Tanque, DPS, Trampero).
- Abajo izquierda: HP segmentado, Armadura y barra de combustible del propulsor (`THRUSTER FUEL - SHIFT`).
- Abajo derecha: 6 slots de habilidades (`LMB`, `RMB`, `Q`, `E`, `R`, `SHIFT`) + contador de munición/celda.

## Animaciones Obligatorias
1. **Mira Dinámica (Crosshair):** Se expande ligeramente al disparar o hacer `Shift` y se contrae suave al detenerse. Al acertar un disparo muestra un *hitmarker* blanco (`0.1s`); si pega en un **Punto Débil Neon (1.5x)** en Fase 3, el *hitmarker* es rojo sangre brillante y ligeramente más grande.
2. **Daño y Desgaste de Curación:** Al recibir daño, la barra de HP baja al instante dejando una sombra blanca/roja que cae con `0.35s` de retraso (*damage trail*). El límite máximo reducido por desgaste se marca con una franja oscura rayada.
3. **Propulsor (`SHIFT`):** Al usar el dash, la barra de combustible baja suave y emite un destello rojo/ámbar; al recargarse al 100%, hace un pequeño brillo de listo.
4. **Cooldowns de Habilidades:** Mientras está en recarga, el slot se oscurece con una cortina vertical que baja en tiempo real y número grande en `RobotoMono` (`4.2s`). Al quedar listo (`READY`), el borde hace un destello rápido (`0.18s`).
5. **Alertas Críticas:** Si el HP baja de 30% o el Monstruo evoluciona a Fase 3, aparece una viñeta roja pulsante en los bordes de la pantalla con micro-glitches esporádicos.
