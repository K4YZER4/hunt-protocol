# AGENTS.md — HUNT PROTOCOL | Reglas de Ingeniería para Antigravity (Roblox Studio MCP)

Este archivo define la arquitectura, convenciones y restricciones obligatorias para construir este proyecto de Roblox conectado vía **Roblox Studio MCP**.

---

## 1. Principios de Arquitectura
1. **Autoridad del Servidor (Server-Authoritative):**
   - Toda validación de daño, enfriamientos (*cooldowns*), absorción de Puntos de Poder, cambios de fase (1 → 2 → 3), estado de agarre/stun y tope de regeneración pasiva (`75% → 60% → 50% → 40%`) **debe ejecutarse y validarse en el servidor**.
   - El cliente solo envía intenciones (ej. `AbilityRequest:FireServer("E", aimDirection)`) y renderiza efectos visuales/sonoros y HUD.
2. **Diseño Guiado por Datos (Data-Driven):**
   - Nunca *hardcodees* vida, daño, multiplicadores de debilidad ni duraciones de *stun* dentro de la lógica de combate.
   - Todo debe vivir en `ModuleScripts` de configuración dentro de `ReplicatedStorage/Config/`.
3. **Trabajo por Slices (Incrementos Verificables):**
   - Sigue estrictamente el orden de `TASKS.md`.
   - No implementes múltiples monstruos ni mapas complejos hasta que el **Slice actual** compile sin errores en `Output` y sea jugable en una prueba local de 2 jugadores (1 Monstruo + 1 Cazador).

---

## 2. Estructura Obligatoria en Roblox Studio

```text
ServerScriptService/
├── Core/
│   ├── RoundManager.server.lua        # Máquina de estados (Lobby, Reveal, Draft, HeadStart, Hunt, Stage3, End)
│   └── PowerNodeService.lua           # Spawn de 5-6 nodos, canalización y reaparición instantánea en otra zona
├── Combat/
│   ├── CombatService.lua              # Cálculo de daño, debilidades elementales, puntos débiles (1.5x), stun
│   ├── AttritionHealthService.lua     # Curación pasiva (7s), tope decreciente (75->60->50->40) y estaciones
│   └── MonsterAbilityService.lua      # Ejecución en servidor de Q/E/R por monstruo (empezando por Xeno-Alfa)
└── Hunters/
    └── HunterAbilityService.lua       # Ejecución en servidor de Q/E/R (Tanque, Daño, Trampero) y esquive

ReplicatedStorage/
├── Config/
│   ├── MonsterConfig.lua              # Stats, stunDuration, damageMultipliers, evolutionThresholds
│   ├── HunterConfig.lua               # Stats y kits de Tanque, Daño, Trampero
│   └── MatchConfig.lua                # Tiempos (5s reveal, 20s draft, 15s ventaja, 120s Fase 3, 6 nodos)
├── i18n/
│   └── LocaleStrings.lua              # Diccionario bilingüe { en = {...}, es = {...} } + helper t(key, lang)
├── Remotes/                           # RemoteEvents y RemoteFunctions tipados
└── Assets/                            # Modelos ligeros, efectos Neon, partículas, proyectiles

StarterPlayer/
└── StarterPlayerScripts/
    ├── CameraController.client.lua    # Cámara en tercera persona obligatoria (con ajuste por escala del monstruo)
    ├── InputController.client.lua     # Inputs Q, E, R, Click Izq, Shift (esquive), E/F (interactuar/absorber)
    ├── HUDController.client.lua       # Vida + marcador visual de tope pasivo (75/60/50/40), barra evolución, reloj
    └── VFXController.client.lua       # Efectos locales (ceguera de Mini-Alien, láser, alertas direccionales)

Workspace/
├── Lobby/                             # Sala de espera con selector de idioma EN/ES
└── Map/                               # Mapa activo (Spawns, NodeSpawnPoints, HealStations, Geometry)
```

---

## 3. Reglas Específicas de Gameplay a Respetar
- **Reaparición de Puntos de Poder:** Mantener siempre `N` nodos activos (default: `6`) seleccionados de una lista de `>= 12` `NodeSpawnPoints`. Al completarse la absorción de un nodo, elegir un punto libre **respetando distancia mínima** respecto al nodo recién absorbido.
- **Desgaste de Curación (`AttritionHealthService`):**
  - Guardar atributos en el `Humanoid` o en el estado del jugador: `PassiveRegenCap` (inicia en `0.75`, baja en pasos `{0.75, 0.60, 0.50, 0.40}`), `LastDamageTime`.
  - Mostrar el tope actual en la barra de vida del HUD para que el jugador entienda hasta dónde se curará solo.
- **Xeno-Alfa (`R` Látigo de Secuestro):**
  - Usar `WeldConstraint` o `AlignPosition` controlado por servidor con duración máxima de `3.0` segundos y cancelación voluntaria si el jugador vuelve a presionar `R`.
  - Mientras `IsHoldingVictim == true`: aplicar `DamageReductionMultiplier` (ej. `0.6` = 40% menos daño entrante al monstruo), aplicar DoT al cazador atrapado y enviar flag al cliente de la víctima para reducir su cadencia de disparo (ej. `FireRateMultiplier = 0.5`).
- **Xeno-Alfa (`E` Mini-Alien):**
  - Crear entidad/hitbox ligera pegada a la cabeza de la víctima (`HP` muy baja, ej. `15 HP` o 1 golpe aliado). Mientras siga viva: aplica ceguera parcial/oscurecimiento + ralentización/stun + daño continuo.

---

## 4. Internacionalización (EN / ES)
- **Prohibido** escribir textos visibles al jugador directamente en el código de UI.
- Toda cadena debe definirse en `ReplicatedStorage/i18n/LocaleStrings.lua` con claves semánticas (ej. `HUD_STAGE_3_WARNING`, `ABILITY_XENO_E_NAME`, `STATUS_ABSORBING_NODE`).
- Detectar idioma inicial con `LocalizationService.RobloxLocaleId` (si empieza por `"es"` → `"es"`, si no → `"en"`), permitiendo cambio manual desde el HUD del Lobby.

---

## 5. Estética y Rendimiento (Estilo *Evolve* en Roblox)
- Configurar `Lighting`: `Technology = Enum.Technology.ShadowMap`, `ClockTime = 0` (noche), `Brightness = 1.2`, `Ambient = Color3.fromRGB(18, 22, 30)`, y un `Atmosphere` con `Density = 0.42` y color oscuro azulado.
- Usar bloques y mallas ligeras; **evitar** assets con decenas de miles de triángulos o scripts pesados de física en bucles `Heartbeat`.
- Consultar las imágenes en `/references` para mantener las siluetas y el código de color `Neon`:
  - Tanque = Ámbar/Naranja | Daño = Rojo Carmesí | Trampero = Cian | Curación = Verde | Puntos de Poder = Cian/Personalizado por monstruo.

---

## 6. Convenciones de Código Luau
- Usar `--!strict` al inicio de cada `ModuleScript` y `Script` siempre que sea práctico.
- Nombres en inglés para código, variables y servicios (`RoundManager`, `PowerNodeService`); comentarios concisos donde haya lógica no obvia.
- Limpiar conexiones (`RBXScriptConnection`) y objetos temporales al terminar cada ronda para evitar *memory leaks* entre partidas.

---

## 7. Orquestación Swarm y Distribución de Modelos (Antigravity + MCP)
Para optimizar tokens (Google AI Pro) y evitar colisiones al editar instancias en Roblox Studio MCP, el equipo de agentes se divide en **territorios exclusivos** y **2 niveles de modelo**:

### Regla de Asignación de Modelos
- **Gemini Neon (Arquitecto + Lógica Crítica de Servidor):**
  - Orquestador / Integrador (define contratos de `RemoteEvents`, atributos y audita la integración final).
  - Lógica con estado complejo o propensa a *race conditions*: `RoundManager`, `PowerNodeService`, `CombatService`, `AttritionHealthService` y habilidades críticas (ej. agarre/látigo de Xeno-Alfa).
- **Gemini Helium (Ejecución Paralela en Territorios Aislados):**
  - Construcción de escenarios ligeros (`Workspace/Lobby`, `Workspace/Map`, `Lighting`).
  - Internacionalización (`LocaleStrings.lua`), UI/HUD bilingüe (`HUDController`) y controles de cámara/cliente (`CameraController`, `InputController`, `VFXController`).

### Regla Anti-Colisión MCP (3 Etapas Obligatorias por Slice)
1. **Etapa 1 (Lead — Neon):** Crea carpetas base, `RemoteEvents` y `Config`, y fija el contrato exacto de nombres antes de lanzar subagentes.
2. **Etapa 2 (Paralelo — Neon + Helium):** Cada subagente edita **únicamente** su carpeta/servicio asignado; nunca dos agentes sobre el mismo servicio.
3. **Etapa 3 (Lead — Neon):** Audita nombres de instancias/eventos, `--!strict`, ausencia de textos *hardcodeados* y limpieza de conexiones entre rondas.


### Regla de Escalado Dinámico (`MatchConfig.lua`)
* `MatchConfig.ScalingByHunterCount` debe mapear `1, 2, 3, 4` cazadores a `{ ActiveNodes, MonsterHealthMult, MonsterDamageMult, Stage3Duration, GrabDurationMult }`:
  * `1`: `{ ActiveNodes = 2, MonsterHealthMult = 0.40, MonsterDamageMult = 0.75, Stage3Duration = 60, GrabDurationMult = 0.40 }`
  * `2`: `{ ActiveNodes = 3, MonsterHealthMult = 0.60, MonsterDamageMult = 0.85, Stage3Duration = 80, GrabDurationMult = 0.75 }`
  * `3`: `{ ActiveNodes = 4, MonsterHealthMult = 0.80, MonsterDamageMult = 0.95, Stage3Duration = 100, GrabDurationMult = 1.00 }`
  * `4`: `{ ActiveNodes = 6, MonsterHealthMult = 1.00, MonsterDamageMult = 1.00, Stage3Duration = 120, GrabDurationMult = 1.00 }`
* `PowerNodeService.lua` y `RoundManager.server.lua` deben leer siempre esta tabla en lugar de hardcodear `6` nodos o `100%` de vida, y manejar desconexiones ajustando `MaxHealth` conservando el porcentaje de vida actual.
