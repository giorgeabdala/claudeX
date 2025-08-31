# Comando: /me:deploy

## Nome
**Deploy Inteligente** - Preparação e execução segura de deploy

## Descrição
Prepara e executa deploy seguro da aplicação com validações, rollback automático e monitoramento.

## Comportamento
Execute processo completo de deploy seguindo práticas de DevOps e CI/CD:

1. **Pré-Deploy Validações**:
   - Verifique que todos os testes estão passando
   - Execute linting e validações de código
   - Confirme que não há dependencies vulneráveis
   - Valide configurações de ambiente
   - Verifique que banco de dados está acessível

2. **Preparação do Build**:
   - Execute build otimizado para produção
   - Minimize assets (CSS, JS, imagens)
   - Execute tree shaking e code splitting
   - Valide que build foi criado com sucesso
   - Execute smoke tests no build

3. **Gestão de Ambiente**:
   - Verifique variáveis de ambiente necessárias
   - Valide conexões com serviços externos
   - Configure secrets e certificados SSL
   - Prepare health checks e readiness probes
   - Configure logging e monitoring

4. **Estratégia de Deploy**:
   - **Blue-Green**: Deploy para ambiente paralelo
   - **Rolling**: Deploy gradual substituindo instâncias
   - **Canary**: Deploy para subconjunto de usuários
   - **Feature Flags**: Deploy com features desabilitadas
   - Escolha estratégia baseada no risco e contexto

5. **Execução do Deploy**:
   - Criar backup do estado atual
   - Execute database migrations se necessário
   - Deploy da aplicação seguindo estratégia escolhida
   - Configure load balancer e routing
   - Execute health checks pós-deploy

6. **Validação Pós-Deploy**:
   - Execute smoke tests em produção
   - Verifique métricas de saúde da aplicação
   - Teste funcionalidades críticas
   - Monitore logs de erro
   - Valide performance baseline

7. **Monitoramento e Alertas**:
   - Configure alertas para métricas críticas
   - Monitore error rates e response times
   - Track business metrics importantes
   - Configure dashboards de observabilidade
   - Prepare runbooks para problemas comuns

8. **Rollback Automático**:
   - Define thresholds para rollback automático
   - Monitore métricas críticas por período definido
   - Execute rollback se métricas degradaram
   - Notifique equipe sobre rollbacks
   - Documente incidentes para análise posterior

9. **Documentação**:
   - Documente versão deployada e mudanças
   - Atualize changelog e release notes
   - Comunique deploy para stakeholders
   - Archive logs e métricas do deploy

### Critérios de Qualidade
- [ ] Todos os testes passando antes do deploy
- [ ] Build otimizado e validado
- [ ] Health checks funcionando
- [ ] Monitoramento configurado
- [ ] Estratégia de rollback definida
- [ ] Documentação atualizada

### Restrições
- Não fazer deploy se testes estão falhando
- Não pular validações de segurança
- Não fazer deploy em horários de pico sem aprovação
- Sempre ter plano de rollback pronto

## Exemplo de Uso
```
/me:deploy
/me:deploy --canary 10%
/me:deploy --production
```

**Cenário**: Nova versão da aplicação pronta para produção
**Resultado Esperado**: Deploy seguro executado com monitoramento ativo e capacidade de rollback

## Tags
`deploy`, `ci-cd`, `devops`, `produção`, `monitoring`, `rollback`