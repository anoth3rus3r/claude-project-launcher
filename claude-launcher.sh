#!/bin/zsh
# Claude Projects Launcher
# Select a project and launch Claude Code

PROJECTS_DIR="$HOME/claude-projects"
cd "$PROJECTS_DIR" || exit 1

# Kolory
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╭─────────────────────────────────────╮${NC}"
echo -e "${BLUE}│      🤖 Claude Projects Launcher    │${NC}"
echo -e "${BLUE}╰─────────────────────────────────────╯${NC}"
echo ""

# Get list of projects (folders, excluding hidden and _temp)
projects=()
for dir in */; do
    dirname="${dir%/}"
    # Skip folders starting with _ (e.g. _temp)
    [[ -d "$dir" && ! "$dirname" == _* ]] && projects+=("$dirname")
done

# Display menu
echo -e "${GREEN}Available projects:${NC}"
echo ""

i=1
for proj in "${projects[@]}"; do
    if [[ -f "$proj/.context.md" ]]; then
        echo -e "  ${YELLOW}${i}${NC}) ${proj} ${CYAN}📋${NC}"
    else
        echo -e "  ${YELLOW}${i}${NC}) ${proj}"
    fi
    ((i++))
done

echo ""
echo -e "  ${YELLOW}h${NC}) 🏠 Main folder (claude-projects)"
echo -e "  ${YELLOW}t${NC}) ⚡ Temp (quick session)"
echo -e "  ${YELLOW}n${NC}) ➕ New project"
echo -e "  ${YELLOW}q${NC}) ❌ Quit"
echo ""

# Get user choice
read "choice?Select option: "

case $choice in
    [1-9]|[1-9][0-9])
        idx=$((choice))
        if [[ $idx -le ${#projects[@]} ]]; then
            selected="${projects[$idx]}"
            echo ""
            echo -e "${GREEN}→ Entering: ${selected}${NC}"
            cd "$selected" || exit 1

            # Show context if exists
            if [[ -f ".context.md" ]]; then
                echo ""
                echo -e "${BLUE}── Last context ──${NC}"
                head -20 .context.md
                echo -e "${BLUE}───────────────────${NC}"
                echo ""
            fi

            exec /opt/homebrew/bin/claude
        else
            echo "Invalid selection"
            exit 1
        fi
        ;;
    n|N)
        echo ""
        read "project_name?New project name: "
        if [[ -z "$project_name" ]]; then
            echo "Name cannot be empty"
            exit 1
        fi

        # Create project folder
        mkdir -p "$project_name"
        cd "$project_name" || exit 1

        # Create basic files
        echo "# $project_name" > README.md
        echo "" >> README.md
        echo "Project description..." >> README.md

        cat > .context.md << EOF
# Project context: $project_name
Last session: $(date +%Y-%m-%d)

## Last session
- Project created

## Next steps
- [ ] ...

## Notes
- ...
EOF

        echo ""
        echo -e "${GREEN}✓ Created project: ${project_name}${NC}"
        echo ""
        exec /opt/homebrew/bin/claude
        ;;
    h|H)
        echo ""
        echo -e "${GREEN}→ Main folder claude-projects${NC}"
        # Stay in PROJECTS_DIR
        exec /opt/homebrew/bin/claude
        ;;
    t|T)
        echo ""
        TEMP_DIR="$PROJECTS_DIR/_temp"

        # Create if doesn't exist
        if [[ ! -d "$TEMP_DIR" ]]; then
            mkdir -p "$TEMP_DIR"
            echo "# Temp Workspace" > "$TEMP_DIR/README.md"
        fi

        # Clean old files (older than 7 days)
        find "$TEMP_DIR" -type f -mtime +7 -delete 2>/dev/null

        cd "$TEMP_DIR" || exit 1
        echo -e "${CYAN}⚡ Temp session - files older than 7 days are automatically deleted${NC}"
        echo ""
        exec /opt/homebrew/bin/claude
        ;;
    q|Q)
        echo "Goodbye!"
        exit 0
        ;;
    *)
        echo "Nieprawidłowy wybór"
        exit 1
        ;;
esac
