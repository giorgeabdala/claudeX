# Comando: /me:commit

## Nome
**Git Commit Inteligente** - Análise e commit automático com conventional commits

## Descrição
Analisa mudanças no repositório Git e cria commits automáticos seguindo padrões conventional commits.

## Comportamento
Execute uma análise completa das mudanças no repositório Git e crie commits inteligentes:

1. **Análise do Repositório**: 
   - Execute `git status` para verificar arquivos modificados, adicionados e removidos
   - Execute `git diff` para analisar as mudanças específicas no código
   - Execute `git log --oneline -5` para entender o histórico recente de commits

2. **Categorização das Mudanças**:
   - Identifique o tipo de mudança: feat, fix, docs, style, refactor, test, chore, perf, ci
   - Determine o escopo da mudança (componente, módulo ou área afetada)
   - Avalie se há breaking changes

3. **Validações Pré-Commit**:
   - Verifique se há conflitos de merge
   - Confirme que não há arquivos sensíveis sendo commitados (senhas, tokens, .env)
   - Verifique se os arquivos estão no formato correto

4. **Geração da Mensagem**:
   - Crie mensagem seguindo formato: `tipo(escopo): descrição`
   - Use português claro e objetivo na descrição
   - Adicione breaking change notice se necessário
   - Inclua referências a issues quando relevante

5. **Execução do Commit**:
   - Execute `git add .` para adicionar mudanças
   - Execute commit com a mensagem gerada
   - Confirme o sucesso da operação

### Critérios de Qualidade
- [ ] Mensagem segue conventional commits
- [ ] Tipo de mudança identificado corretamente
- [ ] Descrição clara e concisa em português
- [ ] Nenhum arquivo sensível incluído
- [ ] Todas as mudanças relevantes foram incluídas

### Restrições
- Não commitar se houver conflitos de merge não resolvidos
- Não incluir arquivos com credenciais ou informações sensíveis
- Não proceder se não houver mudanças para commitar

## Exemplo de Uso
```
/me:commit
```

**Cenário**: Desenvolvedor fez alterações em componentes React e quer fazer commit
**Resultado Esperado**: Commit automático com mensagem como "feat(components): adiciona validação de formulário no LoginForm"

## Tags
`git`, `versionamento`, `automação`, `conventional-commits`