-- ════════════════════════════════════════════════════════════════════════
-- 0012_lifeos_projetos_cor_descricao.sql — cor e descrição curta em Projetos
--
-- `cor`: slug de uma paleta fixa (verde, amarelo, vermelho, branco, rosa,
-- laranja, roxo, ciano, azul, marrom) — o front mapeia o nome para a cor de verdade. Sem
-- `check` de lista: a paleta é validada na Edge Function `lifeos-projetos`
-- (CORES_VALIDAS), como o resto do projeto faz com listas fechadas. Nulo =
-- projeto sem cor, que continua com a aparência de antes.
--
-- `descricao`: texto curto (MAX_DESCRICAO = 300 na Edge Function), exibido
-- abreviado na lista de projetos e inteiro no detalhe. Nulo = sem descrição.
--
-- `icone`: nome de um glifo do Font Awesome registrado em
-- assets/css/icons.css ("terminal", "book"), mostrado no lugar do emoji.
-- Não tem campo na tela nem entra no create/update da Edge Function: é
-- gravado direto no banco a pedido do dono (LIFEOS.md, "Ícones de
-- projeto"). A Edge Function e o MCP só o devolvem. Nulo = usa o emoji.
--
-- As três colunas são opcionais: as linhas que já existem ficam com nulo.
-- ════════════════════════════════════════════════════════════════════════

alter table public.lifeos_projetos
  add column if not exists cor       text,
  add column if not exists descricao text,
  add column if not exists icone     text;
