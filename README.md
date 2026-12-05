# dotfiles
Configuración personal de CachyOS + Omarchy (Hyprland). Los archivos siguen la misma estructura que `$HOME`.

No se incluyen secretos, cachés, copias de seguridad, enlaces simbólicos, el tema generado en `omarchy/current/theme` ni los fondos de pantalla. Antes de copiar un archivo a tu sistema, revisa rutas y monitores: algunos son específicos de este equipo.

### Cursor e iconos rojos

- **Cursor** `Cyberpunk-Neon-Red`: incluido en `.local/share/icons` (GPL-3.0). Se activa en `.config/hypr/looknfeel.lua`.
- **Iconos** `Colorful-Dark-Red`: no se incluyen porque no se ha encontrado la licencia del original. Descarga [Colorful-Dark-Icons](https://www.gnome-look.org/p/2091068), descomprímelo y ejecuta `python3 scripts/recolorear-iconos.py RUTA/Colorful-Dark-Icons` (requiere `yaru-icon-theme` como respaldo).
- Para GTK:

```bash
gsettings set org.gnome.desktop.interface cursor-theme Cyberpunk-Neon-Red
gsettings set org.gnome.desktop.interface cursor-size 28
gsettings set org.gnome.desktop.interface icon-theme Colorful-Dark-Red
```

## License

[![License: AGPL v3](https://img.shields.io/badge/License-AGPL_v3-blue.svg)](https://www.gnu.org/licenses/agpl-3.0)

This project is licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**.
See the [LICENSE](LICENSE) file for details.
