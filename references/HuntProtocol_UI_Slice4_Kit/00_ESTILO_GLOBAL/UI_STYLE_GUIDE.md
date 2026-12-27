# HUNT PROTOCOL — GUÍA DE ESTILO UI & ANIMACIONES GLOBALES (ROBLOX STUDIO)

## 1. Paleta de Colores Oficial
- **Fondo Principal / Paneles Obsidiana:** `#080A0D` (`BackgroundTransparency = 0.18` a `0.25`)
- **Sub-paneles / Filas:** `#0D1015` (`BackgroundTransparency = 0.25`)
- **Bordes Finos Inactivos (`UIStroke`, Thickness 1–1.5):** `#2B323C`
- **Acento Principal (Rojo Sangre — Activo / Alertas / Botón Principal):** `#D90429` y brillo oscuro `#8B0015`
- **Texto Principal:** `#F1F5F9` | **Texto Secundario:** `#94A3B8`
- **Colores de Clase:**
  - Tanque: Ámbar `#FF9F1C`
  - Daño / DPS: Rojo Carmesí `#D90429`
  - Trampero: Cian Eléctrico `#00D4FF`
  - Estación Médica: Verde Esmeralda `#10B981`

## 2. Tipografías Nativas en Roblox Studio
- **Títulos y Alertas Grandes (`HUNT PROTOCOL`, `VICTORY`, `BLIND DRAFT`):** `Enum.Font.Michroma` (Bold)
- **UI General, Botones, Habilidades y Números (`08:45`, `110/110`, `4.2s`):** `Enum.Font.RobotoMono` (Bold en encabezados/botones, Regular/Medium en descripciones — al ser monoespaciada evita que los números brinquen al cambiar)
- **Micro-datos de Consola (`PING: 28ms`, `CLIENT v1.0.4`):** `Enum.Font.Code`

## 3. Cámara Global (Tercera Persona Estilo Fortnite)
- **Tanto Cazadores como Monstruos se juegan siempre en 3ra persona sobre el hombro.**
- Configurar `Humanoid.CameraOffset = Vector3.new(2.0, 0.5, 0)` (o ajustable por escala en el Tanque/Monstruo) con Shift-Lock táctico en combate para que el personaje quede a la izquierda de la mira central.

## 4. Módulo Reutilizable de Animaciones (`UIGlitchAnimator.luau`)
Crear un `ModuleScript` compartido en `ReplicatedStorage/Shared/UI/UIGlitchAnimator` con:
- `PlayGlitchText(label)`: Duplica brevemente 2 capas fantasma (rojo `#D90429` y blanco tenue), desplaza `±3–6px` en X durante `0.08–0.14s` y restaura.
- `DecodeText(label, finalText, duration)`: Efecto terminal (`H#N7_PR0T0C0L` -> `HUNT PROTOCOL`) en `0.25–0.35s`.
- `AttachHoverButton(button, accentColor)`: Al pasar el cursor, desplaza el texto/contenido `+8px` a la derecha (`TweenService`, `0.12s`, `Quint.Out`), ilumina el `UIStroke` en `accentColor` y dispara SFX de clic táctico.
- `TransitionPanelIn(frame)`: Destello rápido de opacidad + micro-desplazamiento horizontal (`0.15s`) al abrir cualquier menú u overlay.
- `CreateScanlineOverlay(screenGui)`: Capa global `ImageLabel` (`ZIndex = 100`, `Active = false`, `ImageTransparency = 0.94`) con líneas CRT finas que descienden lentamente.
