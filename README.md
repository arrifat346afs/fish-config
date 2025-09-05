# Fish Configuration

My personal Fish shell configuration with essential tools and aliases.

## 🚀 Quick Installation

Clone this repository and run the auto-installer:

```bash
git clone git@github.com:arrifat346afs/fish-config.git
cd fish-config
fish install.fish
```

## 📦 What Gets Installed

The installer will automatically install and configure:

- **fastfetch** - System information display on startup
- **zoxide** - Smart directory navigation with `zi` command
- **eza** - Modern `ls` replacement
- **fzf** - Fuzzy finder for zoxide integration

## 🛠️ Features

### Aliases
- `pamcan` → `pacman` (typo helper)
- `ls` → `eza --icons` (modern ls with icons)
- `clear` → Custom clear that fully clears terminal
- `q` → `qs -c ii` (quickshell command)

### Functions
- **Smart directory navigation**: Use `zi` to interactively select from previously visited directories
- **Fastfetch on startup**: Shows system info when opening new terminals

### Startup Behavior
- Runs fastfetch automatically when starting interactive sessions
- Initializes zoxide for smart directory navigation
- Preserves your existing starship prompt (if installed)

## 🔧 Manual Installation

If you prefer to install manually:

1. Install required packages:
   ```bash
   yay -S fastfetch zoxide eza fzf
   ```

2. Copy the configuration:
   ```bash
   cp config.fish ~/.config/fish/config.fish
   ```

3. Restart your terminal or run:
   ```bash
   source ~/.config/fish/config.fish
   ```

## 📝 Usage

- **`zi`** - Interactive directory picker (use arrow keys to navigate)
- **`z <partial_name>`** - Jump to directory by partial name
- **`ls`** - List files with icons
- **`pamcan`** - Use instead of `pacman` if you often mistype it

## 🔄 Updates

To update your configuration:

```bash
cd fish-config
git pull
fish install.fish
```

## 📋 Requirements

- Fish shell 3.0+
- Arch Linux or Arch-based distribution (for `yay`/`pacman`)
- Git (for cloning)

---

*Enjoy your enhanced Fish shell experience! 🐟*
