# 🤖 Claude Prompts Framework

> **Framework de comandos personalizados para Claude Code com sistema completo de auto-update**

Um framework completo que adiciona 8 comandos especializados ao Claude Code, permitindo automação inteligente de tarefas de desenvolvimento com atualizações automáticas diárias.

## 📋 Índice

- [🚀 Instalação](#-instalação)
- [💻 Comandos Disponíveis](#-comandos-disponíveis)
- [🔧 Como Usar](#-como-usar)
- [🔄 Sistema de Updates](#-sistema-de-updates)
- [📁 Estrutura do Projeto](#-estrutura-do-projeto)
- [🛠️ Desenvolvimento](#-desenvolvimento)
- [📝 Como Contribuir](#-como-contribuir)
- [🐛 Troubleshooting](#-troubleshooting)
- [📄 Licença](#-licença)

## 🚀 Instalação

### Pré-requisitos

- **Linux/macOS** (testado no Ubuntu, CentOS, macOS)
- **Git** (para download e versionamento)
- **Curl** (para downloads de updates)
- **Cron** (para auto-updates)
- **Claude Code** instalado e funcionando

### Instalação Automática

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/claude-prompts-framework.git

# Entre no diretório
cd claude-prompts-framework

# Execute a instalação
chmod +x install.sh
./install.sh
```

A instalação irá:
- ✅ Verificar dependências
- ✅ Criar backup da configuração existente
- ✅ Instalar os 8 comandos personalizados
- ✅ Configurar auto-update diário às 9h
- ✅ Adicionar função `me:update` no bash
- ✅ Configurar estrutura em `~/.claude/`

### Instalação Manual

Se preferir instalar manualmente:

```bash
# 1. Crie os diretórios
mkdir -p ~/.claude

# 2. Copie os prompts
cp -r prompts ~/.claude/

# 3. Execute os scripts
./install.sh --manual
```

## 💻 Comandos Disponíveis

### 🔄 `/me:commit`
**Git Commit Inteligente**
- Analisa mudanças no repositório
- Gera mensagens seguindo conventional commits
- Valida arquivos antes do commit
- Detecta e previne commit de credenciais

```
/me:commit
```

### 🔍 `/me:review`
**Revisão Completa de Código**
- Identifica bugs potenciais e problemas de lógica
- Analisa performance e gargalos
- Verifica vulnerabilidades de segurança
- Avalia aderência a boas práticas

```
/me:review src/components/LoginForm.js
/me:review
```

### 📚 `/me:doc`
**Gerador de Documentação**
- Cria README completo e profissional
- Gera comentários de código (JSDoc, docstrings)
- Produz guias de API e tutoriais
- Cria documentação técnica estruturada

```
/me:doc
/me:doc --api
```

### 🔨 `/me:refactor`
**Refatoração Inteligente**
- Elimina código duplicado e code smells
- Melhora legibilidade e manutenibilidade
- Aplica padrões de design apropriados
- Preserva funcionalidade durante mudanças

```
/me:refactor src/utils/helpers.js
/me:refactor --focus duplicacao
```

### 🧪 `/me:test`
**Criador de Testes**
- Gera testes unitários abrangentes
- Cria testes de integração e E2E
- Configura frameworks de teste
- Implementa mocks e fixtures

```
/me:test src/services/api.js
/me:test --coverage
```

### 🐛 `/me:debug`
**Debug Assistido**
- Analisa logs e stack traces sistematicamente
- Identifica causa raiz de problemas
- Sugere correções específicas
- Documenta processo de debug

```
/me:debug "NullPointerException em UserService"
/me:debug --logs error.log
```

### ⚡ `/me:optimize`
**Otimização de Performance**
- Identifica gargalos através de profiling
- Otimiza consultas de banco de dados
- Melhora performance de frontend/backend
- Implementa caching inteligente

```
/me:optimize
/me:optimize --frontend
/me:optimize --database
```

### 🚀 `/me:deploy`
**Deploy Inteligente**
- Prepara builds otimizados para produção
- Executa validações pré-deploy
- Implementa estratégias de deploy seguras
- Configura monitoramento e rollback automático

```
/me:deploy
/me:deploy --canary 10%
/me:deploy --production
```

## 🔧 Como Usar

### No Claude Code

1. Abra Claude Code no seu projeto
2. Digite qualquer comando `/me:` na conversa
3. O Claude executará o comando conforme especificado

**Exemplo de uso típico:**

```
# Revisar código antes de commit
/me:review

# Fazer commit inteligente
/me:commit

# Criar testes para nova funcionalidade
/me:test src/features/payment.js

# Otimizar performance
/me:optimize --focus database
```

### Comandos de Gerenciamento

```bash
# Update manual
me:update

# Verificar próximos updates
me:update --check-only

# Forçar update
me:update --force
```

## 🔄 Sistema de Updates

### Auto-Update Diário

O framework verifica atualizações automaticamente todos os dias às **9:00**, incluindo:

- ✅ Novos comandos
- ✅ Melhorias nos prompts existentes
- ✅ Correções de bugs
- ✅ Novas funcionalidades

### Configuração de Updates

**Habilitar/Desabilitar Auto-Update:**

```bash
# Desabilitar
./setup-auto-update.sh --disable

# Habilitar novamente
./setup-auto-update.sh
```

**Configuração Manual (settings.json):**

```json
{
  "auto_update": false,
  "update_check": "daily",
  "backup_enabled": true
}
```

### Logs de Update

```bash
# Ver logs de update
tail -f /tmp/claude-prompts-update.log

# Ver último update
cat /tmp/claude-prompts-update.log | tail -50
```

## 📁 Estrutura do Projeto

```
claude-prompts-framework/
├── prompts/                    # Comandos personalizados
│   ├── commit.md              # Git commit inteligente
│   ├── review.md              # Revisão de código
│   ├── doc.md                 # Geração de docs
│   ├── refactor.md            # Refatoração
│   ├── test.md                # Criação de testes
│   ├── debug.md               # Debug assistido
│   ├── optimize.md            # Otimização
│   └── deploy.md              # Deploy inteligente
├── install.sh                 # Script de instalação
├── update.sh                  # Script de update
├── setup-auto-update.sh       # Configuração de auto-update
├── template-prompt.md         # Template para novos prompts
├── README.md                  # Esta documentação
└── .gitignore                 # Arquivos ignorados

# Estrutura após instalação em ~/.claude/
~/.claude/
├── COMMANDS.md               # Comandos consolidados
├── CLAUDE.md                # Instruções para Claude
├── settings.json            # Configurações
├── prompts/                 # Cópia dos prompts
└── backups/                 # Backups automáticos
```

## 🛠️ Desenvolvimento

### Criar Novo Comando

1. **Use o template:**
```bash
cp template-prompt.md prompts/meu-comando.md
```

2. **Edite o prompt seguindo a estrutura:**
```markdown
# Comando: /me:meu-comando

## Nome
**Meu Comando** - Descrição breve

## Descrição
Descrição de uma linha.

## Comportamento
Comportamento detalhado...
```

3. **Teste localmente:**
```bash
./update.sh --force
```

### Contribuir com Melhorias

1. **Fork o repositório**
2. **Crie uma branch para sua feature:**
```bash
git checkout -b feature/minha-melhoria
```

3. **Faça suas alterações**
4. **Teste a instalação:**
```bash
./install.sh
# Teste os comandos no Claude Code
```

5. **Commit e push:**
```bash
git commit -m "feat(comando): adiciona nova funcionalidade"
git push origin feature/minha-melhoria
```

6. **Abra um Pull Request**

### Desenvolvimento dos Scripts

**Estrutura dos Scripts:**
- `install.sh` - Instalação inicial completa
- `update.sh` - Gerenciamento de updates
- `setup-auto-update.sh` - Configuração do cron

**Testando alterações:**
```bash
# Testar instalação
./install.sh

# Testar update
./update.sh --check-only

# Testar auto-update
./setup-auto-update.sh --test
```

### Debugging

```bash
# Ver logs de instalação
cat /tmp/claude-prompts-install.log

# Ver logs de update
cat /tmp/claude-prompts-update.log

# Verificar cron jobs
crontab -l | grep claude
```

## 📝 Como Contribuir

Contribuições são muito bem-vindas! Veja como ajudar:

### 🎯 Tipos de Contribuição

- **🐛 Correção de bugs** nos comandos ou scripts
- **✨ Novos comandos** para automações úteis
- **📚 Melhorias na documentação**
- **🔧 Otimizações** nos scripts de instalação/update
- **🌐 Traduções** para outros idiomas

### 📋 Diretrizes

1. **Mantenha a qualidade:** Todos os comandos devem ser bem testados
2. **Documente bem:** Use o template e documente comportamento detalhado
3. **Siga padrões:** Mantenha consistência com comandos existentes
4. **Teste completamente:** Teste instalação, update e uso dos comandos

### 🏷️ Padrões de Commit

Use [Conventional Commits](https://www.conventionalcommits.org/):

```bash
feat(command): adiciona novo comando /me:deploy
fix(install): corrige detecção de dependências
docs(readme): atualiza instruções de instalação
refactor(update): melhora lógica de comparação de versões
```

### 📋 Checklist de PR

- [ ] Comando testado no Claude Code
- [ ] Documentação atualizada
- [ ] Scripts de instalação funcionando
- [ ] Auto-update funcionando
- [ ] Exemplo de uso incluído

## 🐛 Troubleshooting

### Problemas Comuns

**❌ "comando /me:xxx não reconhecido"**
```bash
# Verifique se a instalação foi bem-sucedida
ls ~/.claude/COMMANDS.md

# Reinstale se necessário
./install.sh
```

**❌ "Auto-update não está funcionando"**
```bash
# Verifique cron job
crontab -l | grep claude

# Reconfigurar auto-update
./setup-auto-update.sh --disable
./setup-auto-update.sh
```

**❌ "me:update comando não encontrado"**
```bash
# Reload do bash
source ~/.bashrc

# Ou abra um novo terminal
```

**❌ "Permissão negada nos scripts"**
```bash
# Tornar scripts executáveis
chmod +x *.sh
```

### Logs de Debug

```bash
# Logs de instalação
cat /tmp/claude-prompts-install.log

# Logs de update
tail -f /tmp/claude-prompts-update.log

# Status do cron
systemctl status cron  # Ubuntu/Debian
service cron status     # CentOS/RHEL
```

### Restaurar Configuração

```bash
# Usar backup automático
ls ~/.claude/backup-*

# Restaurar backup específico
cp ~/.claude/backup-YYYYMMDD-HHMMSS/* ~/.claude/
```

### Problemas de Dependências

```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install git curl cron

# CentOS/RHEL
sudo yum install git curl cronie
sudo systemctl enable crond
sudo systemctl start crond

# macOS
brew install git curl
# cron já está incluído no macOS
```

### Reset Completo

```bash
# Remover tudo e reinstalar
rm -rf ~/.claude/COMMANDS.md ~/.claude/prompts/
crontab -l | grep -v claude-prompts-update | crontab -
./install.sh
```

## ⚙️ Configuração Avançada

### Personalizar Horário de Update

```bash
# Editar cron job
crontab -e

# Alterar de 9:00 para 14:00
0 14 * * * /path/to/update.sh >/tmp/claude-prompts-update.log 2>&1
```

### Configurar Notificações

Edite `~/.claude/settings.json`:
```json
{
  "notifications": {
    "enabled": true,
    "email": "seu-email@exemplo.com",
    "on_update": true,
    "on_error": true
  }
}
```

### Backup Personalizado

```bash
# Configurar diretório de backup personalizado
echo 'BACKUP_DIR="/meu/diretorio/backup"' >> ~/.claude/auto-update.conf
```

## 🔒 Segurança

- ✅ **Validação de entrada:** Todos os comandos validam inputs
- ✅ **Não exposição de credenciais:** Scripts previnem commit de secrets
- ✅ **Backups automáticos:** Backups antes de cada update
- ✅ **Verificação de integridade:** Hash checking nos updates
- ✅ **Logs auditáveis:** Todas as operações são logadas

## 🤝 Comunidade

- **Issues:** [GitHub Issues](https://github.com/seu-usuario/claude-prompts-framework/issues)
- **Discussões:** [GitHub Discussions](https://github.com/seu-usuario/claude-prompts-framework/discussions)
- **Wiki:** [GitHub Wiki](https://github.com/seu-usuario/claude-prompts-framework/wiki)

## 📄 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).

```
MIT License

Copyright (c) 2024 Claude Prompts Framework

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

<div align="center">

**🚀 Pronto para automatizar seu desenvolvimento com Claude Code?**

[⬆️ Voltar ao topo](#-claude-prompts-framework)

</div>