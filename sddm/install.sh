#!/bin/bash
# Install the SDDM login screen fixes (mouse and keyboard on the main monitor)

SOURCE_DIR=$(dirname "$(readlink -f "$0")")
SCRIPTS_DIR=/usr/share/sddm/scripts
THEME_DIR=/usr/share/sddm/themes/Chocula

# Copy a file, keeping the first original as .old
install_file() {
  local source=$1
  local target=$2

  if cmp -s "$source" "$target"; then
    echo "$target is already up to date."
    return 0
  fi

  if [ -e "$target" ] && [ ! -e "$target.old" ]; then
    sudo cp -p "$target" "$target.old" || return 1
  fi

  sudo install -m 755 "$source" "$target" || return 1
  echo "Installed $target"
}

for dir in "$SCRIPTS_DIR" "$THEME_DIR"; do
  if [ ! -d "$dir" ]; then
    echo "Can't find $dir. Please install SDDM and the Chocula theme first."
    exit 1
  fi
done

# Xsetup uses xdotool to move the mouse
if ! command -v xdotool > /dev/null; then
  sudo pacman -S --needed xdotool || exit 1
fi

install_file "$SOURCE_DIR/Xsetup" "$SCRIPTS_DIR/Xsetup" || exit 1
install_file "$SOURCE_DIR/Main.qml" "$THEME_DIR/Main.qml" || exit 1
