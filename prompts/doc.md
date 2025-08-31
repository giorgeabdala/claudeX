# Comando: /me:doc

## Nome
**Gerador de Documentação** - Criação automática de documentação completa

## Descrição
Gera documentação completa e profissional para projetos, incluindo README, comentários de código e guias de uso.

## Comportamento
Crie documentação abrangente e profissional para o projeto ou código especificado:

1. **Análise do Projeto**:
   - Examine estrutura de pastas e arquivos principais
   - Identifique linguagens, frameworks e dependências
   - Analise package.json, requirements.txt ou arquivos similares
   - Entenda propósito e funcionalidades do projeto

2. **README Principal**:
   - **Título e Descrição**: Nome do projeto e explicação clara do propósito
   - **Badges**: Status de build, versão, licença, coverage (se aplicável)
   - **Instalação**: Pré-requisitos e instruções passo a passo
   - **Uso**: Exemplos práticos e comandos essenciais
   - **Funcionalidades**: Lista das principais características
   - **Estrutura do Projeto**: Organização de pastas e arquivos
   - **API/Endpoints**: Documentação de APIs quando aplicável
   - **Contribuição**: Guidelines para contribuidores
   - **Licença**: Informações sobre licenciamento

3. **Comentários de Código**:
   - Adicione JSDoc, docstrings ou comentários apropriados para a linguagem
   - Documente funções complexas e algoritmos importantes
   - Explique regras de negócio e decisões arquiteturais
   - Adicione exemplos de uso nas funções principais

4. **Documentação Técnica Adicional**:
   - **CHANGELOG.md**: Histórico de versões e mudanças
   - **CONTRIBUTING.md**: Guia para contribuidores
   - **API.md**: Documentação detalhada de APIs
   - **DEPLOYMENT.md**: Instruções de deploy e configuração

5. **Guias de Usuário**:
   - Tutoriais passo a passo para funcionalidades principais
   - Casos de uso comuns e soluções
   - Troubleshooting de problemas frequentes
   - FAQ com perguntas comuns

6. **Diagramas e Fluxos** (quando necessário):
   - Fluxograma de funcionalidades principais
   - Diagrama de arquitetura
   - Esquemas de banco de dados

### Critérios de Qualidade
- [ ] Documentação clara e bem estruturada
- [ ] Exemplos práticos e funcionais
- [ ] Linguagem acessível ao público-alvo
- [ ] Formatação Markdown correta
- [ ] Informações atualizadas e precisas
- [ ] Coverage das funcionalidades principais

### Restrições
- Manter documentação concisa mas completa
- Usar linguagem apropriada para o público-alvo
- Incluir apenas informações relevantes e atualizadas

## Exemplo de Uso
```
/me:doc
/me:doc --api
/me:doc --comments src/utils/
```

**Cenário**: Desenvolvedor precisa documentar projeto antes de publicar
**Resultado Esperado**: README completo, comentários de código adicionados e documentos técnicos criados

## Tags
`documentação`, `readme`, `api-docs`, `comentários`, `guias`