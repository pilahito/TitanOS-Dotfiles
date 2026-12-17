# TitanOS · perfiles de dotfiles

Sistema para tener varios escritorios de Hyprland como **perfiles intercambiables**
en una sola cuenta (CachyOS + Hyprland 0.57 con configuración en Lua).

- `cambiar-perfil.sh NOMBRE` guarda el perfil activo, copia el elegido a `~/.config`,
  fuerza teclado español y avisa de cerrar sesión. `--simular NOMBRE` muestra qué cambiaría
  sin tocar nada. Siempre hace copia de seguridad antes.
- `perfiles/*/perfil.conf` describe cada perfil: nombre, estado, origen y escritorio.

## Qué incluye y qué no
Incluye solo archivos propios. **No** incluye configuraciones de terceros (end4-pC, 43PR,
Caelestia): descárgalas de su repositorio original y colócalas en `perfiles/NOMBRE/config/`.
El perfil `noctalia` está basado en la configuración de `cachyos-hypr-noctalia`, cuyo paquete
declara la licencia GPL-1.0-only; respeta sus condiciones si redistribuyes. No se incluyen binarios (como `hyprbars.so`), copias
de seguridad, fondos ni datos personales.

## Uso
1. Copia esta carpeta a `~/dotfiles-perfiles/`.
2. Sustituye el marcador de usuario: `grep -rl /home/USUARIO . | xargs sed -i "s|/home/USUARIO|$HOME|g"`.
3. Ajusta `monitors.lua` a tus pantallas.
4. Prueba con `./cambiar-perfil.sh --simular noctalia` antes de cambiar de verdad.

Estado: pruebas parciales. Los perfiles marcados «Sin verificar» no se han probado en sesión real.

## Créditos
Este proyecto no es el autor de los escritorios que gestiona. Cada uno pertenece a sus creadores:

| Perfil / pieza | Creadores | Licencia |
| --- | --- | --- |
| Noctalia (escritorio) | https://github.com/noctalia-dev/noctalia | MIT (según el paquete) |
| Base del perfil `noctalia` | https://github.com/cachyos/cachyos-hypr-noctalia | GPL-1.0-only (según el paquete) |
| Perfil `caelestia` | https://github.com/caelestia-dots/caelestia y https://github.com/caelestia-dots/shell | shell: GPL-3.0-only (según el paquete); dotfiles: consulta su repositorio |
| Perfil `43pr` | https://github.com/43PR/dotfiles | consulta su repositorio |
| Perfil `original` (end4-pC) | https://github.com/pctrade/end4-pC, basado en https://github.com/end-4/dots-hyprland | consulta su repositorio |
| Quickshell | https://git.outfoxxed.me/quickshell/quickshell | LGPL-3.0-only (según el paquete) |

Para usar un perfil de terceros, descárgalo de su repositorio y colócalo en `perfiles/NOMBRE/config/`.

## Qué es TitanOS y hacia dónde va
TitanOS es el gestor del **rendimiento y de los temas del sistema**, y debe funcionar con
**cualquier plataforma de dotfiles** (end4, Caelestia, Noctalia, 43PR, ML4W, HyDE, etc.).
Esto es una **hoja de ruta: no todo está implementado**.

| Área | Qué hace o haría | Estado |
| --- | --- | --- |
| Perfiles de dotfiles | Cambiar de plataforma con copia de seguridad y vuelta atrás | Existe: `cambiar-perfil.sh` |
| Temas del sistema | Aplicar temas completos (barra, menús, colores) de cada plataforma | Parcial: temas de Noctalia y end4-pC |
| Rendimiento | Ver CPU, temperatura, GPU, memoria, discos y servicios | Existe: solo lectura, en la app TitanOS (aún no publicada) |
| Rendimiento | Ajustar el sistema (energía, procesos, arranque) | Idea |
| Tienda | Catálogo de temas, dotfiles y fondos con enlace al autor original | Idea |
| Radar de dotfiles | Avisar de dotfiles nuevos compatibles con tu Hyprland | Existe en la app (aún no publicada) |
| Comunidad | Aportar perfiles y temas con issues y pull requests | Idea |

Los periféricos (ratón, auriculares, teclado, placa base, RGB y similares) **no forman parte de
TitanOS**: los gestiona [Khaos](https://github.com/pilahito/Khaos), un proyecto independiente.

Cada elemento de la tienda debería indicar su autor, su enlace y su licencia, y no redistribuir
nada sin permiso. Las ideas y contribuciones son bienvenidas en los issues.
