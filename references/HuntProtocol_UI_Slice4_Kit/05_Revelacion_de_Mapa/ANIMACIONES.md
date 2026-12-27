# 05 — REVELACIÓN DE MAPA — 5 SEGUNDOS (`05_Revelacion_Mapa.png`)

## Estructura Visual
- Toma cinematográfica en vivo de la Base Industrial — Sector 4 de noche con niebla y luces rojas.
- Panel lateral izquierdo obsidiana con temporizador `00:05`, nombre del mapa, clima, nivel de amenaza y minimapa táctico con las 4 Estaciones Médicas (`MED-01` a `MED-04`).

## Animaciones Obligatorias
1. **Paneo Cinematográfico (5s):** `CurrentCamera` en modo `Scriptable` hace un paneo lento y dramático sobre las pasarelas de la Base Industrial durante los 5 segundos.
2. **Entrada del Panel de Briefing:** Se desliza desde la izquierda en `0.25s` seguido de un `DecodeText` en `BASE INDUSTRIAL - SECTOR 4`.
3. **Pulso en Estaciones Médicas:** Los 4 iconos verdes `MED-01`..`MED-04` en el minimapa emiten ondas concéntricas (*radar ping*) de forma escalonada para que los jugadores ubiquen dónde curarse.
4. **Cuenta Regresiva (`00:05` -> `00:00`):** Cada segundo dispara un pulso sutil de escala en los números y un *beep* táctico. Al llegar a `00:00`, hace un corte rápido de glitch rojo (`0.18s`) directo hacia el **Draft a Ciegas**.
