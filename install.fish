#!/usr/bin/env fish

# Fish Configuration Auto-Installer (Essential Features Only)
# Run this script after cloning the fish-config repository

function print_status
    set_color green
    echo "✓ $argv"
    set_color normal
end

function print_info
    set_color blue
    echo "ℹ $argv"
    set_color normal
end

function print_error
    set_color red
    echo "✗ $argv"
    set_color normal
end

function install_package
    set package $argv[1]
    if command -q $package
        print_status "$package is already installed"
    else
        print_info "Installing $package..."
        if command -q yay
            yay -S --noconfirm $package
        else if command -q pacman
            sudo pacman -S --noconfirm $package
        else
            print_error "No package manager found. Please install $package manually"
            return 1
        end
        
        if command -q $package
            print_status "Successfully installed $package"
        else
            print_error "Failed to install $package"
            return 1
        end
    end
end

function setup_fish_config
    print_info "Setting up Fish configuration..."
    
    # Backup existing config if it exists
    if test -f ~/.config/fish/config.fish
        print_info "Backing up existing config.fish to config.fish.backup"
        cp ~/.config/fish/config.fish ~/.config/fish/config.fish.backup
    end
    
    # Copy the new configuration
    if test -f ./config.fish
        cp ./config.fish ~/.config/fish/config.fish
        print_status "Fish configuration installed"
    else
        print_error "config.fish not found in current directory"
        return 1
    end
end

function main
    print_info "🐟 Fish Configuration Auto-Installer Starting..."
    echo
    
    # Check if we're in the right directory
    if not test -f ./config.fish
        print_error "This script must be run from the fish-config directory"
        print_info "Usage: cd path/to/fish-config && fish install.fish"
        exit 1
    end
    
    # Install only essential packages
    print_info "📦 Installing essential packages..."
    
    # Only install fastfetch, zoxide, and eza
    install_package "fastfetch" || exit 1
    install_package "zoxide" || exit 1
    install_package "eza" || exit 1
    install_package "fzf" || exit 1
    
    # Setup Fish configuration
    setup_fish_config || exit 1
    
    print_status "✨ Fish configuration installed successfully!"
    echo
    print_info "🚀 Installed features:"
    print_info "  • fastfetch - System information display on startup"
    print_info "  • zoxide - Smart directory navigation (zi command)"
    print_info "  • eza - Modern ls replacement (ls alias)"
    print_info "  • Custom aliases (pamcan, clear, q)"
    print_info "  • Custom functions"
    echo
    print_info "🔄 Please restart your terminal or run 'source ~/.config/fish/config.fish' to apply changes"
end

# Run the installer
main
