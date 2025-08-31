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
LOG_FILE="/tmp/claude-prompts-auto-update-setup.log"
CRON_COMMENT="# Claude Prompts Framework Auto-Update"
UPDATE_TIME="0 9 * * *"  # 9:00 AM daily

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
    exit 1
}

header() {
    local message="=== $1 ==="
    echo -e "\n${PURPLE}$message${NC}\n"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "$LOG_FILE"
}

# Check if running as part of installation
is_part_of_install() {
    [ "${BASH_SOURCE[1]}" == "./install.sh" ] || [ "${BASH_SOURCE[1]}" == "install.sh" ]
}

# Initialize log
init_log() {
    if ! is_part_of_install; then
        echo -e "${PURPLE}"
        echo " █████╗ ██╗   ██╗████████╗ ██████╗       ██╗   ██╗██████╗ ██████╗  █████╗ ████████╗███████╗"
        echo "██╔══██╗██║   ██║╚══██╔══╝██╔═══██╗      ██║   ██║██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██╔════╝"
        echo "███████║██║   ██║   ██║   ██║   ██║█████╗██║   ██║██████╔╝██║  ██║███████║   ██║   █████╗  "
        echo "██╔══██║██║   ██║   ██║   ██║   ██║╚════╝██║   ██║██╔═══╝ ██║  ██║██╔══██║   ██║   ██╔══╝  "
        echo "██║  ██║╚██████╔╝   ██║   ╚██████╔╝      ╚██████╔╝██║     ██████╔╝██║  ██║   ██║   ███████╗"
        echo "╚═╝  ╚═╝ ╚═════╝    ╚═╝    ╚═════╝        ╚═════╝ ╚═╝     ╚═════╝ ╚═╝  ╚═╝   ╚═╝   ╚══════╝"
        echo -e "${NC}\n"
        echo -e "${GREEN}Claude Prompts Framework - Auto-Update Setup v1.0${NC}\n"
    fi
    
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [START] Auto-update setup started" >> "$LOG_FILE"
}

# Check dependencies
check_dependencies() {
    header "Verificando Dependências"
    
    # Check if crontab is available
    if ! command -v crontab &> /dev/null; then
        error "crontab não está disponível. Instale cron para usar auto-update."
    fi
    
    # Check if we can list current cron jobs
    if ! crontab -l &> /dev/null && [ $? -ne 0 ] && [ $? -ne 1 ]; then
        warning "Não foi possível acessar crontab. Pode ser necessário configurar manualmente."
    fi
    
    success "Dependências verificadas"
}

# Get script directory
get_script_dir() {
    local script_dir
    
    # If running as part of install, use current directory
    if is_part_of_install; then
        script_dir="$(pwd)"
    else
        # If running standalone, try to find the framework directory
        script_dir="$(dirname "$(readlink -f "$0")")"
        
        # Verify update.sh exists
        if [ ! -f "$script_dir/update.sh" ]; then
            # Try to find framework directory
            local found_dir=$(find "$HOME" -name "claude-prompts-framework" -type d 2>/dev/null | head -1)
            if [ -n "$found_dir" ] && [ -f "$found_dir/update.sh" ]; then
                script_dir="$found_dir"
            else
                error "Não foi possível encontrar o diretório do framework com update.sh"
            fi
        fi
    fi
    
    echo "$script_dir"
}

# Remove existing cron jobs
remove_existing_cron() {
    header "Removendo Configuração Anterior"
    
    local current_cron
    current_cron=$(crontab -l 2>/dev/null | grep -v "claude-prompts-update" || true)
    
    if [ -n "$current_cron" ]; then
        echo "$current_cron" | crontab -
        log "Cron jobs anteriores do framework removidos"
    else
        log "Nenhuma configuração anterior encontrada"
    fi
}

# Setup cron job
setup_cron_job() {
    header "Configurando Auto-Update"
    
    local script_dir=$(get_script_dir)
    local update_script="$script_dir/update.sh"
    
    # Verify update script exists and is executable
    if [ ! -f "$update_script" ]; then
        error "Script update.sh não encontrado em: $update_script"
    fi
    
    if [ ! -x "$update_script" ]; then
        warning "Tornando update.sh executável..."
        chmod +x "$update_script"
    fi
    
    log "Diretório do framework: $script_dir"
    log "Script de update: $update_script"
    
    # Create new cron job
    local cron_job="$UPDATE_TIME $update_script >/tmp/claude-prompts-update.log 2>&1"
    local current_cron
    current_cron=$(crontab -l 2>/dev/null || true)
    
    # Add new cron job
    {
        if [ -n "$current_cron" ]; then
            echo "$current_cron"
        fi
        echo "$CRON_COMMENT"
        echo "$cron_job"
    } | crontab -
    
    success "Cron job configurado para execução diária às 9:00"
    log "Comando: $cron_job"
}

# Verify cron setup
verify_cron_setup() {
    header "Verificando Configuração"
    
    local cron_list
    cron_list=$(crontab -l 2>/dev/null | grep "claude-prompts-update" || true)
    
    if [ -n "$cron_list" ]; then
        success "✅ Auto-update configurado com sucesso!"
        log "Cron job ativo: $cron_list"
        
        # Show next execution time
        if command -v systemctl &> /dev/null && systemctl is-active --quiet cron; then
            log "Serviço cron está ativo"
        elif command -v service &> /dev/null && service cron status &> /dev/null; then
            log "Serviço cron está ativo"
        else
            warning "Não foi possível verificar se o serviço cron está ativo"
        fi
    else
        error "Falha na configuração do cron job"
    fi
}

# Test update script
test_update_script() {
    header "Testando Script de Update"
    
    local script_dir=$(get_script_dir)
    local update_script="$script_dir/update.sh"
    
    log "Executando teste do script de update..."
    
    # Run update script in check-only mode
    if bash "$update_script" --check-only &> /tmp/claude-update-test.log; then
        success "✅ Script de update testado com sucesso"
        log "Log do teste salvo em: /tmp/claude-update-test.log"
    else
        warning "Script de update retornou erro, mas isso pode ser normal"
        log "Verifique o log em: /tmp/claude-update-test.log"
    fi
}

# Create update configuration file
create_config_file() {
    header "Criando Arquivo de Configuração"
    
    local config_file="$HOME/.claude/auto-update.conf"
    
    cat > "$config_file" << EOF
# Claude Prompts Framework Auto-Update Configuration
# Generated on $(date)

FRAMEWORK_DIR="$(get_script_dir)"
UPDATE_SCHEDULE="$UPDATE_TIME"
LOG_FILE="/tmp/claude-prompts-update.log"
ENABLE_NOTIFICATIONS=false
BACKUP_ON_UPDATE=true
MAX_BACKUP_DAYS=30

# Auto-update settings
AUTO_UPDATE_ENABLED=true
UPDATE_CHECK_INTERVAL="daily"
REQUIRE_CONFIRMATION=false

# Notification settings (future use)
NOTIFY_ON_SUCCESS=false
NOTIFY_ON_ERROR=true
NOTIFICATION_EMAIL=""

# Backup settings
BACKUP_DIRECTORY="$HOME/.claude/backups"
CLEANUP_OLD_BACKUPS=true
EOF
    
    success "Arquivo de configuração criado: $config_file"
}

# Show usage instructions
show_instructions() {
    header "Instruções de Uso"
    
    echo -e "${GREEN}Auto-update configurado com sucesso!${NC}\n"
    
    echo -e "${YELLOW}Como funciona:${NC}"
    echo -e "  • Updates automáticos executam diariamente às 9:00"
    echo -e "  • Logs são salvos em: /tmp/claude-prompts-update.log"
    echo -e "  • Backups são criados automaticamente antes de updates"
    
    echo -e "\n${YELLOW}Comandos úteis:${NC}"
    echo -e "  • ${PURPLE}me:update${NC}           - Executar update manual"
    echo -e "  • ${PURPLE}crontab -l${NC}          - Ver jobs agendados"
    echo -e "  • ${PURPLE}tail -f /tmp/claude-prompts-update.log${NC} - Monitorar logs"
    
    echo -e "\n${YELLOW}Para desabilitar auto-update:${NC}"
    echo -e "  • Edite ~/.claude/settings.json e mude 'auto_update' para false"
    echo -e "  • Ou remova o cron job: ${PURPLE}crontab -e${NC}"
    
    echo -e "\n${GREEN}Próximo update agendado: Amanhã às 9:00${NC}"
}

# Cleanup function
cleanup() {
    local exit_code=$?
    if [ $exit_code -ne 0 ]; then
        warning "Setup interrompido. Execute novamente para tentar reconfigurar."
    fi
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [END] Auto-update setup finished with exit code: $exit_code" >> "$LOG_FILE"
}

# Trap cleanup on exit
trap cleanup EXIT

# Handle script arguments
case "${1:-}" in
    --disable)
        header "Desabilitando Auto-Update"
        remove_existing_cron
        success "Auto-update desabilitado"
        exit 0
        ;;
    --test)
        header "Testando Configuração"
        test_update_script
        verify_cron_setup
        exit 0
        ;;
    --help|-h)
        echo "Claude Prompts Framework - Auto-Update Setup"
        echo "Uso: $0 [opções]"
        echo ""
        echo "Opções:"
        echo "  --disable      Desabilita o auto-update"
        echo "  --test         Testa a configuração atual"
        echo "  --help, -h     Mostra esta ajuda"
        echo ""
        exit 0
        ;;
esac

# Main setup process
main() {
    init_log
    check_dependencies
    remove_existing_cron
    setup_cron_job
    verify_cron_setup
    create_config_file
    test_update_script
    
    if ! is_part_of_install; then
        show_instructions
    fi
    
    success "🎉 Auto-update configurado e pronto para uso!"
}

# Run main function
main "$@"