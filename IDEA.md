# IDEA.md — HUNT PROTOCOL (Diseño de Juego / GDD)

> **Nombre oficial:** **HUNT PROTOCOL** (bilingüe EN / ES)  
> **Plataforma:** Roblox (Tercera Persona obligatoria)  
> **Género:** Multijugador asimétrico 1 vs 4 (inspirado en *Evolve*)  
> **Idiomas soportados:** Español (`es`) e Inglés (`en`) desde el día uno.

---

## 1. Concepto y Fantasía Central
Un juego multijugador asimétrico **1 Monstruo contra 4 Cazadores** en mapas oscuros y tensos.  
El monstruo comienza débil, sigiloso y enfocado en escapar, pero absorbe **Puntos de Poder** repartidos por el mapa para evolucionar de **Fase 1 → Fase 2 → Fase 3**, cambiando los papeles de presa a jefe final.

El elenco mezcla **monstruos icónicos de la cultura general** (con nombres y diseños estilizados aptos para Roblox) contra **cazadores tácticos** en tercera persona, con gráficos ligeros pero con iluminación y atmósfera estilo *Evolve*.

---

## 2. Flujo de la Partida (Duración objetivo: 6–8 minutos)

1. **Revelación del Mapa (5 seg):** Todos los jugadores ven qué mapa tocó para planear su estrategia.
2. **Selección a Ciegas / Draft (20 seg):**
   - El Monstruo elige su criatura según el terreno (sin ver qué eligieron los cazadores).
   - Los 4 Cazadores eligen su arquetipo/personaje para adaptarse al mapa (sin ver qué monstruo eligió el rival).
3. **Ventaja Inicial + Intro de Nave de Descenso (15 seg):**
   - El Monstruo aparece primero en el mapa para alejarse, ocultarse y buscar su primer Punto de Poder. Los **5 o 6 Puntos de Poder** ya están activos.
   - Simultáneamente, los **4 Cazadores** ven una mini-animación cinemática llegando al mapa dentro de una **nave de descenso** (luces de alerta rojas, aviso del objetivo y apertura de compuerta). Al cumplirse los 15 segundos, aterrizan/descienden al punto de despliegue y comienza la caza en tercera persona.
   - *(Nota MVP: En Slice 1 se reserva la ventana de 15 seg en `RoundManager`; la animación de la nave con `TweenService` y cámara cinemática se añade en un slice posterior de pulido).*
4. **Dinámica de Puntos de Poder (Reaparición Instantánea):**
   - Siempre hay **5 o 6 puntos activos** (más puntos que cazadores, impidiendo que los 4 jugadores campeen todo el mapa).
   - Para absorber un punto, el Monstruo debe canalizar **5–6 segundos** (genera haz de luz `Neon` y sonido direccional que alerta a cazadores cercanos). Recibir daño interrumpe la canalización.
   - **Regla clave:** En cuanto el Monstruo termina de absorber un punto, ese punto desaparece y **aparece inmediatamente uno nuevo en otra zona lejana del mapa**.
   - El diseño visual de los puntos cambia según el monstruo de la partida (huevos/biomasa para Xeno-Alfa, grietas para Demogorgon, balizas de plasma para Cazador Estelar), pero la lógica del servidor es idéntica.
5. **Progresión de Fases:**
   - **Fase 1 (0 puntos absorbidos):** Presa escurridiza. Poca vida/daño; habilidades centradas en movimiento, invisibilidad y *stuns* para escapar.
   - **Fase 2 (2 puntos absorbidos):** Acechador. Crece o mejora equipamiento, recupera armadura y desbloquea su primera habilidad de ataque real. Puede castigar a cazadores aislados.
   - **Fase 3 (4 puntos absorbidos):** Jefe Final. Los Puntos de Poder se apagan, el reloj cambia a **2:00 minutos** y el monstruo desbloquea su kit ofensivo completo.
6. **Contrajuego y Condiciones de Victoria en Fase 3:**
   - **Puntos Débiles:** Las zonas `Neon` del monstruo en Fase 3 reciben **1.5x de daño** por precisión.
   - **Ventanas de Castigo:** Los ataques definitivos tienen carga visual/sonora de **0.8–1.2 seg**; esquivarlos o cortarlos con *stun* deja expuesto al monstruo.
   - **Suministro de Emergencia:** Al iniciar Fase 3 cae una cápsula en el mapa con recarga rápida de habilidades / munición elemental para forzar decisiones tácticas.
   - **Victoria del Monstruo:** Eliminar a los 4 cazadores antes de que termine el reloj.
   - **Victoria de los Cazadores:** Matar al monstruo en cualquier fase **O** que al menos 1 cazador sobreviva los 2:00 minutos de la Fase 3.

---

## 3. Sistema de Curación y Desgaste (Sin rol de Soporte/Médico)
No existe clase de Soporte/Médico para evitar dependencias en partidas públicas. En su lugar se usa un sistema de **desgaste acumulativo**:

- **Regeneración Pasiva Decreciente:** Tras **7 segundos sin recibir daño**, un cazador recupera vida lentamente (~5% por segundo), pero solo hasta su **tope actual de regeneración**.
- **Escalones de Desgaste:**
  - Inicio de partida: Vida al **100%**, tope de regeneración pasiva en **75%**.
  - Cada vez que el cazador usa un suministro de curación del mapa (o es derribado), su tope pasivo baja un escalón: **75% → 60% → 50% → 40%** (piso mínimo).
- **Estaciones de Curación en el Mapa:** 3–4 estaciones fijas con luz verde `Neon` (interacción de 2 seg, curan +50% hasta 100%, enfriamiento de 45 seg). Sirven también como puntos de emboscada para el monstruo.

---

## 4. Roster de Monstruos y Balance

### Tabla de Stats — Grupo MVP (Primeros 3)

| Monstruo | Mapa Ideal | Vida | Daño | Duración de Stun | Fuerte contra | Débil contra |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Xeno-Alfa** *(MVP #1)* | Mapas cerrados (Laboratorios, Naves) | Media | Medio-Alto | **1.2 seg** | Armas de energía / Trampas de suelo | **Fuego / Escopetas de impacto** |
| **Demogorgon** | Mapas verticales (Ciudad en Ruinas) | Muy Alta | Muy Alto | **1.0 seg** | Balas normales / Escopetas | **Fuego / Plasma** |
| **Cazador Estelar** *(Todoterreno)* | Equilibrado en todos los mapas | Baja | Medio-Alto *(a rango)* | **1.4 seg** | Combate a media/larga distancia | **Pulso / Luz** (apagan camuflaje) |

### Kits Detallados (Esquema 3ra Persona: Click Izq = Básico, Q = Movilidad, E = Stun/Control, R = Ataque Fuerte)

#### 1. Xeno-Alfa *(Estilo Alien — Prioridad MVP)*
- **Fase 1 (`Q` Carrera de Paredes / Impulso):** Impulso rápido hacia adelante con capacidad de adherirse/correr brevemente por paredes.
- **Fase 1 (`E` Lanzar Mini-Alien):** Lanza un *Abrazacaras* a un cazador. Si impacta, se pega a su cabeza, **cegándolo, aturdiéndolo y metiendo buen daño**, pero es **muy fácil de quitar** (1–2 disparos o un golpe de un compañero lo elimina al instante).
- **Fase 2 (`R` Látigo de Secuestro):** Engancha a un cazador con la cola y **lo arrastra hasta por 3 segundos** hacia donde el Alien quiera (puede soltarlo antes si lo desea).
  - Mientras está atrapado, el cazador recibe **daño por segundo (DoT)**.
  - **Escudo Táctico:** Mientras carga al cazador, Xeno-Alfa recibe **daño reducido** de los demás jugadores, y el cazador atrapado puede seguir disparándole pero con **cadencia reducida**. Permite aislar enemigos o escapar bajo fuego cruzado.
- **Fase 3 (Forma Reina / Alfa):** `Q` evoluciona a **Salto Depredador** (inmoviliza al caer hasta que un Tanque lo quite), `E` lanza **2 Mini-Aliens** en abanico y activa la pasiva **Sangre Ácida** (charcos de ácido al recibir daño cuerpo a cuerpo).
- **Evolución Visual:** Pequeño y encorvado negro mate (Fase 1) → Alto y esbelto con cola larga punta `Neon` verde ácido (Fase 2) → Cresta de Reina y venas brillantes verde ácido (Fase 3).

#### 2. Demogorgon *(La Bestia Saltadora)*
- **Fase 1 (`Q` Salto de Rebote):** Salto largo; si toca una pared o estructura en el aire, puede **rebotar una segunda vez**.
- **Fase 1 (`E` Rugido Sísmico):** Empuja y desorienta a cazadores cercanos para abrir paso hacia un punto de poder.
- **Fase 2 (`R` Zarpazo en Picada):** Activado en el aire tras un salto, cae haciendo daño en área y rompiendo escudos.
- **Fase 3 (Forma Alfa):** `Q` reduce su enfriamiento a la mitad y `R` evoluciona a **Agarre Feral** (atrapa a un cazador y lo **lanza** contra sus compañeros como proyectil).
- **Evolución Visual:** Sabueso feral cuadrúpedo/encorvado con pétalos cerrados (Fase 1) → Humanoide musculoso con pétalos entreabiertos y brillo carmesí tenue (Fase 2) → Bestia alfa masiva con boca abierta `Neon` carmesí y grietas de energía (Fase 3).

#### 3. Cazador Estelar *(Estilo Predator — Todoterreno)*
- **Fase 1 (`Q` Camuflaje Óptico):** Invisibilidad casi total desde el inicio (dispositivo de muñeca según el lore; se apaga con pulso/luz o al atacar).
- **Fase 1 (`E` Red Táctica):** Inmoviliza a 1 cazador en el sitio para escapar.
- **Fase 2 (`R` Cañón de Plasma):** Disparo cargado a media distancia con mira láser roja visible (permite esquive).
- **Fase 3 (Elder Berserker):** `R` dispara una **ráfaga sobrecargada de plasma** y sus ataques básicos usan **cuchillas dobles de `Neon` carmesí** en área.
- **Evolución Visual (Por Rango y Equipo, no solo tamaño):** Explorador joven ligero sin biomáscara y garras cortas (Fase 1) → Cazador táctico con biomáscara metálica, armadura de malla y cañón de hombro (Fase 2) → Elder Berserker con armadura pesada, trofeos de cráneos, visor carmesí `Neon` y cuchillas dobles de plasma (Fase 3).

### Expansión Futura (Post-MVP)
- **Sujeto 096 / Anomalía** *(SCP — Mapas con niebla/poca visibilidad):* Vida Alta, Stun 1.0s (inmune en Fase 3), Parpadeo + Estática visual + Frenesí indetenible.
- **X-Runner** *(Sonic.exe — Mapas abiertos):* Vida Media-Baja, Stun 1.2s, Velocidad extrema + Clon falso + Embestida que rebota entre cazadores + Dominio Corrupto.

---

## 5. Arquetipos de Cazadores (Tercera Persona)
Todos los cazadores tienen **esquive/propulsor (`Shift` o doble `Espacio`)** con barra de energía y 3 habilidades (`Q`, `E`, `R`). Cada arquetipo tiene silueta y color `Neon` inconfundibles en la oscuridad:

| Arquetipo | Color `Neon` y Silueta | Rol | Habilidades Base (`Q`, `E`, `R`) |
| :--- | :--- | :--- | :--- |
| **Tanque** *(El Coloso)* | **Ámbar / Naranja** (escala ~1.25x, ancho) | Rescate y línea frontal | **Q:** Placaje de Rescate (arranca al Alien/Demogorgon de encima de un aliado)<br>**E:** Escudo de Choque (bloquea daño frontal y frena cargas)<br>**R:** Provocación / Armadura grupal |
| **Daño (DPS)** | **Rojo Carmesí** (silueta estándar táctica) | Castigar debilidades elementales | **Q:** Disparo Cargado / Ráfaga<br>**E:** Granada Elemental (Fuego o Pulso)<br>**R:** Sobrecarga (más cadencia y daño por 6 seg) |
| **Trampero** | **Cian / Azul** (silueta ágil con mochila Domo) | Control, rastreo y anti-sigilo | **Q:** Bengala / Escáner (revela invisibilidad y sombras)<br>**E:** Mina de Estasis (ralentización fuerte)<br>**R:** Domo Móvil (encierra al monstruo 45 seg) |

*Nota de variedad:* Cada arquetipo tendrá una versión **Estándar** (siempre disponible) y variantes inspiradas en cultura general (ej. Spartan, Slayer, Ingeniero de Estasis, Cazador de Sombras) para adaptarse al mapa.

---

## 6. Mapas y Dirección Visual (Estilo *Evolve* ligero en Roblox)
- **4 Arquetipos de Mapa:**
  1. *Complejo Subterráneo* (cerrado — favorece a Xeno-Alfa y Anomalía).
  2. *Ciudad en Ruinas* (vertical — favorece a Demogorgon).
  3. *Bosque Nocturno* (abierto con niebla — favorece a X-Runner y Anomalía).
  4. *Base Industrial* (mixto — mapa balanceado / ideal para pruebas MVP y Cazador Estelar).
- **Optimización Visual:**
  - `Lighting.Technology = ShadowMap` + `Atmosphere` para neblina densa y atmósfera oscura sin lag.
  - Materiales ligeros (`SmoothPlastic`, `Metal`, `Slate`, `Concrete`) en tonos oscuros.
  - Material `Neon` reservado **exclusivamente** para lectura de gameplay: Puntos de Poder, visores/linternas de cazadores, estaciones de curación y ojos/puntos débiles del monstruo.

---

## 7. Internacionalización (EN / ES)
- El juego debe detectar automáticamente el idioma del jugador vía `LocalizationService.RobloxLocaleId` (`es-*` → Español, cualquier otro → Inglés) y ofrecer un botón rápido en el Lobby para cambiar entre **ES / EN**.
- Ningún texto de UI (HUD, nombres de habilidades, mensajes de fase, botón de interacción) debe ir *hardcodeado* en scripts; todos se leen desde `ReplicatedStorage/i18n/LocaleStrings.lua`.

---

## 8. Lobby (Básico en MVP → Expandible)
- **Versión MVP (Slice 1 — Básico y ligero):**
  - Sala/plataforma cerrada estilo base espacial/industrial oscura, ubicada físicamente lejos (o elevada) de `Workspace/Map` para que los jugadores en espera no interfieran con la partida.
  - Incluye: `SpawnLocation` seguro, iluminación tenue estilo *Evolve*, tablero/pantalla en pared (`SurfaceGui`) mostrando el estado de la sala (ej. *"Esperando jugadores: 1/2"* o *"Partida en curso"*) y selector rápido de idioma **ES / EN**.
- **Versión Post-MVP (Expansión):**
  - Vitrinas 3D de monstruos y cazadores, tienda cosmética, tabla de victorias y área interactiva de práctica de movimiento/disparo mientras inicia la ronda.


---

## 9. Balance Dinámico según Número de Cazadores
Para que la partida sea justa desde 1v1 (pruebas o servidores pequeños) hasta 1v4, `MatchConfig.lua` escala los nodos activos, la vida, el daño y el reloj de Fase 3 según `hunterCount` al iniciar la ronda:

| Cazadores | Nodos Activos | Vida del Monstruo | Daño del Monstruo | Reloj Fase 3 | Ajuste de Agarre / Mini-Alien |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **1 Cazador** *(1v1)* | **2** | **40%** | **75%** | 60 seg | Se suelta solo rápido (1.2s) o presionando `Espacio` (sin aliado de rescate). |
| **2 Cazadores** *(1v2)* | **3** | **60%** | **85%** | 80 seg | Duración reducida un 25% (látigo máx. 2.2s). |
| **3 Cazadores** *(1v3)* | **4** | **80%** | **95%** | 100 seg | Normal. |
| **4 Cazadores** *(1v4)* | **6** | **100%** | **100%** | 120 seg | Normal (diseño completo). |

* **Desconexiones a media partida:** Si un cazador se desconecta durante la ronda, el servidor ajusta `MaxHealth` del monstruo proporcionalmente (conservando su porcentaje de vida actual) y desactiva nodos sobrantes si exceden el nuevo límite.

### Estética de los Nodos de Absorción (3 Monstruos Principales)
Todos usan la misma lógica de servidor (`PowerNodeService.lua`), pero cambian su aspecto visual según el monstruo elegido:
* **Xeno-Alfa (Nodo de Biomasa):** Racimo de huevos biomecánicos y resina oscura con pulso `Neon` verde ácido y niebla orgánica.
* **Demogorgon (Nodo de Grieta):** Fisura interdimensional en el suelo con zarcillos orgánicos oscuros y energía `Neon` rojo carmesí.
* **Cazador Estelar (Baliza de Plasma):** Trípode metálico alienígena que proyecta un rayo vertical de plasma `Neon` cian y rojo.
