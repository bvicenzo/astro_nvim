# Migrando do Vim (dotvim) para o AstroNvim

Guia para quem vem de um Vim configurado com coc.nvim, ALE, NERDTree e fzf e quer achar aqui os atalhos de sempre.

O **leader é `,`** nos dois configs. Por isso `,xt` significa: aperte vírgula, depois `x`, depois `t`.
O **localleader é `<Space>`**, usado nos atalhos de listas que vieram do coc (`<Space>a`, `<Space>c`…).

> Dica: aperte `,` e espere meio segundo. O which-key mostra todos os atalhos que começam com vírgula.
> Para procurar um atalho por nome, use `,fk` (Find keymaps).

---

## Atalhos trazidos do dotvim

Funcionam igual ao Vim antigo.

| Atalho | O que faz |
|--------|-----------|
| `,bd` | Fecha o buffer atual (`:bw`) |
| `,l` | Volta para o último arquivo aberto (`:e#`). `,,` faz o mesmo |
| `,/` | Apaga o destaque da última busca. `,cs` faz o mesmo |
| `,jt` | Formata (indenta) o arquivo JSON inteiro |
| `,xt` | Formata (indenta) o arquivo XML inteiro (precisa do `xmllint`) |
| `,rdb` | Insere `require 'pry'; binding.pry` na linha de baixo e salva |
| `,c<Space>` | Comenta ou descomenta a linha; no modo visual, a seleção |
| `,nt` | Abre ou fecha o explorador de arquivos (neo-tree) |
| `,nf` | Mostra o arquivo atual no explorador de arquivos |
| `,rn` | Renomeia o símbolo sob o cursor em todo o projeto (LSP) |
| `,ac` | Mostra as ações do LSP para a linha (corrigir, extrair, importar…) |
| `,a` (visual) | Mostra as ações do LSP para o trecho selecionado |
| `,tg` | Esconde ou mostra os sinais do git na lateral |
| `,cu` | Copia para a área de transferência a URL do arquivo e da linha no GitHub |
| `,sc` | Mostra o commit que alterou a linha atual (autor, data, mensagem e diff) |
| `,be` | Lista os buffers abertos |
| `,pp` | Busca arquivos do projeto (antes era `,p`) |
| `gd` | Vai para a definição do símbolo |
| `gy` | Vai para a definição do tipo |
| `K` | Mostra a documentação do símbolo sob o cursor |
| `af` / `if` | Text object de função: `daf` apaga a função, `vif` seleciona o corpo |
| `ac` / `ic` | Text object de classe |

### Listas (antigo `CocList`)

| Atalho | O que faz | Antes |
|--------|-----------|-------|
| `<Space>a` | Lista os diagnósticos (erros e avisos) | `CocList diagnostics` |
| `<Space>e` | Abre o Mason, onde se instalam LSPs e ferramentas | `CocList extensions` |
| `<Space>c` | Lista os comandos | `CocList commands` |
| `<Space>o` | Lista os símbolos (classes, métodos) do arquivo atual | `CocList outline` |
| `<Space>s` | Busca símbolos no projeto inteiro | `CocList symbols` |
| `<Space>j` / `<Space>k` | Vai para o próximo/anterior item da quickfix | `CocNext` / `CocPrev` |
| `<Space>p` | Reabre a última lista/busca | `CocListResume` |
| `<Space>y` | Lista os registradores (o que foi copiado ou apagado recentemente) | `coc-yank` |

### Comandos

| Comando | O que faz |
|---------|-----------|
| `:Format` | Formata o arquivo com o LSP (o mesmo que `,lf`) |
| `:OR` | Organiza os imports do arquivo |

---

## Atalhos que mudaram de tecla

Nestes casos o AstroNvim já usava a tecla antiga para outra coisa. Escolhemos manter o comportamento do Astro e mover o atalho antigo.

| Antes | Agora | O que faz | Por que mudou |
|-------|-------|-----------|---------------|
| `,gp` | `,gP` | `git push` (o resultado aparece numa notificação) | `,gp` mostra o que mudou no trecho do cursor |
| `,dc` | `,gD` | Abre numa janela o `git diff --cached`, ou seja, o que vai entrar no commit | `,dc` inicia o debugger |
| `,of` | `,go` | Abre o arquivo e a linha atual no GitHub | `,o` foca o explorador; o Astro já tinha `,go` |
| `,qf` | `,la` | Aplica uma correção do LSP na linha | `,q` fecha a janela; `,la` lista as correções |
| `,f` | `,lf` | Formata o código | `,f` é o início de todas as buscas (`,ff`, `,fw`…) |
| `,p` | `,pp` ou `,ff` | Busca arquivos do projeto | `,p` é o início do grupo de plugins |
| `,r` | `,nf` | Mostra o arquivo atual no explorador | `,r` é o início de `,rn` e `,rdb` |
| `[g` / `]g` | `[d` / `]d` | Vai para o diagnóstico anterior/próximo (`[e`/`]e` só erros, `[w`/`]w` só avisos) | `[g`/`]g` navegam entre trechos alterados no git |
| `<C-k>` / `<C-j>` | `[d` / `]d` | Vai para o erro anterior/próximo (antes era o ALE) | `<C-j>`/`<C-k>` movem entre janelas divididas |
| `gi` | `gI` | Vai para a implementação | `gi` é nativo: volta a digitar onde você parou |
| `gr` | `grr` ou `,lR` | Lista onde o símbolo é usado | O nvim usa `gr` como início de `grr`, `grn`, `gra` |
| `<C-s>` | — | Seleção que cresce (palavra, depois expressão, depois bloco) | `<C-s>` salva o arquivo |

---

## Atalhos do AstroNvim que convém conhecer

| Atalho | O que faz |
|--------|-----------|
| `,ff` | Busca arquivos |
| `,fw` | Busca texto no projeto (grep) |
| `,fb` | Lista buffers |
| `,c` | Fecha o buffer (espera meio segundo, porque `,cs`, `,cu` e `,c<Space>` começam com `,c`) |
| `,e` | Abre ou fecha o explorador de arquivos |
| `,gg` | Abre o lazygit |
| `,gp` | Mostra o que mudou no trecho do cursor |
| `,gl` | Mostra o blame da linha |
| `]g` / `[g` | Próximo/anterior trecho alterado no git |
| `<C-h/j/k/l>` | Move entre janelas divididas |
| `,w` | Salva |
| `,q` | Fecha a janela |

---

## Plugins antigos e seus equivalentes

| No dotvim | No AstroNvim |
|-----------|--------------|
| coc.nvim (LSP) | LSP nativo do Neovim + Mason (`<Space>e`) |
| coc.nvim (autocomplete) | blink.cmp (`<Tab>`, `<S-Tab>`, `<CR>`, `<C-Space>`) |
| ALE | Diagnósticos nativos do Neovim + none-ls |
| NERDTree | neo-tree (`,e`, `,nt`, `,nf`) |
| fzf / fzf-preview | snacks.picker (`,f…`) |
| tcomment | Comentário nativo do Neovim (`gc`, `gcc`, `,/` no visual, `,c<Space>`) |
| coc-git / vim-fugitive | gitsigns, lazygit (`,gg`) e snacks.gitbrowse (`,go`, `,cu`) |
| delimitMate | nvim-autopairs |
| vim-airline | heirline (statusline do AstroNvim) |
| vim-matchup, splitjoin, vim-rails, vim-ruby-refactoring | Os mesmos plugins (`lua/plugins/`) |

Não foram trazidos (não há plugin equivalente instalado): **vim-surround** (`cs`, `ds`, `ys`), **vim-multiple-cursors** (`<C-n>`), **vim-fugitive** (`:Git`), **coc-yank** (histórico de yank e `,yc`), **emmet-vim** e **ruby-memoize**.

---

## Onde os atalhos ficam

- `lua/plugins/mappings.lua`: quase todos os atalhos deste guia. Os de LSP ficam na parte do `AstroNvim/astrolsp` e só existem nos buffers em que um LSP está ativo.
- `lua/user/options.lua`: `,pp`, `,be` e `,rs` (no visual, troca as strings `'foo'` por símbolos `:foo`).

### Como acrescentar um atalho

Em `lua/plugins/mappings.lua`, dentro de `mappings`, escolha o modo (`n` normal, `x` visual) e acrescente uma linha:

```lua
n = {
  ["<Leader>xy"] = { "<cmd>AlgumComando<cr>", desc = "O que o atalho faz" },
  ["<Leader>xz"] = { function() print "oi" end, desc = "Atalho com função Lua" },
},
```

Antes, confira com `,fk` se a tecla já está em uso.
