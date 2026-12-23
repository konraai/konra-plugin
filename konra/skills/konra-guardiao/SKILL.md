---
name: konra-guardiao
description: Como configurar bem o Guardião do Konra, a IA que faz a triagem inicial no WhatsApp. Use para criar ou ajustar famílias de assunto, perguntas, setores de destino, respostas rápidas, tom de voz, ou quando o Guardião pergunta demais, manda para o setor errado, repete frases ou não entende um pedido.
---

# Configurar o Guardião

O Guardião recebe o cliente, entende o assunto, pergunta o que falta e passa para o setor certo. Um bom Guardião pergunta pouco e acerta o destino.

## Roteiro

1. **Leia.** `agents_get_guardian_v3_configuration` traz a configuração e, em `editable_schema`, os campos e limites que valem agora. Se `guardians` tiver mais de um, confirme qual editar, pelo nome e pelos números que ele atende, e use o mesmo `guardian_id` do começo ao fim.
2. **Entenda o negócio.** Pergunte só o que a configuração não responde: o que os clientes mais pedem, quem atende cada assunto, o que o atendente precisa saber antes de responder.
3. **Combine.** Mostre em linguagem simples o que muda, antes e depois.
4. **Proponha.** `agents_propose_guardian_v3_change`, com `summary` e `reason` claros. Uma proposta por objetivo é mais fácil de revisar do que uma com tudo.
5. **Entregue o link** de revisão e confira com `agents_get_proposal` antes de dizer que mudou.

Se essas ferramentas não aparecem, a empresa usa a configuração antiga: ali só dá para ajustar personalidade e tom, com `agents_get_personality` e `agents_propose_guardian_change`.

## Famílias

Uma família é um assunto que o cliente traz ("Pneus", "Revisão", "Financeiro").

- Separe por **o que muda no atendimento**: outro setor ou outras perguntas. Se nada muda, é a mesma família.
- Use o nome que o cliente reconhece, não o nome interno.
- Toda família ativa precisa de um setor de destino, e a empresa precisa de um setor reserva (`fallback_department_id`) para o que não se encaixa.
- Em `terms`, coloque como o cliente escreve, com apelidos e marcas. São pistas para a IA, não a única forma de reconhecer. Evite palavras que servem para várias famílias.
- Família nova nasce em observação (`shadow`): não atende até virar `active`. Diga isso à pessoa e pergunte se já quer ativar.

## Perguntas

A regra de ouro: **só pergunte o que muda o destino ou o que o atendente realmente usa.**

- Uma informação por pergunta. "Qual o animal e o porte?" faz o Guardião repetir a pergunta; separe em duas.
- Prefira poucas: uma ou duas costumam bastar. O máximo é três por família.
- Escolha o quanto insistir:

| `mode` | Efeito |
|---|---|
| `always` | Obrigatória |
| `once` | Seria bom ter: pergunta uma vez |
| `capture` | Não pergunta; anota se o cliente falar |

- Opções curtas e diferentes entre si, com os apelidos em `option_aliases`.
- `incomplete_policy: route_after_one_attempt` passa adiante se o cliente não responder. É melhor que insistir: quem não quer dar um dado não deve ser perseguido.
- **Pergunta geral** (sem família) só vale nas famílias que têm uma regra de destino usando essa pergunta. Sem regra, ela não é feita.

## Destinos

- `routing_rules` muda o setor conforme a resposta: "se a loja for Centro, setor Centro".
- Confira se os setores existem e estão ativos em `departments`.
- Se o nome do setor não diz nada ao cliente, desligue `mention_department`.

## Respostas rápidas

- Para dúvidas de resposta fixa: endereço, horário, formas de pagamento.
- Só com informação que a pessoa confirmou. Nunca invente endereço, preço ou prazo.
- Preço e estoque mudam: deixe para a equipe.
- Depois de responder, `continue` segue a triagem e `route` passa para a equipe.

## Tom

- Descreva o jeito, não a frase. Uma frase pronta com "sempre" vira bordão e aparece em toda conversa.
- Peça para acolher o pedido antes de perguntar e para não repetir o que o cliente acabou de dizer.
- Dê um ou dois exemplos aprovados (`style_examples`) coerentes com a orientação. Se a orientação muda, revise os exemplos: eles pesam tanto quanto ela.
- Não peça para imitar gíria ou sotaque do cliente. Soa como deboche.
- "Vocês têm?": o Guardião não confirma nem nega estoque; diz que a equipe confirma.

## Problemas comuns

| Sintoma | Onde olhar primeiro |
|---|---|
| Pergunta demais | Troque `always` por `once` ou `capture`; corte o que ninguém usa |
| Repete a mesma pergunta | Pergunta com duas informações, ou opções que o cliente não reconhece |
| Repete a mesma frase | Frase fixa na orientação ou nos exemplos |
| Setor errado | Termos amplos demais, famílias parecidas, regra de destino |
| Saudação dupla | Mensagem automática do WhatsApp Business ligada no celular |

## Cuidados

- Ligar, desligar ou mudar `engine_state` afeta clientes reais. Só proponha se a pessoa pedir isso claramente.
- Se a leitura falhar ou a proposta voltar como `stale`, alguém mudou a configuração: leia de novo antes de propor.
- Envie só os campos que mudam. Listas são trocadas por inteiro: inclua os itens que devem ficar.
