# TASKS.md — HUNT PROTOCOL | Plan de Construcción por Slices (MVP con Xeno-Alfa)

Construye **un Slice a la vez**. No pases al siguiente hasta verificar los criterios de aceptación en Roblox Studio (Play Test con 2 jugadores en *Local Server*).

---

## Slice 1: Esqueleto, Atmósfera Oscura y Ciclo de Puntos de Poder
**Objetivo:** Tener una partida funcional de 2+ jugadores donde 1 es Monstruo y el resto Cazadores, con cámara en 3ra persona, iluminación estilo *Evolve*, idiomas EN/ES y 6 Puntos de Poder que reaparecen al instante.

- [x] Crear la estructura de carpetas definida en `AGENTS.md`.
- [x] Configurar `Lighting` (`ShadowMap`, noche, `Atmosphere` con neblina oscura).
- [x] Construir un **Lobby básico** en `Workspace/Lobby` (sala cerrada oscura estilo industrial separada del mapa, `SpawnLocation`, pantalla `SurfaceGui` con estado de jugadores/ronda y sin clutter).
- [x] Construir una arena de prueba ligera en `Workspace/Map` (*Base Industrial* simple con cobertura, paredes, spawns y 12+ `NodeSpawnPoints`).
- [x] Crear `ReplicatedStorage/i18n/LocaleStrings.lua` (EN / ES) y `MatchConfig.lua`.
- [x] Implementar `CameraController.client.lua` (3ra persona fija y fluida).
- [x] Implementar `RoundManager.server.lua` (Lobby con mínimo 2 jugadores para pruebas → Asignación de 1 Monstruo + Cazadores → 15s de ventaja → Caza → Fin de ronda y limpieza).
- [x] Implementar `PowerNodeService.lua`: mantiene 6 nodos activos; canalización de 5s con haz `Neon` y alerta; al absorber 1 nodo, suma evolución y **spawnea otro nodo al instante en un punto lejano**.
- [x] Crear HUD mínimo bilingüe: rol, fase actual (1/2/3), barra de evolución, reloj y botón de cambio `ES / EN` en el Lobby.

**Criterio de aceptación:** Un monstruo puede recorrer el mapa oscuro, absorber 4 nodos (viendo cómo reaparece uno nuevo cada vez), subir de Fase 1 → 2 → 3 y terminar la ronda sin errores en `Output`.

---

## Slice 2: Xeno-Alfa Completo (Primer Monstruo Jugable)
**Objetivo:** Hacer que jugar como **Xeno-Alfa** sea divertido, táctico y fiel al diseño.

- [x] Crear `ReplicatedStorage/Config/MonsterConfig.lua` con stats de Xeno-Alfa (`Vida Media`, `Daño Medio-Alto`, `Stun = 1.2s`, debilidad a `Fire` y `ImpactShotgun`).
- [x] Implementar escalado visual y cambios `Neon` verde ácido por Fase (1 → 2 → 3) usando `Model:ScaleTo()` y accesorios/partes modulares.
- [x] Implementar `Click Izq` (ataque cuerpo a cuerpo básico) y `Q` (**Carrera de Paredes / Impulso** en Fase 1–2; **Salto Depredador** con inmovilización en Fase 3).
- [x] Implementar `E` (**Mini-Alien**): proyectil que se pega a la cabeza del cazador, aplica ceguera/stun + buen daño, y se destruye fácilmente con 1–2 disparos o golpe de un compañero (en Fase 3 lanza 2 en abanico).
- [x] Implementar `R` (**Látigo de Secuestro** en Fase 2+): agarra y arrastra a un cazador hasta 3 seg (soltable antes), aplica DoT, da reducción de daño al Alien mientras lo carga y permite al atrapado disparar con cadencia reducida.
- [x] Implementar pasiva de Fase 3 (**Sangre Ácida**): genera charcos de daño temporal al recibir daño cuerpo a cuerpo.

**Criterio de aceptación:** Todas las habilidades de Xeno-Alfa funcionan en servidor, respetan cooldowns y se sienten claras en 3ra persona.

---

## Slice 3: Los 3 Arquetipos de Cazadores y Sistema de Desgaste
**Objetivo:** Dar a los cazadores sus 3 roles (Tanque, Daño, Trampero) y el sistema de curación sin soporte.

- [ ] Crear `ReplicatedStorage/Config/HunterConfig.lua` y `CombatService.lua` (tipos de daño: `Ballistic`, `Fire`, `Plasma`, `Pulse`, `Stasis`).
- [ ] Implementar `AttritionHealthService.lua`: regeneración pasiva tras 7s sin daño con tope decreciente (`75% → 60% → 50% → 40%`) + 3–4 Estaciones de Curación en el mapa (45s cooldown) + barra de HUD mostrando el tope actual.
- [ ] Implementar esquive/propulsor con barra de energía para todos los cazadores.
- [ ] Implementar **Tanque** (Ámbar, escala 1.25x): `Q` Placaje de Rescate (rompe el agarre/salto del Alien), `E` Escudo de Choque, `R` Provocación/Armadura.
- [ ] Implementar **Daño (DPS)** (Rojo): Rifle elemental, `Q` Ráfaga cargada, `E` Granada de Fuego/Pulso, `R` Sobrecarga.
- [ ] Implementar **Trampero** (Cian): `Q` Bengala/Escáner, `E` Mina de Estasis, `R` Domo Móvil (esfera semitransparente que encierra al monstruo 45s).

**Criterio de aceptación:** El Tanque puede rescatar a un aliado atrapado por el Alien, el Trampero puede encerrarlo en el Domo y el tope de regeneración pasiva baja correctamente al usar curaciones.

---

## Slice 4: Contrajuego de Fase 3 y Flujo de Draft por Mapa
**Objetivo:** Completar el bucle competitivo de principio a fin.

- [ ] Implementar pantalla de **Revelación de Mapa (5s)** y **Selección a Ciegas / Draft (20s)** para elegir arquetipo de cazador y monstruo.
- [ ] Implementar **Puntos Débiles `Neon`** en Fase 3 (multiplicador `1.5x` de daño).
- [ ] Implementar **Suministro de Emergencia** al iniciar Fase 3 (cápsula que cae en el mapa con buff temporal).
- [ ] Implementar reloj final de **2:00 minutos** en Fase 3 con doble condición de victoria para cazadores (matar o sobrevivir).

---

## Slice 5: Expansión de Roster y Mapas
- [ ] Añadir **Demogorgon** (Salto con rebote en paredes, Rugido Sísmico, Zarpazo en Picada, Agarre Feral con lanzamiento).
- [ ] Añadir **Cazador Estelar** (Camuflaje Óptico desde Fase 1, Red Táctica, Cañón de Plasma con láser, progresión visual por rango/equipo).
- [ ] Construir los 4 arquetipos de mapa (*Complejo Subterráneo*, *Ciudad en Ruinas*, *Bosque Nocturno*, *Base Industrial*).
- [ ] Post-MVP: Añadir **Sujeto 096** y **X-Runner** + variantes de cazadores de cultura general.

---

## Prompt Swarm listo para pegar en Antigravity (Slice 1)

```text
Lee IDEA.md, AGENTS.md y TASKS.md antes de tocar Roblox Studio.
Vamos a ejecutar ÚNICAMENTE el Slice 1 usando un flujo Swarm coordinado sobre Roblox Studio MCP.

### Regla anti-colisión MCP
Ejecuta en 3 etapas estrictas para que ningún agente pise instancias de otro:

#### ETAPA 1 — Contrato Base (Agente Lead — Gemini Neon)
1. Crea la estructura de carpetas de AGENTS.md en ServerScriptService, ReplicatedStorage, StarterPlayerScripts y Workspace.
2. Crea todos los RemoteEvents necesarios en ReplicatedStorage/Remotes y el ModuleScript ReplicatedStorage/Config/MatchConfig.lua (mínimo 2 jugadores para pruebas locales, 15s de ventaja, 6 nodos activos simultáneos, 5s de canalización, 2 nodos para Fase 2, 4 nodos para Fase 3).
3. Publica internamente el contrato exacto de nombres de Remotes, atributos (Role, Stage, EvolutionProgress, Language) y nombres de carpetas en Workspace/Lobby y Workspace/Map antes de lanzar la Etapa 2.

#### ETAPA 2 — Ejecución en Paralelo (Territorios Aislados)
Lanza estos 3 subagentes respetando el contrato de la Etapa 1:

- **Agente 1 — Backend Gameplay (Gemini Neon):**
  - Territorio: solo ServerScriptService/Core/.
  - Construye RoundManager.server.lua (Lobby -> espera mínimo 2 jugadores -> asignación 1 Monstruo + resto Cazadores -> teletransporte al mapa con 15s de ventaja -> Caza -> Fase 3 -> Fin de ronda, regreso al Lobby y limpieza total de conexiones/nodos).
  - Construye PowerNodeService.lua: mantiene siempre 6 nodos activos elegidos de Workspace/Map/NodeSpawnPoints; canalización de 5s con validación de distancia/daño; al absorber un nodo, suma progreso de evolución y spawnea inmediatamente otro nodo en un NodeSpawnPoint libre lo más lejos posible del recién absorbido.

- **Agente 2 — World, Lobby & Lighting (Gemini Helium):**
  - Territorio: solo Lighting, Workspace/Lobby y Workspace/Map.
  - Configura Lighting (ShadowMap, noche oscura, Atmosphere con neblina estilo Evolve).
  - Construye un Lobby básico y ligero en Workspace/Lobby (sala cerrada estilo industrial oscuro ubicada lejos/elevada del mapa, con SpawnLocation seguro, iluminación tenue y una pantalla SurfaceGui en pared mostrando el estado de espera/partida).
  - Construye una arena de prueba ligera en Workspace/Map con paredes, cobertura, Spawns (MonsterSpawn, HunterSpawns) y exactamente 12 NodeSpawnPoints bien distribuidos y nombrados. Usa materiales ligeros y reserva Neon solo para elementos de gameplay.

- **Agente 3 — Client & i18n (Gemini Helium):**
  - Territorio: solo ReplicatedStorage/i18n/ y StarterPlayer/StarterPlayerScripts/.
  - Crea LocaleStrings.lua con soporte bilingüe Español (es) e Inglés (en), autodetección por LocalizationService.RobloxLocaleId y helper t(key, lang).
  - Crea CameraController.client.lua (tercera persona fluida).
  - Crea HUDController.client.lua minimalista y 100% bilingüe: rol actual, fase (1/2/3), barra de evolución, reloj de ronda, prompt de absorción de nodo y botón para cambiar ES/EN en el Lobby.

#### ETAPA 3 — Integración y Auditoría (Agente Lead — Gemini Neon)
1. Verifica que todos los scripts usen --!strict donde aplique, que no existan textos hardcodeados en UI y que todos los Remotes/instancias referenciados existan con el mismo nombre exacto.
2. Verifica que el Lobby básico esté aislado físicamente de Workspace/Map y que al terminar una ronda todos los jugadores regresen al Lobby sin fugas de memoria.
3. Entrega un resumen conciso de qué creó cada agente y los pasos exactos para probar el Slice 1 en Play Test (Local Server de 2 jugadores).
```


### Nota añadida al Slice 1 (Escalado Dinámico)
* `MatchConfig.lua` debe incluir la tabla `ScalingByHunterCount` (1v1: 2 nodos / 40% vida / 75% daño; 1v2: 3 nodos / 60% vida / 85% daño; 1v3: 4 nodos / 80% vida / 95% daño; 1v4: 6 nodos / 100% vida / 100% daño).
* `PowerNodeService.lua` debe mantener activos `ScalingByHunterCount[hunterCount].ActiveNodes` nodos simultáneos en lugar de un número fijo de 6.
