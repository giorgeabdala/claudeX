# Comando: /me:optimize

## Nome
**Otimização de Performance** - Análise e melhoria de performance sistemática

## Descrição
Executa análise completa de performance e implementa otimizações para melhorar velocidade e eficiência.

## Comportamento
Execute análise sistemática de performance e implemente otimizações baseadas em evidências:

1. **Profiling e Métricas**:
   - Execute profiling de CPU, memória e I/O
   - Meça tempos de resposta e throughput
   - Identifique gargalos e hotspots no código
   - Analise usage patterns e load patterns

2. **Análise de Performance**:
   - **Database Queries**: Analise queries lentas e missing indexes
   - **Network Calls**: Identifique chamadas desnecessárias ou ineficientes
   - **Algorithm Complexity**: Verifique complexidade Big O de algoritmos
   - **Memory Usage**: Identifique vazamentos e uso excessivo de memória
   - **CPU Bottlenecks**: Encontre operações custosas computacionalmente

3. **Otimizações de Código**:
   - **Caching**: Implemente cache em múltiplos níveis
   - **Lazy Loading**: Carregue recursos apenas quando necessário
   - **Connection Pooling**: Otimize conexões com banco de dados
   - **Batch Operations**: Agrupe operações para reduzir overhead
   - **Algoritmos**: Substitua por algoritmos mais eficientes

4. **Otimizações de Frontend**:
   - **Bundle Size**: Reduza tamanho dos bundles JavaScript
   - **Image Optimization**: Otimize imagens e implemente lazy loading
   - **Code Splitting**: Divida código para carregamento incremental
   - **Critical CSS**: Priorize CSS crítico para renderização
   - **Service Workers**: Implemente cache offline inteligente

5. **Otimizações de Backend**:
   - **Database Indexes**: Crie indexes apropriados
   - **Query Optimization**: Otimize queries SQL complexas
   - **Caching Layer**: Implemente Redis ou Memcached
   - **API Response**: Otimize payloads e formatos de resposta
   - **Async Processing**: Use processamento assíncrono quando possível

6. **Otimizações de Infraestrutura**:
   - **CDN**: Configure Content Delivery Network
   - **Compression**: Ative compressão gzip/brotli
   - **HTTP/2**: Configure HTTP/2 para multiplexing
   - **Load Balancing**: Distribua carga eficientemente
   - **Auto-scaling**: Configure escalamento automático

7. **Validação de Melhorias**:
   - Execute benchmarks antes e depois
   - Meça impacto das otimizações
   - Monitore métricas em produção
   - Valide que funcionalidade não foi afetada

8. **Monitoramento Contínuo**:
   - Configure alertas de performance
   - Implemente métricas de observabilidade
   - Monitore Core Web Vitals
   - Track performance regressions

### Critérios de Qualidade
- [ ] Benchmarks antes/depois documentados
- [ ] Melhoria mensurável em métricas chave
- [ ] Funcionalidade preservada
- [ ] Monitoramento implementado
- [ ] Otimizações baseadas em dados reais
- [ ] Code quality mantida após otimizações

### Restrições
- Otimizar apenas gargalos reais identificados por profiling
- Não sacrificar legibilidade por micro-otimizações
- Manter compatibilidade com sistemas existentes
- Validar impacto em produção gradualmente

## Exemplo de Uso
```
/me:optimize
/me:optimize --frontend
/me:optimize --database
```

**Cenário**: Aplicação web está lenta, usuários reclamando de performance
**Resultado Esperado**: Identificação de gargalos e implementação de otimizações com melhoria mensurável

## Tags
`performance`, `otimização`, `profiling`, `benchmarks`, `monitoring`