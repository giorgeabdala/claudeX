# Comando: /me:debug

## Nome
**Debug Assistido** - Análise sistemática e resolução de bugs

## Descrição
Executa debug sistemático identificando e resolvendo bugs através de análise de logs, código e comportamento.

## Comportamento
Execute processo estruturado de debug para identificar e resolver problemas:

1. **Coleta de Informações**:
   - Analise logs de erro e stack traces
   - Execute aplicação para reproduzir o bug
   - Identifique passos para reprodução consistente
   - Colete informações do ambiente (versões, configurações)

2. **Análise do Problema**:
   - **Root Cause Analysis**: Identifique causa raiz, não apenas sintomas
   - **Data Flow**: Rastreie fluxo de dados até o ponto de falha
   - **State Analysis**: Examine estado da aplicação no momento do erro
   - **Timeline**: Construa linha do tempo dos eventos que levaram ao bug

3. **Técnicas de Debug**:
   - **Divide and Conquer**: Isole seções de código problemáticas
   - **Binary Search**: Reduza escopo do problema progressivamente
   - **Rubber Duck**: Explique o problema passo a passo
   - **Log Injection**: Adicione logs estratégicos para rastreamento

4. **Ferramentas de Debug**:
   - Configure breakpoints em pontos críticos
   - Use debugger integrado da IDE
   - Analise memory dumps quando aplicável
   - Execute profiling de performance se necessário

5. **Análise de Código**:
   - Revise código relacionado ao erro
   - Verifique condições de corrida
   - Analise tratamento de exceções
   - Verifique validação de entrada

6. **Testes de Hipóteses**:
   - Formule hipóteses sobre a causa do bug
   - Crie testes para validar cada hipótese
   - Teste correções em ambiente isolado
   - Valide que correção não introduz novos bugs

7. **Correção e Validação**:
   - Implemente correção minimal e focada
   - Execute testes de regressão
   - Valide correção em diferentes cenários
   - Documente bug e correção aplicada

8. **Prevenção**:
   - Adicione testes para prevenir regressão
   - Melhore validação de entrada se necessário
   - Atualize documentação com lições aprendidas
   - Considere refatorações preventivas

### Critérios de Qualidade
- [ ] Bug reproduzido de forma consistente
- [ ] Causa raiz identificada e documentada
- [ ] Correção minimal e focada aplicada
- [ ] Testes de regressão criados
- [ ] Validação em múltiplos cenários
- [ ] Documentação atualizada

### Restrições
- Não fazer mudanças amplas desnecessárias
- Focar na causa raiz, não apenas sintomas
- Manter compatibilidade com código existente
- Validar correção adequadamente antes de aplicar

## Exemplo de Uso
```
/me:debug "NullPointerException em UserService"
/me:debug --logs error.log
/me:debug
```

**Cenário**: Aplicação apresenta erro intermitente em produção
**Resultado Esperado**: Bug identificado, causa raiz documentada e correção aplicada com testes

## Tags
`debug`, `troubleshooting`, `bug-fixing`, `root-cause-analysis`, `logging`