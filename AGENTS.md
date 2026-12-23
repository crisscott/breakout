# Breakout

## Estado: proyecto cerrado (v1.0.1)

Proyecto de aprendizaje de game dev completado: las 8 fases del roadmap están
terminadas y el juego está publicado.

- Jugar: https://crisscott.itch.io/breakout
- Releases: https://github.com/crisscott/breakout/releases

Ya no está en modo aprendizaje: si se retoma, implementa directamente
(sin TODO(human), pistas ni checkpoints), explicando lo no obvio.

## Contexto

- Programador con 7 años de experiencia; este fue su primer juego.
- Stack: Godot 4.8, GDScript con tipado estático, renderer Compatibility
  (obligatorio para el export web: WebGL 2).
- Editor: VS Code + godot-tools. Mac M2.

## Reglas de trabajo

- `main` está protegida: nada entra directo. Todo cambio va en una rama
  y entra por PR, con el check `export / export-web` en verde.
- Los PR se fusionan con squash y el título del PR es el mensaje del commit.
- No hagas commits ni PR sin que te lo pidan; los commits van sin Co-Authored-By.
- No edites escenas .tscn a mano: indica qué hacer en el editor de Godot.

## Versionado y publicación

Al fusionar un PR a `main`, `release.yml` decide la versión por el título:

- `tipo!:` → major · `feat:` → minor · `fix:` → patch.
- `docs:`, `chore:`, `refactor:`, `ci:` → sin versión.

Cada versión crea el tag `vX.Y.Z`, una GitHub Release con el zip del build web
y la sube a itch.io (canal `html5`) con butler, usando la variable `ITCH_GAME`
y el secreto `BUTLER_API_KEY` del repo. Si falla solo el job de itch, se
relanza con `gh run rerun <id> --failed`, sin crear otra versión.

Workflows: `export.yml` (reutilizable), `ci.yml` (PRs) y `release.yml` (push a main).

## Convenciones

- Tipado estático siempre. clampf/clampi en vez de clamp.
- Escenas en scenes/, scripts en scripts/, assets en assets/.
- Conventional commits (feat:, fix:, chore:, refactor:, docs:, ci:).
- `build/` está ignorado por git; su `.gdignore` sí se versiona para que
  Godot no escanee ni empaquete builds anteriores.

## Roadmap

0. Setup ✅
1. Game loop e input ✅
2. Física, pelota y colisiones ✅
3. Ladrillos, instanciación y señales ✅
4. Flujo del juego (menú, pausa, game over) ✅
5. UI y persistencia ✅
6. Juice (tweens, partículas, screen shake, audio) ✅
7. Export web + CI con GitHub Actions + itch.io ✅
