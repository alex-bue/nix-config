set shell := ["bash", "-eu", "-o", "pipefail", "-c"]

default:
    @just --list

# Build a macOS or NixOS host without activating it
build target="":
    @just _nh build {{ quote(target) }}

# Build and activate a macOS or NixOS host
switch target="":
    @just _nh switch {{ quote(target) }}

# Evaluate every flake check
check:
    nix flake check

# Update all flake inputs
update:
    nix flake update

# Update one flake input, e.g. `just update-one nixpkgs`
update-one input:
    nix flake update {{ quote(input) }}

# Update inputs, run checks, and activate the current configuration
upgrade:
    just update
    just check
    just switch

# Remove old generations and store paths
gc:
    nh clean all --keep-since 7d --keep 5

# Format Nix and just files
fmt:
    rg --files -0 -g '*.nix' | xargs -0 nix fmt
    just --unstable --fmt

[private]
_nh action target:
    #!/usr/bin/env bash
    action={{ quote(action) }}
    target={{ quote(target) }}

    case "$(uname -s)" in
        Darwin) platform=darwin ;;
        Linux)
            if [[ ! -e /etc/NIXOS ]]; then
                echo "This recipe requires NixOS or macOS." >&2
                exit 1
            fi
            platform=os
            ;;
        *)
            echo "Unsupported operating system: $(uname -s)" >&2
            exit 1
            ;;
    esac

    if [[ -n "$target" ]]; then
        nh "$platform" "$action" . -H "$target"
    else
        nh "$platform" "$action" .
    fi

alias b := build
alias s := switch
alias c := check
alias u := update
alias up := upgrade
