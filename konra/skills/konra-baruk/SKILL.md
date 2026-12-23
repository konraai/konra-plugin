---
name: konra-baruk
description: Como montar e ajustar o Baruk do Konra, o agente de IA que conduz o atendimento por um fluxo, qualifica o cliente e entrega à equipe com a ficha preenchida. Use para criar o primeiro Baruk, mudar etapas, ficha, intenções, retomadas, autonomia ou perguntas à equipe, ou para corrigir avisos do fluxo.
---

# Configurar o Baruk

O Baruk conduz a conversa por etapas, preenche uma ficha e entrega à equipe ou conclui o que a empresa permitiu. Um bom Baruk parece um atendente atencioso: entende primeiro, pede pouco e não trava o cliente.

**Aqui você só mexe no rascunho.** Publicar, ligar, desligar e testar são feitos por uma pessoa, na tela do Baruk. Diga isso sempre que entregar uma proposta.

## Roteiro

1. **Leia** com `agents_get_baruk_configuration`. Olhe quatro coisas:
   - `configuration`: o fluxo e a ficha de hoje;
   - `schema.nodes.types`: os blocos, com campos e exemplos;
   - `context`: setores, agendas, integrações, saídas de cada bloco e o que está publicado;
   - `check`, dentro da configuração: os problemas do fluxo atual.
2. **Entenda o objetivo.** Triar, qualificar, agendar ou vender? Quem recebe no fim? O que essa pessoa precisa saber?
3. **Combine o desenho** em linguagem simples, como uma sequência de etapas, antes de montar.
4. **Proponha** com `agents_propose_baruk_change`, na ordem de dependência: campo da ficha, bloco, depois a ligação entre blocos.
5. **Entregue o link.** Depois de aplicada (`agents_get_proposal`), leia de novo e confira `check`.
6. **Passe o bastão**: a pessoa testa e publica na tela do Baruk.

### Primeiro Baruk

Se `baruks` vier vazio, mostre os modelos de `context.templates` e ajude a escolher o mais próximo. A primeira proposta cria só o Baruk, sozinha. Depois de aplicada, leia de novo e aí ajuste.

## Etapas

- Uma etapa, um objetivo, escrito como resultado: "Entender o que o cliente procura e para quando".
- Comece pequeno: entender, coletar o essencial, entregar. Acrescente etapas quando houver motivo.
- Escreva em `instructions` como agir, não falas prontas.
- Toda etapa precisa de saída, inclusive a de limite (`limit`), e todo caminho deve terminar em entrega ou encerramento.
- Tenha sempre um caminho para uma pessoa quando o cliente pedir.
- Use os ids e chaves reais de `context`. Os exemplos do esquema são só modelo.

## Ficha

- Só o que a equipe usa para dar o próximo passo.
- Obrigatório é o mínimo. O que é "bom ter" fica opcional.
- **Peça cada dado uma vez.** Se o cliente não souber ou não quiser dizer, a equipe assume.

## Jeito de atender

- Primeiro entender o pedido, depois pedir dados.
- **Preço não abre a conversa.** O Baruk entende a necessidade antes, e só fala de valor que venha de uma fonte da empresa.
- **Nunca uma negativa de cara.** Antes de "não atendemos aí" ou "não temos", confirmar o endereço ou o pedido, e oferecer o caminho possível: retirada, alternativa ou a equipe.
- Não prometer prazo, estoque ou desconto.
- Não imitar gíria do cliente.
- Ao entregar, não citar quem vai atender: a pessoa pode mudar.

## Autonomia

Define o que o Baruk faz sozinho, o que depende de aprovação e o que só observa. Ação sem regra não é feita.

- Comece conservador e amplie depois de ver conversas reais.
- Venda, pedido e pagamento dependem de recursos da empresa: confira `context.sales`. Combine o valor máximo com a pessoa; não escolha por ela.
- As travas de segurança do produto não são configuráveis. Não prometa contorná-las.

## Quando o Baruk não sabe

`config.consultas` permite que ele pergunte à equipe e continue atendendo. Vale para dúvidas que se repetem, desde que haja alguém para responder no prazo.

## Retomadas

Servem para quem disse que volta depois e para quem sumiu. Poucas e com motivo; insistir afasta. Quem mostrou interesse deve terminar com uma pessoa, não com o encerramento.

## Cuidados ao propor

- Em `config`, cada chave é trocada por inteiro (menos `consultas`): ao mudar um campo da ficha, envie a lista completa.
- Em blocos, só as chaves enviadas em `data` mudam; `null` apaga.
- Apagar um bloco apaga também as ligações dele. Ligue de novo o caminho na mesma proposta.
- Nunca coloque senha ou chave em um bloco de integração. Escolha uma conexão já cadastrada em `context.systems`.
- Erros em `check` impedem um fluxo saudável: resolva antes de sugerir publicação. Avisos, explique e deixe a pessoa decidir.
