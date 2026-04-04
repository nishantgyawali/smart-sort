#!/bin/bash

#--------config------
DOWNLOADS="/home/node/Downloads" #use your own path
LOGFILE="/home/node/smartsort.log" #use your own path

#--------flags-----
for arg in "$@"; do
    case $arg in
        --dry-run)
            DRY_RUN=true
            ;;
        --help)
            echo "Usage: smartsort [--dry-run]"
            echo "Automatically organizes your Downloads folder."
            exit 0
            ;;
    esac
done

#--------log function-----
log(){
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOGFILE"
}

#--------move function-----
move_file(){
    src="$1"
    dest="$2"
    if [ "$DRY_RUN" = true ]; then
        echo "[DRY RUN] Would move: $src ---> $dest"
    else
        mv "$src" "$dest"
        log "Moved: $src ---> $dest"
    fi
}

#--------create directories-----
mkdir -p "$DOWNLOADS/Documents"
mkdir -p "$DOWNLOADS/Images"
mkdir -p "$DOWNLOADS/Videos"
mkdir -p "$DOWNLOADS/Archives"
mkdir -p "$DOWNLOADS/Others"

for file in "$DOWNLOADS"/*; do
    [ -f "$file" ] || continue

    filename=$(basename "$file")
    lower=$(echo "$filename" | tr '[:upper:]' '[:lower:]')

    case "$lower" in
        *.pdf|*.doc|*.docx|*.txt|*.ppt|*.pptx|*.xls|*.xlsx)
            move_file "$file" "$DOWNLOADS/Documents/"
            ;;
        *.jpg|*.jpeg|*.png|*.gif|*.webp)
            move_file "$file" "$DOWNLOADS/Images/"
            ;;
        *.mp4|*.mkv|*.avi|*.mov)
            move_file "$file" "$DOWNLOADS/Videos/"
            ;;
        *.zip|*.tar|*.gz|*.rar|*.7z)
            move_file "$file" "$DOWNLOADS/Archives/"
            ;;
        *)
            move_file "$file" "$DOWNLOADS/Others/"
            ;;
    esac
done

echo "smartsort completed."
