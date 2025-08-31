# Comando: /me:review

## Nome
**Revisão Completa de Código** - Análise abrangente de bugs, performance e segurança

## Descrição
Executa revisão completa do código identificando problemas de qualidade, segurança, performance e boas práticas.

## Comportamento
Realize uma análise abrangente do código seguindo práticas de code review profissional:

1. **Análise de Escopo**:
   - Identifique arquivos modificados recentemente ou especificados
   - Mapeie dependências e impactos entre módulos
   - Determine linguagens e frameworks utilizados

2. **Revisão de Qualidade**:
   - **Bugs Potenciais**: Identifique condições de erro, null pointers, índices fora de bounds
   - **Logic Flaws**: Analise lógica de negócio e fluxos condicionais
   - **Exception Handling**: Verifique tratamento adequado de exceções
   - **Memory Leaks**: Identifique vazamentos de memória e recursos não liberados

3. **Análise de Performance**:
   - Identifique loops ineficientes e complexidade algorítmica
   - Analise queries de banco de dados e operações I/O
   - Verifique uso excessivo de recursos (CPU, memória, rede)
   - Identifique gargalos e operações desnecessárias

4. **Segurança**:
   - Verifique vulnerabilidades comuns (OWASP Top 10)
   - Analise validação de entrada e sanitização de dados
   - Verifique autenticação e autorização
   - Identifique exposição de dados sensíveis

5. **Boas Práticas**:
   - Avalie legibilidade e manutenibilidade do código
   - Verifique aderência a padrões de código
   - Analise estrutura de classes e funções
   - Verifique documentação e comentários

6. **Relatório Estruturado**:
   - Liste problemas por categoria e severidade
   - Forneça sugestões específicas de correção
   - Indique refatorações recomendadas
   - Priorize correções por impacto

### Critérios de Qualidade
- [ ] Todos os tipos de problemas foram verificados
- [ ] Problemas classificados por severidade (crítico, alto, médio, baixo)
- [ ] Sugestões específicas e acionáveis fornecidas
- [ ] Impacto de cada problema explicado
- [ ] Boas práticas da linguagem/framework consideradas

### Restrições
- Focar apenas em problemas reais e relevantes
- Não sugerir mudanças desnecessárias por preferência pessoal
- Considerar contexto do projeto e restrições existentes

## Exemplo de Uso
```
/me:review src/components/LoginForm.js
/me:review
```

**Cenário**: Desenvolvedor quer revisar componente antes de fazer pull request
**Resultado Esperado**: Relatório detalhado com problemas encontrados e sugestões de correção organizadas por categoria

## Tags
`code-review`, `qualidade`, `segurança`, `performance`, `boas-práticas`