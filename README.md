# HUNT PROTOCOL

Juego multijugador asimétrico **1v4** en tercera persona para **Roblox** (estilo *Evolve*), bilingüe (**ES / EN**) y con arquitectura *server-authoritative*.

Un jugador controla a un **Monstruo** que evoluciona absorbiendo Nodos de Biomasa (**Fase 1 → Fase 2 → Fase 3**), mientras hasta **4 Cazadores** (Tanque, Daño y Trampero) lo rastrean y neutralizan antes de que alcance su forma definitiva.

---

## Documentación del proyecto

- **[IDEA.md](./IDEA.md)** — Diseño completo del juego (bucle de partida, monstruos, cazadores, curación con desgaste y balance).
- **[TASKS.md](./TASKS.md)** — Plan de construcción por *Slices* incrementales y criterios de aceptación.
- **[AGENTS.md](./AGENTS.md)** — Estructura obligatoria en Roblox Studio, contratos y reglas de ingeniería Luau (`--!strict`).
- **[references/](./references/)** — Láminas de referencia visual (siluetas, arquetipos y línea de evolución).

---

## Estado actual (Roadmap por Slices)

| Slice | Alcance | Estado |
| :--- | :--- | :--- |
| **Slice 1** | Esqueleto 1vN, escalado dinámico (`1v1`–`1v4`), Lobby oscuro, arena de prueba, cámara 3ra persona, HUD bilingüe `ES/EN`, Nodos de Biomasa | **Completado** |
| **Slice 2** | **Xeno-Alfa** completo en sus **3 fases** (rigs PBR 2K, 20 animaciones base, zarpazo, Dash/Salto `Q`, Mini-Alien `E`, Látigo de Secuestro `R`, Sangre Ácida en Fase 3) | **Completado** |
| **Slice 3** | Arquetipos de Cazadores (**Tanque**, **Daño**, **Trampero**) con `Q/E/R`, esquive (`Shift`) y Curación con Desgaste (`75% → 60% → 50% → 40%`) + Estaciones | Pendiente |
| **Slice 4** | Revelación de Mapa (5s), Draft (20s), Puntos Débiles `1.5x` en Fase 3, Suministro de Emergencia y reloj final | Pendiente |
| **Slice 5** | Pulido visual (Mapa/HUD/Audio) y expansión de roster (Demogorgon, Cazador Estelar, mapas adicionales) | Pendiente |

---

## Cómo abrir y probar el juego en Roblox Studio

1. Abre **[hunt-protocol.rbxl](./hunt-protocol.rbxl)** en **Roblox Studio**.
2. En el menú superior **Prueba (Test)** → **Start Test Session** → **Servidor y clientes (F7)** con **2 jugadores** (1 Monstruo + 1 Cazador).
3. Controles actuales del Monstruo (**Xeno-Alfa**):
   - **Click Izq:** Zarpazo (`ClawSlash`)
   - **`Q`:** Carrera / Salto Depredador (`DashLeap` / `PredatorLeap`)
   - **`E`:** Lanzar Mini-Alien (`Spit`)
   - **`R` (Fase 2+):** Látigo de Secuestro (`WhipLash`, presionar de nuevo para soltar)
   - **Mantener `F` / interactuar cerca de un nodo:** Absorber Biomasa (`Absorb`, 2 nodos → Fase 2, 4 nodos → Fase 3)

---

## Guía para Animación (Colaboración en Blender → Roblox)

Si vas a trabajar o mejorar animaciones para el proyecto, los **3 modelos rigged listos con materiales PBR 2K** están en el repositorio:

| Fase | Archivo FBX (Rigged) | Mapas PBR 2K | Huesos clave extra |
| :--- | :--- | :--- | :--- |
| **Fase 1** (Cuadrúpedo) | `Xeno_Export/Xeno_Fase1_Quadruped.fbx` | `Xeno_Export/*.png` | `Tail1..Tail5`, `Jaw`, `InnerJaw_Base`, `InnerJaw_Tip` |
| **Fase 2** (Encorvado ágil) | `Xeno_Fase2_Export/Xeno_Fase2.fbx` | `Xeno_Fase2_Export/*.png` | `Tail1..Tail5`, `Jaw` |
| **Fase 3** (Alfa pesado) | `Xeno_Fase3_Export/Xeno_Fase3.fbx` | `Xeno_Fase3_Export/*.png` | `Tail1..Tail5`, `Jaw` |

### Estándar técnico obligatorio para todas las animaciones
- **FPS:** `30 fps`.
- **IN-PLACE:** la raíz (`mixamorig:Hips`) **no debe avanzar en el eje de desplazamiento horizontal** (Roblox controla la velocidad de movimiento).
- **Bucles perfectos** (`Idle`, `Run`, `Absorb`): el último fotograma debe ser idéntico al fotograma 1.
- **Respetar los nombres exactos de los huesos** (`mixamorig:*`, `Tail1..Tail5`, `Jaw`, `InnerJaw_Base`, `InnerJaw_Tip`) sin renombrar ni re-emparentar el Armature.

### Lista de animaciones por Fase / Personaje
- **Xeno-Alfa Fase 1:** `Stage1_Idle`, `Stage1_QuadrupedRun`, `Stage1_ClawSlash`, `Stage1_DashLeap`, `Stage1_Spit`, `Stage1_Absorb`
- **Xeno-Alfa Fase 2:** `Stage2_Idle`, `Stage2_Run`, `Stage2_ClawSlash`, `Stage2_PredatorLeap`, `Stage2_Spit`, `Stage2_WhipLash`, `Stage2_Absorb`
- **Xeno-Alfa Fase 3:** `Stage3_Idle`, `Stage3_Run`, `Stage3_ClawSlash`, `Stage3_PredatorLeap`, `Stage3_Spit`, `Stage3_WhipLash`, `Stage3_Absorb`
- **Próximamente (Slice 3 — Cazadores):** animaciones base para Tanque, Daño y Trampero (Idle, Run, Dodge/Jetpack, Shoot, Habilidades `Q/E/R`, Atrapado por Látigo).

### Formato de entrega recomendado
- Exporta cada animación como **`.fbx`** (con *Baked Animation* activado y *Add Leaf Bones* desactivado) usando la convención `<Personaje>_<Fase>_<Accion>.fbx`, o entrega el `.blend` con una **Action** nombrada por animación para importarlo directo a `ReplicatedStorage/Assets/XenoAlfa/Animations`.
