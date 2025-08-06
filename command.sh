#!/bin/bash

WORKSPACE_NAMES_FILE="$HOME/.local/share/.workspacenames"

# Ensure xdotool is installed
if ! command -v xdotool &> /dev/null
then
    echo "xdotool is not installed. Please install it using: sudo apt-get install xdotool"
    exit 1
fi

# Ensure zenity is installed
if ! command -v zenity &> /dev/null
then
    echo "zenity is not installed. Please install it using: sudo apt-get install zenity"
    exit 1
fi

# Create the workspace names file if it doesn't exist
if [ ! -f "$WORKSPACE_NAMES_FILE" ]; then
    mkdir -p "$(dirname "$WORKSPACE_NAMES_FILE")"
    echo "koad was here" > "$WORKSPACE_NAMES_FILE"
    echo "pit of dispair" >> "$WORKSPACE_NAMES_FILE"
fi

#get desktop number
current_desktop_number=$(xdotool get_desktop)
current_desktop_number=$[current_desktop_number+1]
# echo "Current workspace: "$n

#get current workspace name
# Ensure the file has enough lines for the current workspace
current_lines=$(wc -l < "$WORKSPACE_NAMES_FILE")
if [ "$current_lines" -lt "$current_desktop_number" ]; then
    for (( i=current_lines; i<current_desktop_number; i++ )); do
        echo "" >> "$WORKSPACE_NAMES_FILE"
    done
fi
current_workspace_name=$(cat "$WORKSPACE_NAMES_FILE" | sed -n "$current_desktop_number p")

#prompt user for new workspace name
new_workspace_name=$(zenity --entry --entry-text="$current_workspace_name" --title="Set workspace name" --text="New workspace name")

#replace the workspace name in our local file
sed "$current_desktop_number s/.*/$new_workspace_name/" -i "$WORKSPACE_NAMES_FILE"

#convert lines of the local file to an array gsettings can understand
workspace_names_array=$(cat "$WORKSPACE_NAMES_FILE" | tr '\r\n' '|' | sed "s/.$/\"/;s/^/\"/;s/|/\",\"/g"|sed 's/\(.*\)/\[\1\]/')

#update settings
gsettings set org.gnome.desktop.wm.preferences workspace-names "$workspace_names_array"
