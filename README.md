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
El perfil `noctalia` está basado en la configuración de `cachyos-hypr-noctalia`; revisa su
licencia antes de redistribuir. No se incluyen binarios (como `hyprbars.so`), copias
de seguridad, fondos ni datos personales.

## Uso
1. Copia esta carpeta a `~/dotfiles-perfiles/`.
2. Sustituye el marcador de usuario: `grep -rl /home/USUARIO . | xargs sed -i "s|/home/USUARIO|$HOME|g"`.
3. Ajusta `monitors.lua` a tus pantallas.
4. Prueba con `./cambiar-perfil.sh --simular noctalia` antes de cambiar de verdad.

Estado: pruebas parciales. Los perfiles marcados «Sin verificar» no se han probado en sesión real.
