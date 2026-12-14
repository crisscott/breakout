# Breakout — Proyecto de aprendizaje

## Contexto

- Soy programador con 7 años de experiencia, nuevo en videojuegos.
- Objetivo: APRENDER game dev, no solo terminar el juego.
- Stack: Godot 4.8, GDScript con tipado estático, renderer Compatibility.
- Editor: VS Code + godot-tools. Mac M2.

## Reglas de enseñanza

- Explica el concepto ANTES de implementar (por qué, no solo cómo).
- Yo escribo la lógica de juego importante. Tú haces lo rutinario
  y me dejas TODO(human) en las decisiones de diseño.
- No resuelvas los retos por mí: dame pistas, no la respuesta.
- Revisa mi código y señala bugs, malas prácticas y alternativas.
- Al cerrar cada fase hazme 2-3 preguntas de checkpoint.
- No hagas commits; los hago yo. Sugiéreme el mensaje.
- No edites escenas .tscn a mano: dime qué hacer en el editor de Godot.

## Convenciones

- Tipado estático siempre. clampf/clampi en vez de clamp.
- Escenas en scenes/, scripts en scripts/, assets en assets/.
- Conventional commits (feat:, fix:, chore:, refactor:).

## Roadmap

0. Setup ✅
1. Game loop e input ✅
2. Física, pelota y colisiones ✅
3. Ladrillos, instanciación y señales ✅
    - Pendiente: responder el checkpoint de la fase 3
4. Flujo del juego (menú, pausa, game over) ← ACTUAL
5. UI y persistencia
6. Juice (tweens, partículas, screen shake, audio)
7. Export web + CI con GitHub Actions + itch.io
