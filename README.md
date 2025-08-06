# workspace-names

This repository contains a simple `command.sh` script that I use to name/label my GNOME workspaces. The idea is to organize my workspaces by project, making it easy to keep track of what I'm working on and pick up where I left off, even after months.

## How it Works

I use a few GNOME extensions, specifically "Vertical Workspaces" and "Workspace Indicator". With these, I can see a number at the top of my screen. When I click on it, it expands to show a list of my workspace names. Each workspace represents a project.

The `command.sh` script helps me manage these labels:

1.  **Initial Setup**: It ensures that `xdotool` and `zenity` are installed, which are necessary for its operation.
2.  **Workspace Names File**: It uses a local file (`$HOME/.local/share/.workspacenames`) to store the custom names for each workspace.
3.  **Labeling Workspaces**:
    *   The first two workspaces are consistent across all my computers:
        *   **"koad was here"**: My scratchpad workspace.
        *   **"pit of dispair"**: Where I put random stuff I decide not to look at, yet.
    *   Starting from workspace 3, I create new workspaces and label them for the specific project I'm working on.
    *   My windows and services for a particular project go into its dedicated workspace.

This setup means my workspace names effectively become a "top-6 project list" (or however many workspaces I have). I never have to wonder what I'm working on, and I can easily return to a project exactly where I left it.

## Usage

To use this script, simply run `change-workspace-name.sh`. It will prompt you to set the label for your current workspace.

## Installation

Here's how I install and set up this script:

1.  **Download the script**:
    ```bash
    mkdir -p ~/.local/bin
    wget -O ~/.local/bin/change-workspace-name.sh https://raw.githubusercontent.com/koad/workspace-names/main/command.sh
    ```

2.  **Make it executable**:
    ```bash
    chmod +x ~/.local/bin/change-workspace-name.sh
    ```

3.  **Set up a keyboard shortcut (Ctrl+Alt+Space)**:
    ```bash
    gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybindings change-workspace-name "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/change-workspace-name/"
    gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybindings "['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/change-workspace-name/']"
    gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybindings.change-workspace-name name 'Change Workspace Name'
    gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybindings.change-workspace-name command '~/.local/bin/change-workspace-name.sh'
    gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybindings.change-workspace-name binding '<Control><Alt>space'
    ```

## Repository

This script is part of my personal setup, available at [github.com/koad/workspace-names](https://github.com/koad/workspace-names).