# Breakout

Un Breakout clásico hecho en **Godot 4.8** (GDScript con tipado estático, renderer Compatibility) como proyecto de aprendizaje de desarrollo de videojuegos.

## Controles

| Acción | Teclas |
|---|---|
| Mover la paleta | ← / → o A / D |
| Sacar la pelota | Espacio |
| Pausa | Esc |

## Características

- Rebote con ángulo según el punto de impacto en la paleta y saque dirigido.
- Ladrillos de varios golpes, puntuación, vidas y récord persistente.
- Menú principal, pausa, pantallas de victoria y game over.
- Juice: animación de ruptura, partículas, screen shake y efectos de sonido.

## Descargar y jugar

Cada versión publicada incluye el build web en [Releases](../../releases). Descomprime el zip y sírvelo con un servidor HTTP (por ejemplo `python3 -m http.server` dentro de la carpeta); abrir `index.html` directamente desde el disco no funciona.

## Desarrollo

Abre la carpeta del proyecto con Godot 4.8. Para exportar desde la terminal:

```bash
godot --headless --path . --import
godot --headless --path . --export-release "Web" build/web/index.html
```

## Flujo de versiones

- `main` está protegida: todo cambio entra por pull request con el export web en verde (`ci.yml`).
- Los PR se fusionan con squash; el título del PR (conventional commit) decide la versión al llegar a `main` (`release.yml`):
  - `tipo!:` → major, `feat:` → minor, `fix:` → patch; `docs:`, `chore:`, `refactor:`, `ci:` no publican versión.
- Cada versión crea su tag `vX.Y.Z`, una GitHub Release con el build web y, si están configurados `ITCH_GAME` y `BUTLER_API_KEY`, la publica en itch.io.
