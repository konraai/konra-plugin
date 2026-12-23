---
name: konra-maestro
description: Como consultar números e analisar o atendimento e as vendas no Konra com as ferramentas maestro_*. Use para perguntas sobre conversas, vendas, conversão, tempo de resposta, anúncios, comparação de períodos, resultados por setor, motivos de perda, relatórios em PDF ou planilha, ou "por que esse número caiu".
---

# Consultar o Maestro

Comece pela consulta mais simples que responde. A maioria das perguntas se resolve com uma ou duas consultas diretas, que são rápidas e não gastam a cota mensal de perguntas do Maestro.

## Antes de consultar

- Confirme a empresa com `konra_whoami`, se ainda não fez isso nesta conversa.
- Transforme o período em datas exatas (`from` e `to`, incluindo o último dia). "Esse mês" vai do dia 1 até hoje. Se a pessoa não disser o período, use os últimos 30 dias e avise.
- Ao comparar, use períodos equivalentes: mesma quantidade de dias e, se der, os mesmos dias da semana. Mês pela metade contra mês inteiro engana.

## Qual ferramenta usar

| Pergunta | Ferramenta |
|---|---|
| Um número: vendas, ticket, conversão, tempo de resposta | `maestro_query_metric` (chaves em `maestro_list_metrics`) |
| Este período contra o anterior | `maestro_compare_periods` |
| Resumo, tendência, setores, perdas, funil, horários | `maestro_query_analytics` |
| Espera, retorno do cliente, horário comercial | `maestro_operational_analytics` |
| Anúncios: custo por lead, custo por venda, retorno | `maestro_ad_performance` |
| Quantas conversas, mensagens ou contatos existem, e como se dividem | `maestro_explore_records` |
| Assuntos das conversas | `maestro_topic_counts` |
| Exemplos de texto | `maestro_search_conversations`, `maestro_buyer_examples` |
| Diagnóstico que cruza vários temas | `maestro_start_analysis` |

Se uma ferramenta não aparece, a pessoa não tem esse acesso. Diga isso em vez de improvisar com outra.

## Quando iniciar uma análise

`maestro_start_analysis` **gasta a cota mensal de perguntas**. Use só quando as consultas diretas não bastarem ou quando a pessoa pedir um relatório, e avise antes de iniciar.

1. Escreva a pergunta completa, com período e recorte. Uma pergunta boa evita uma segunda análise.
2. Envie `idempotency_key`, para uma nova tentativa não iniciar outra.
3. Consulte `maestro_get_analysis` respeitando `retry_after_seconds`, até `finished` ser verdadeiro. Só roda uma por vez.
4. Se pediram arquivo, use `maestro_request_report` com a análise concluída. O link abre no navegador, com a pessoa logada no Konra.

## Como responder

1. Comece pela resposta, com o número e o período.
2. Dê o contexto que muda a leitura: comparação, volume, recorte.
3. Termine com uma ação possível, se houver uma clara.

## Cuidados com os números

- **Sem dado não é zero.** Custo vazio em anúncio significa gasto não sincronizado, não anúncio de graça.
- **Exemplo não é tendência.** Três conversas mostram como algo acontece, não com que frequência.
- **Junto não é por causa.** Duas coisas que mudaram ao mesmo tempo são uma hipótese; diga assim.
- **Volume pequeno engana.** Ao comparar setores, mostre a quantidade ao lado da taxa.
- Assuntos classificados por IA cobrem só as conversas processadas. Não projete para o total.
- **Nada por pessoa.** Os números são da empresa e dos setores. Se pedirem o desempenho de alguém da equipe, diga que ele fica no painel do Konra; não monte ranking a partir das conversas.
