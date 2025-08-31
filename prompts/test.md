# Comando: /me:test

## Nome
**Criador de Testes** - Geração automática de testes unitários e integração

## Descrição
Cria testes unitários, de integração e end-to-end abrangentes para garantir qualidade e confiabilidade do código.

## Comportamento
Desenvolva uma estratégia completa de testes e implemente testes apropriados:

1. **Análise do Código**:
   - Identifique funções, classes e módulos a serem testados
   - Analise dependências externas e pontos de integração
   - Mapeie fluxos críticos de negócio
   - Identifique casos extremos e edge cases

2. **Estratégia de Testes**:
   - **Testes Unitários**: Funções individuais e métodos isolados
   - **Testes de Integração**: Interação entre módulos
   - **Testes E2E**: Fluxos completos do usuário
   - **Testes de Contrato**: APIs e interfaces externas

3. **Framework e Configuração**:
   - Identifique framework de testes apropriado (Jest, Mocha, Pytest, etc.)
   - Configure ambiente de testes e mocks necessários
   - Configure coverage reports e thresholds
   - Instale dependências de teste necessárias

4. **Implementação de Testes**:
   - **Happy Path**: Cenários de sucesso
   - **Error Handling**: Tratamento de erros e exceções
   - **Edge Cases**: Valores limites e casos extremos
   - **Performance**: Testes de carga quando aplicável
   - **Security**: Validação de entrada e authorization

5. **Casos de Teste Específicos**:
   - **Entrada Válida**: Teste com dados corretos
   - **Entrada Inválida**: Teste com dados incorretos
   - **Boundary Values**: Valores nos limites
   - **Null/Empty**: Valores nulos e vazios
   - **Concorrência**: Testes de thread-safety quando aplicável

6. **Mocks e Stubs**:
   - Mock de APIs externas e serviços
   - Stub de dependências complexas
   - Spy em métodos para verificar chamadas
   - Fixture data para testes consistentes

7. **Coverage e Relatórios**:
   - Configure cobertura mínima (>80%)
   - Gere relatórios de coverage
   - Identifique áreas não cobertas
   - Configure CI/CD para rodar testes automaticamente

### Critérios de Qualidade
- [ ] Cobertura de código >80%
- [ ] Testes para happy path e error cases
- [ ] Edge cases cobertos
- [ ] Testes rápidos e independentes
- [ ] Mocks apropriados para dependências externas
- [ ] Testes legíveis e bem documentados

### Restrições
- Testes devem ser determinísticos e repetiveis
- Não depender de recursos externos (DB, API) sem mocks
- Tempo de execução da suite deve ser otimizado
- Testes devem ser independentes entre si

## Exemplo de Uso
```
/me:test src/utils/validation.js
/me:test --integration
/me:test --coverage
```

**Cenário**: Desenvolvedor criou nova funcionalidade de validação e precisa de testes
**Resultado Esperado**: Suite completa de testes unitários cobrindo todos os cenários possíveis

## Tags
`testes`, `unitários`, `integração`, `quality-assurance`, `coverage`