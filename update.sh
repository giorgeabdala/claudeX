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
BACKUP_DIR="$CLAUDE_DIR/backup-$(date +%Y%m%d-%H%M%S)"
LOG_FILE="/tmp/claude-prompts-update.log"
REPO_URL="https://raw.githubusercontent.com/seu-usuario/claude-prompts-framework/main"
LOCAL_PROMPTS_DIR="./prompts"
TEMP_DIR="/tmp/claude-prompts-temp-$(date +%s)"

# Utility functions
log() {
    local message="[$(date '+%Y-%m-%d %H:%M:%S')] [INFO] $1"
    echo -e "${BLUE}$message${NC}"
    echo "$message" >> "$LOG_FILE"
}

success() {
    local message="[$(date '+%Y-%m-%d %H:%M:%S')] [SUCCESS] $1"
    echo -e "${GREEN}$message${NC}"
    echo "$message" >> "$LOG_FILE"
}

warning() {
    local message="[$(date '+%Y-%m-%d %H:%M:%S')] [WARNING] $1"
    echo -e "${YELLOW}$message${NC}"
    echo "$message" >> "$LOG_FILE"
}

error() {
    local message="[$(date '+%Y-%m-%d %H:%M:%S')] [ERROR] $1"
    echo -e "${RED}$message${NC}"
    echo "$message" >> "$LOG_FILE"
    cleanup
    exit 1
}

header() {
    local message="=== $1 ==="
    echo -e "\n${PURPLE}$message${NC}\n"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "$LOG_FILE"
}

# Cleanup function
cleanup() {
    if [ -d "$TEMP_DIR" ]; then
        rm -rf "$TEMP_DIR"
        log "Arquivos temporários removidos"
    fi
}

# Trap cleanup on exit
trap cleanup EXIT

# Check if running from cron or manually
is_cron_run() {
    [ -z "$TERM" ] && [ -z "$SSH_TTY" ]
}

# Initialize log file
init_log() {
    if is_cron_run; then
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] [CRON] Claude Prompts Framework Update Started" >> "$LOG_FILE"
    else
        # Interactive mode - show header
        echo -e "${PURPLE}"
        echo "██╗   ██╗██████╗ ██████╗  █████╗ ████████╗███████╗"
        echo "██║   ██║██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██╔════╝"
        echo "██║   ██║██████╔╝██║  ██║███████║   ██║   █████╗  "
        echo "██║   ██║██╔═══╝ ██║  ██║██╔══██║   ██║   ██╔══╝  "
        echo "╚██████╔╝██║     ██████╔╝██║  ██║   ██║   ███████╗"
        echo " ╚═════╝ ╚═╝     ╚═════╝ ╚═╝  ╚═╝   ╚═╝   ╚══════╝"
        echo -e "${NC}\n"
        echo -e "${GREEN}Claude Prompts Framework - Update v1.0${NC}\n"
    fi
    
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [START] Update process started" >> "$LOG_FILE"
}

# Check if updates are enabled
check_update_enabled() {
    if [ ! -f "$SETTINGS_FILE" ]; then
        warning "Arquivo de configurações não encontrado, assumindo updates habilitados"
        return 0
    fi
    
    local auto_update=$(grep -o '"auto_update"[[:space:]]*:[[:space:]]*[^,}]*' "$SETTINGS_FILE" 2>/dev/null | grep -o '[^:]*$' | tr -d ' "')
    
    if [ "$auto_update" = "false" ]; then
        log "Auto-update desabilitado nas configurações"
        return 1
    fi
    
    return 0
}

# Get current version hash
get_local_hash() {
    local hash=""
    if [ -d "$LOCAL_PROMPTS_DIR" ]; then
        # Generate hash from all prompt files
        hash=$(find "$LOCAL_PROMPTS_DIR" -name "*.md" -exec sha256sum {} \; 2>/dev/null | sort | sha256sum | cut -d' ' -f1)
    fi
    echo "$hash"
}

# Download and check remote files
check_remote_changes() {
    header "Verificando Atualizações Remotas"
    
    mkdir -p "$TEMP_DIR"
    
    local prompts=(
        "commit.md"
        "review.md"
        "doc.md"
        "refactor.md"
        "test.md"
        "debug.md"
        "optimize.md"
        "deploy.md"
    )
    
    local download_success=0
    local downloaded_files=()
    
    for prompt in "${prompts[@]}"; do
        local url="$REPO_URL/prompts/$prompt"
        local temp_file="$TEMP_DIR/$prompt"
        
        if curl -s -f "$url" -o "$temp_file"; then
            log "✓ Downloaded $prompt"
            downloaded_files+=("$prompt")
            ((download_success++))
        else
            warning "✗ Failed to download $prompt"
        fi
    done
    
    if [ $download_success -eq 0 ]; then
        error "Não foi possível baixar nenhum arquivo. Verifique conexão de internet."
    fi
    
    # Generate hash from downloaded files
    local remote_hash=""
    if [ ${#downloaded_files[@]} -gt 0 ]; then
        remote_hash=$(find "$TEMP_DIR" -name "*.md" -exec sha256sum {} \; 2>/dev/null | sort | sha256sum | cut -d' ' -f1)
    fi
    
    success "$download_success arquivos baixados com sucesso"
    echo "$remote_hash"
}

# Compare versions
compare_versions() {
    local local_hash="$1"
    local remote_hash="$2"
    
    header "Comparando Versões"
    
    log "Hash local:  $local_hash"
    log "Hash remoto: $remote_hash"
    
    if [ "$local_hash" = "$remote_hash" ]; then
        return 1 # No changes
    else
        return 0 # Changes detected
    fi
}

# Create backup
create_backup() {
    header "Criando Backup"
    
    mkdir -p "$BACKUP_DIR"
    
    local backed_up=0
    
    # Backup prompt files
    if [ -d "$LOCAL_PROMPTS_DIR" ]; then
        cp -r "$LOCAL_PROMPTS_DIR" "$BACKUP_DIR/"
        log "✓ Backup dos prompts criado"
        ((backed_up++))
    fi
    
    # Backup configuration files
    for file in "$COMMANDS_FILE" "$SETTINGS_FILE" "$CLAUDE_DIR/CLAUDE.md"; do
        if [ -f "$file" ]; then
            cp "$file" "$BACKUP_DIR/"
            log "✓ Backup de $(basename "$file") criado"
            ((backed_up++))
        fi
    done
    
    if [ $backed_up -gt 0 ]; then
        success "Backup criado em: $BACKUP_DIR"
    else
        warning "Nenhum arquivo para backup encontrado"
    fi
}

# Install updates
install_updates() {
    header "Instalando Atualizações"
    
    local updated_files=()
    local new_files=()
    
    # Create prompts directory if it doesn't exist
    mkdir -p "$LOCAL_PROMPTS_DIR"
    
    # Copy downloaded files
    for temp_file in "$TEMP_DIR"/*.md; do
        if [ -f "$temp_file" ]; then
            local filename=$(basename "$temp_file")
            local target_file="$LOCAL_PROMPTS_DIR/$filename"
            
            if [ -f "$target_file" ]; then
                updated_files+=("$filename")
                log "↻ Atualizando $filename"
            else
                new_files+=("$filename")
                log "+ Adicionando $filename"
            fi
            
            cp "$temp_file" "$target_file"
        fi
    done
    
    # Regenerate COMMANDS.md using the same logic as install.sh
    log "Regenerando arquivo de comandos..."
    regenerate_commands_file
    
    # Update settings with new timestamp
    update_settings
    
    success "Atualização instalada com sucesso"
    
    # Show summary
    if [ ${#new_files[@]} -gt 0 ]; then
        echo -e "\n${GREEN}Novos comandos:${NC}"
        printf '  • %s\n' "${new_files[@]}"
    fi
    
    if [ ${#updated_files[@]} -gt 0 ]; then
        echo -e "\n${BLUE}Comandos atualizados:${NC}"
        printf '  • %s\n' "${updated_files[@]}"
    fi
}

# Regenerate COMMANDS.md (simplified version from install.sh)
regenerate_commands_file() {
    cat > "$COMMANDS_FILE" << 'EOF'
# COMMANDS.md - Claude Prompts Framework

Sistema de comandos personalizados para Claude Code com prefix /me:.

## Comandos Disponíveis

EOF
    
    for prompt_file in "$LOCAL_PROMPTS_DIR"/*.md; do
        if [ -f "$prompt_file" ]; then
            local command_name=$(basename "$prompt_file" .md)
            local title=$(sed -n 's/^# Comando: \/me:\(.*\)/\1/p' "$prompt_file" 2>/dev/null | head -1)
            local name=$(sed -n 's/^\*\*\(.*\)\*\* - .*/\1/p' "$prompt_file" 2>/dev/null | head -1)
            local description=$(sed -n 's/^\*\*.*\*\* - \(.*\)/\1/p' "$prompt_file" 2>/dev/null | head -1)
            local behavior=$(sed -n '/^## Comportamento/,/^## /p' "$prompt_file" 2>/dev/null | sed '1d;$d' | head -5)
            
            # Fallbacks
            [ -z "$title" ] && title="$command_name"
            [ -z "$name" ] && name="Comando $command_name"
            [ -z "$description" ] && description="Comando personalizado $command_name"
            [ -z "$behavior" ] && behavior="Execute operação $command_name conforme especificado."
            
            cat >> "$COMMANDS_FILE" << EOF

### \`/me:$title\`
**$name**

$description

**Comportamento:**
$behavior

---
EOF
        fi
    done
}

# Update settings file
update_settings() {
    local current_time=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
    
    if [ -f "$SETTINGS_FILE" ]; then
        # Update existing settings file
        local temp_settings="/tmp/settings_temp.json"
        sed "s/\"last_update\"[[:space:]]*:[[:space:]]*[^,}]*/\"last_update\": \"$current_time\"/" "$SETTINGS_FILE" > "$temp_settings"
        mv "$temp_settings" "$SETTINGS_FILE"
    else
        # Create new settings file
        cat > "$SETTINGS_FILE" << EOF
{
  "framework": "claude-prompts-framework",
  "version": "1.0.0",
  "auto_update": true,
  "update_check": "daily",
  "last_update": "$current_time",
  "commands_prefix": "/me:",
  "backup_enabled": true,
  "log_level": "info"
}
EOF
    fi
    
    log "Configurações atualizadas com timestamp: $current_time"
}

# Show update summary
show_summary() {
    header "Resumo da Atualização"
    
    local total_commands=$(find "$LOCAL_PROMPTS_DIR" -name "*.md" 2>/dev/null | wc -l)
    
    success "Framework atualizado com sucesso!"
    log "Total de comandos disponíveis: $total_commands"
    log "Último update: $(date)"
    
    if ! is_cron_run; then
        echo -e "\n${YELLOW}Comandos disponíveis no Claude Code:${NC}"
        echo -e "  ${BLUE}/me:commit${NC}   - Git Commit Inteligente"
        echo -e "  ${BLUE}/me:review${NC}   - Revisão Completa de Código"
        echo -e "  ${BLUE}/me:doc${NC}      - Gerador de Documentação"
        echo -e "  ${BLUE}/me:refactor${NC} - Refatoração Inteligente"
        echo -e "  ${BLUE}/me:test${NC}     - Criador de Testes"
        echo -e "  ${BLUE}/me:debug${NC}    - Debug Assistido"
        echo -e "  ${BLUE}/me:optimize${NC} - Otimização de Performance"
        echo -e "  ${BLUE}/me:deploy${NC}   - Deploy Inteligente"
    fi
}

# Main update process
main() {
    init_log
    
    # Check if updates are enabled (only for cron runs)
    if is_cron_run && ! check_update_enabled; then
        log "Auto-update desabilitado, saindo..."
        return 0
    fi
    
    # Get current state
    local local_hash=$(get_local_hash)
    log "Hash local atual: $local_hash"
    
    # Check for remote changes
    local remote_hash=$(check_remote_changes)
    
    # Compare versions
    if compare_versions "$local_hash" "$remote_hash"; then
        log "Mudanças detectadas, procedendo com atualização..."
        
        # Create backup
        create_backup
        
        # Install updates
        install_updates
        
        # Show summary
        show_summary
        
        success "✅ Atualização concluída com sucesso!"
        
    else
        log "Nenhuma atualização disponível"
        
        if ! is_cron_run; then
            success "✅ Você já tem a versão mais recente!"
        fi
    fi
    
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [END] Update process completed" >> "$LOG_FILE"
}

# Handle script arguments
case "${1:-}" in
    --force)
        log "Modo forçado ativado - ignorando verificação de mudanças"
        # Override compare_versions to always return 0 (changes detected)
        compare_versions() { return 0; }
        ;;
    --check-only)
        log "Modo verificação apenas - não instalará atualizações"
        install_updates() { 
            log "Modo check-only: atualizações disponíveis mas não instaladas"
        }
        ;;
    --help|-h)
        echo "Claude Prompts Framework - Update Script"
        echo "Uso: $0 [opções]"
        echo ""
        echo "Opções:"
        echo "  --force        Força atualização mesmo sem mudanças"
        echo "  --check-only   Apenas verifica atualizações, não instala"
        echo "  --help, -h     Mostra esta ajuda"
        echo ""
        exit 0
        ;;
esac

# Run main function
main "$@"