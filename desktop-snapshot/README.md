# Desktop-Sicherung vor Minflair

Der Tag `vor-minflair` erfasst die aktuelle GNOME-Sitzung und das vorhandene
Hyprland-Setup. Chezmoi verwaltet die Benutzerdateien im Hauptverzeichnis des
Repositorys. Dieses Verzeichnis enthält die zusätzlichen Inventare und wird
beim Anwenden von chezmoi übersprungen.

## Wiederherstellung

1. Den Stand des Tags `vor-minflair` in einem separaten Git-Worktree
   auschecken. Mit `chezmoi --source PFAD diff` die Änderungen ansehen und
   mit `chezmoi --source PFAD apply` die Benutzerdateien wiederherstellen.
2. In einer Benutzersitzung `dconf load / < desktop.dconf` aus diesem
   Verzeichnis ausführen. Die Datei enthält die Desktop-Zweige für GNOME und
   SwayNC. Die Systemeinstellungen für GDM, PAM, die Umgebung und Pacman
   liegen unter `system/etc/`. `system/display-manager.txt` hält fest, welchen
   Display-Manager der Rechner vor der Umstellung verwendete.
3. Unter `packages/` stehen installierte Pacman-Versionen und explizit
   installierte Pakete, einschließlich Fremdpaketen, sowie Flatpak-Refs und
   Remotes. Die lokal installierten AppImages und Binärprogramme sind mit
   Dateiname, Größe in Bytes und SHA-256 inventarisiert. Ihre Installationsdateien
   bleiben lokal.
4. Die Rclone-Unit setzt eine separat eingerichtete Remote-Verbindung voraus.
   Zugangsdaten und Schlüsselbunde, Browser- und Anwendungsprofile, Cache-Dateien
   und Paketarchive sind von dieser Sicherung ausgenommen.
