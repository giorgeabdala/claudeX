#!/bin/bash
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Configuration
CLAUDE_DIR="$HOME/.claude"
COMMANDS_FILE="$CLAUDE_DIR/COMMANDS.md"
SETTINGS_FILE="$CLAUDE_DIR/settings.json"
CLAUDE_MD_FILE="$CLAUDE_DIR/CLAUDE.md"
BACKUP_DIR="$CLAUDE_DIR/backup-$(date +%Y%m%d-%H%M%S)"
REPO_URL="https://raw.githubusercontent.com/seu-usuario/claude-prompts-framework/main"

# Utility functions
log() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
    exit 1
}

header() {
    echo -e "\n${PURPLE}=== $1 ===${NC}\n"
}

# Check dependencies
check_dependencies() {
    header "Verificando Dependências"
    
    local deps=("git" "curl" "crontab")
    local missing=()
    
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            missing+=("$dep")
        else
            log "✓ $dep encontrado"
        fi
    done
    
    if [ ${#missing[@]} -ne 0 ]; then
        error "Dependências não encontradas: ${missing[*]}\nInstale as dependências necessárias e tente novamente."
    fi
    
    success "Todas as dependências encontradas"
}

# Create directory structure
create_directories() {
    header "Criando Estrutura de Diretórios"
    
    mkdir -p "$CLAUDE_DIR"
    mkdir -p "$BACKUP_DIR"
    
    log "Diretório Claude: $CLAUDE_DIR"
    log "Diretório backup: $BACKUP_DIR"
    
    success "Estrutura de diretórios criada"
}

# Backup existing configuration
backup_existing() {
    header "Fazendo Backup da Configuração Existente"
    
    local backed_up=false
    
    for file in "$COMMANDS_FILE" "$SETTINGS_FILE" "$CLAUDE_MD_FILE"; do
        if [ -f "$file" ]; then
            cp "$file" "$BACKUP_DIR/"
            log "✓ Backup de $(basename "$file")"
            backed_up=true
        fi
    done
    
    if [ "$backed_up" = true ]; then
        success "Backup criado em: $BACKUP_DIR"
    else
        log "Nenhuma configuração existente encontrada"
    fi
}

# Extract prompt information
extract_prompt_info() {
    local file="$1"
    local command_name=$(basename "$file" .md)
    
    # Extract fields using sed and awk
    local title=$(sed -n 's/^# Comando: \/me:\(.*\)/\1/p' "$file" 2>/dev/null | head -1)
    local name=$(sed -n 's/^\*\*\(.*\)\*\* - .*/\1/p' "$file" 2>/dev/null | head -1)
    local description=$(sed -n 's/^\*\*.*\*\* - \(.*\)/\1/p' "$file" 2>/dev/null | head -1)
    local behavior=$(sed -n '/^## Comportamento/,/^## /p' "$file" 2>/dev/null | sed '1d;$d' | head -10)
    
    # Fallbacks
    [ -z "$title" ] && title="$command_name"
    [ -z "$name" ] && name="Comando $command_name"
    [ -z "$description" ] && description="Comando personalizado $command_name"
    [ -z "$behavior" ] && behavior="Execute operação $command_name conforme especificado."
    
    echo "TITLE:$title"
    echo "NAME:$name" 
    echo "DESC:$description"
    echo "BEHAVIOR:$behavior"
    echo "---"
}

# Generate COMMANDS.md
generate_commands_file() {
    header "Gerando Arquivo de Comandos"
    
    cat > "$COMMANDS_FILE" << 'EOF'
# COMMANDS.md - Claude Prompts Framework

Sistema de comandos personalizados para Claude Code com prefix /me:.

## Comandos Disponíveis

EOF
    
    local count=0
    for prompt_file in prompts/*.md; do
        if [ -f "$prompt_file" ]; then
            log "Processando: $(basename "$prompt_file")"
            
            local info=$(extract_prompt_info "$prompt_file")
            local title=$(echo "$info" | grep "TITLE:" | cut -d: -f2-)
            local name=$(echo "$info" | grep "NAME:" | cut -d: -f2-)
            local desc=$(echo "$info" | grep "DESC:" | cut -d: -f2-)
            local behavior=$(echo "$info" | sed -n '/BEHAVIOR:/,/---/p' | sed '1d;$d')
            
            cat >> "$COMMANDS_FILE" << EOF

### \`/me:$title\`
**$name**

$desc

**Comportamento:**
$behavior

---
EOF
            ((count++))
        fi
    done
    
    success "Arquivo de comandos gerado com $count comandos"
}

# Generate settings.json
generate_settings() {
    header "Criando Configurações"
    
    cat > "$SETTINGS_FILE" << 'EOF'
{
  "framework": "claude-prompts-framework",
  "version": "1.0.0",
  "auto_update": true,
  "update_check": "daily",
  "last_update": null,
  "commands_prefix": "/me:",
  "backup_enabled": true,
  "log_level": "info"
}
EOF
    
    success "Arquivo de configurações criado"
}

# Generate CLAUDE.md
generate_claude_md() {
    header "Gerando Instruções para Claude"
    
    cat > "$CLAUDE_MD_FILE" << 'EOF'
# Claude Prompts Framework

Sistema de comandos personalizados para Claude Code.

## Referência de Comandos

@COMMANDS.md

## Instruções

Você tem acesso aos seguintes comandos personalizados:

- `/me:commit` - Git Commit Inteligente
- `/me:review` - Revisão Completa de Código  
- `/me:doc` - Gerador de Documentação
- `/me:refactor` - Refatoração Inteligente
- `/me:test` - Criador de Testes
- `/me:debug` - Debug Assistido
- `/me:optimize` - Otimização de Performance
- `/me:deploy` - Deploy Inteligente

Cada comando deve ser executado conforme especificado no COMMANDS.md, seguindo as diretrizes e comportamentos definidos.

## Princípios

1. **Qualidade em Primeiro Lugar**: Sempre priorize qualidade e segurança
2. **Automação Inteligente**: Execute tarefas de forma automatizada mas com validações
3. **Documentação Clara**: Documente todas as ações e decisões tomadas
4. **Validação Contínua**: Valide resultados antes de prosseguir
5. **Tratamento de Erros**: Trate erros adequadamente e forneça feedback útil

EOF
    
    success "Instruções para Claude geradas"
}

# Setup bash functions and aliases
setup_bash_integration() {
    header "Configurando Integração com Bash"
    
    # Add function to .bashrc
    local bash_config="$HOME/.bashrc"
    local function_marker="# Claude Prompts Framework Functions"
    
    # Remove existing configuration if present
    if grep -q "$function_marker" "$bash_config" 2>/dev/null; then
        sed -i "/$function_marker/,/# End Claude Prompts Framework/d" "$bash_config"
        warning "Configuração anterior removida"
    fi
    
    # Add new configuration
    cat >> "$bash_config" << 'EOF'

# Claude Prompts Framework Functions
me:update() {
    local script_dir="$(find "$HOME" -name "claude-prompts-framework" -type d 2>/dev/null | head -1)"
    if [ -z "$script_dir" ]; then
        echo "❌ Diretório claude-prompts-framework não encontrado"
        return 1
    fi
    
    if [ -f "$script_dir/update.sh" ]; then
        echo "🔄 Executando update do Claude Prompts Framework..."
        bash "$script_dir/update.sh"
    else
        echo "❌ Script update.sh não encontrado"
        return 1
    fi
}

# Export function for use in subshells
export -f me:update
# End Claude Prompts Framework
EOF
    
    success "Função me:update adicionada ao .bashrc"
    log "Execute 'source ~/.bashrc' ou abra um novo terminal para usar"
}

# Setup auto-update
setup_auto_update() {
    header "Configurando Auto-Update"
    
    # Call the separate auto-update setup script
    if [ -f "./setup-auto-update.sh" ]; then
        bash "./setup-auto-update.sh"
    else
        warning "Script setup-auto-update.sh não encontrado, configurando cron manualmente"
        
        # Fallback: setup cron directly
        local cron_job="0 9 * * * $(pwd)/update.sh >/tmp/claude-prompts-update.log 2>&1"
        local current_cron=$(crontab -l 2>/dev/null | grep -v "claude-prompts-update")
        
        {
            echo "$current_cron"
            echo "# Claude Prompts Framework Auto-Update"
            echo "$cron_job"
        } | crontab -
        
        success "Cron job configurado para update diário às 9h"
    fi
}

# Display installed commands
show_installed_commands() {
    header "Comandos Instalados"
    
    echo -e "${GREEN}Os seguintes comandos estão disponíveis no Claude Code:${NC}\n"
    
    local commands=(
        "commit:Git Commit Inteligente"
        "review:Revisão Completa de Código"
        "doc:Gerador de Documentação"
        "refactor:Refatoração Inteligente"
        "test:Criador de Testes"
        "debug:Debug Assistido"
        "optimize:Otimização de Performance"
        "deploy:Deploy Inteligente"
    )
    
    for cmd in "${commands[@]}"; do
        IFS=':' read -r name desc <<< "$cmd"
        echo -e "  ${BLUE}/me:$name${NC} - $desc"
    done
    
    echo -e "\n${YELLOW}Para usar, digite o comando no Claude Code. Exemplo:${NC}"
    echo -e "  ${PURPLE}/me:commit${NC}"
    
    echo -e "\n${YELLOW}Para atualizar manualmente:${NC}"
    echo -e "  ${PURPLE}me:update${NC}"
}

# Main installation process
main() {
    echo -e "${PURPLE}"
    echo "███████╗██████╗  █████╗ ███╗   ███╗███████╗██╗    ██╗ ██████╗ ██████╗ ██╗  ██╗"
    echo "██╔════╝██╔══██╗██╔══██╗████╗ ████║██╔════╝██║    ██║██╔═══██╗██╔══██╗██║ ██╔╝"
    echo "█████╗  ██████╔╝███████║██╔████╔██║█████╗  ██║ █╗ ██║██║   ██║██████╔╝█████╔╝ "
    echo "██╔══╝  ██╔══██╗██╔══██║██║╚██╔╝██║██╔══╝  ██║███╗██║██║   ██║██╔══██╗██╔═██╗ "
    echo "██║     ██║  ██║██║  ██║██║ ╚═╝ ██║███████╗╚███╔███╔╝╚██████╔╝██║  ██║██║  ██╗"
    echo "╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝ ╚══╝╚══╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝"
    echo -e "${NC}\n"
    echo -e "${GREEN}Claude Prompts Framework - Instalador v1.0${NC}\n"
    
    check_dependencies
    create_directories
    backup_existing
    generate_commands_file
    generate_settings
    generate_claude_md
    setup_bash_integration
    setup_auto_update
    
    header "Instalação Concluída"
    success "Claude Prompts Framework instalado com sucesso!"
    
    show_installed_commands
    
    echo -e "\n${GREEN}🎉 Pronto para usar! Abra o Claude Code e comece a usar os comandos /me:${NC}"
}

# Run main function
main "$@"