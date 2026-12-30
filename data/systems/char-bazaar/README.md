# Char Bazaar

O leilão de personagens. O jogador coloca o personagem à venda pelo cliente, os lances são dados no site ou na janela do nosso cliente, e o servidor cobra e entrega. Tudo fica em `char-bazaar.toml`: mude, salve e abra o servidor de novo. Um valor errado aparece no console com o motivo, e o servidor não abre até ser corrigido.

## O que se costuma mudar

| Escreva | O que é |
|---|---|
| `fee = 50` | Quanto custa criar um leilão, em Tibia Coins transferíveis |
| `commission_percent = 12` | A parte do preço que fica com o servidor, em porcentagem |
| `minimum_bid = 57` | O menor preço inicial |
| `minimum_days = 1` e `maximum_days = 29` | Quantos dias o leilão pode durar |
| `minimum_level = 8` | O nível mínimo do personagem |
| `payment_days = 7` | Quantos dias o vencedor sem moedas tem para completar o valor |
| `window = true` | A janela de leilões do nosso cliente. Com `false`, ela some, e os leilões ficam só no site |
| `bids = true` | Dar lances por essa janela. Com `false`, ela só mostra, e os lances ficam só no site |

Taxa e comissão valem para os leilões novos: quem já criou o seu fica com as de quando criou.

## Como funciona

- O leilão começa no próximo server save. Até o fim, ninguém entra com o personagem.
- Ao terminar, o servidor cobra do vencedor, paga o vendedor e passa o personagem de conta, com tudo o que ele tem. O casamento acaba e os hirelings ganham outro nome.
- Se faltarem moedas, a cobrança é tentada de novo até o prazo acabar. Quem não paga perde a reserva do lance, e o personagem volta para o dono.
- Se a equipe congelar a conta de quem vende ou de quem está ganhando, o leilão é anulado, mesmo que ela seja liberada depois. A taxa e as reservas voltam.
- A taxa volta quando o leilão é cancelado antes de começar ou quando é anulado: conta congelada, vencedor que não pagou, personagem ou comprador que não existe mais. Sem lances, ou com o leilão já em andamento e cancelado, ela não volta.

## Desligar

Apague ou renomeie `char-bazaar.toml`. Ninguém cria leilões novos, e os que já existem vão até o fim. Sem as tabelas de leilão no banco do site, o cliente avisa que não está disponível.
