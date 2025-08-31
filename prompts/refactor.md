# Comando: /me:refactor

## Nome
**Refatoração Inteligente** - Melhoria de código mantendo funcionalidade

## Descrição
Executa refatoração inteligente do código melhorando qualidade, legibilidade e manutenibilidade sem alterar funcionalidade.

## Comportamento
Execute refatoração sistemática do código seguindo princípios de clean code e boas práticas:

1. **Análise de Qualidade**:
   - Identifique code smells: duplicação, funções longas, classes grandes
   - Analise complexidade ciclomática e cognitive complexity
   - Verifique aderência aos princípios SOLID
   - Identifique violações de DRY, KISS e YAGNI

2. **Planejamento da Refatoração**:
   - Priorize refatorações por impacto e risco
   - Identifique dependências entre mudanças
   - Crie plano de execução incremental
   - Defina testes de regressão necessários

3. **Técnicas de Refatoração**:
   - **Extract Method**: Dividir funções longas em métodos menores
   - **Extract Class**: Separar responsabilidades em classes distintas
   - **Rename**: Melhorar nomes de variáveis, funções e classes
   - **Move Method**: Reorganizar métodos nas classes apropriadas
   - **Eliminate Duplication**: Remover código duplicado
   - **Simplify Conditionals**: Simplificar estruturas condicionais complexas

4. **Melhorias de Estrutura**:
   - Reorganizar imports e dependências
   - Aplicar padrões de design apropriados
   - Melhorar encapsulamento e abstração
   - Otimizar estrutura de dados e algoritmos

5. **Validação Contínua**:
   - Execute testes existentes após cada mudança
   - Verifique que comportamento original é mantido
   - Valide performance não foi degradada
   - Confirme que novas vulnerabilidades não foram introduzidas

6. **Documentação das Mudanças**:
   - Documente decisões arquiteturais tomadas
   - Explique benefícios das mudanças realizadas
   - Atualize comentários e documentação afetada
   - Liste melhorias obtidas (métricas de qualidade)

### Critérios de Qualidade
- [ ] Funcionalidade original preservada
- [ ] Melhoria demonstrável na qualidade do código
- [ ] Redução de complexidade e duplicação
- [ ] Melhor legibilidade e manutenibilidade
- [ ] Aderência a princípios de clean code
- [ ] Testes continuam passando

### Restrições
- Não alterar comportamento externo do código
- Fazer mudanças incrementais e testáveis
- Priorizar melhorias com maior impacto
- Manter compatibilidade com APIs existentes

## Exemplo de Uso
```
/me:refactor src/components/UserProfile.js
/me:refactor --focus duplicacao
/me:refactor
```

**Cenário**: Desenvolvedor identifica código difícil de manter com muita duplicação
**Resultado Esperado**: Código refatorado com melhor organização, menos duplicação e maior legibilidade

## Tags
`refatoração`, `clean-code`, `qualidade`, `manutenibilidade`, `arquitetura`