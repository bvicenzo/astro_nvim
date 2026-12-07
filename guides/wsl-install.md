# Instalando no Windows com WSL (Ubuntu)

Passo a passo para rodar este config do AstroNvim dentro do WSL, instalando as ferramentas com o [mise](https://mise.jdx.dev).

**Por que o mise:** o AstroNvim v7 exige o **Neovim 0.12 ou mais novo**, e o `apt` do Ubuntu traz uma versão bem mais antiga.
O mise baixa binários prontos para a sua pasta de usuário (sem `sudo`) e também instala o Node, o Python e o Ruby que o Mason usa para instalar LSPs e ferramentas.

Seu Vim antigo continua funcionando: o Neovim não lê `~/.vimrc` nem `~/.vim`. Dá para usar os dois enquanto se acostuma.

---

## Tem o Claude Code? Deixe ele fazer

> Se você é o Claude Code seguindo este guia, pule esta seção.

Abra o Claude Code no terminal do Ubuntu (WSL) e cole o prompt abaixo. Ele clona o config, segue este guia e te pede o que só você pode fazer (senha do `sudo`, coisas no Windows).

````markdown
Quero instalar o Neovim com o config do AstroNvim de um amigo: https://github.com/bvicenzo/astro_nvim
Estou no Windows, dentro do WSL. Faça o que puder por mim e explique cada passo em português, de forma simples.

1. **Diagnóstico (só leitura, não mude nada ainda):**
   - É WSL 2? Qual a versão do Ubuntu (`lsb_release -d`)?
   - Qual shell eu uso (`echo $SHELL`) e qual é o arquivo de inicialização dele (bash → `~/.bashrc`, zsh → `~/.zshrc`, fish → `~/.config/fish/config.fish`)?
   - O `git` e o `mise` estão instalados? Já existe algum Neovim (`which -a nvim`)?
   - Existem `~/.config/nvim`, `~/.local/share/nvim`, `~/.local/state/nvim` ou `~/.cache/nvim`?
   Me mostre um resumo e espere eu confirmar antes de seguir.

   O passo 1 do guia (Nerd Font e Windows Terminal) é feito no Windows: me explique o que fazer, mas não espere por isso para seguir.

2. **Me pergunte quais linguagens eu uso** (ex.: Ruby/Rails, JavaScript/TypeScript, Python, Go). Isso define o passo 7 do guia.

3. **Clone o config:** se algum daqueles diretórios do nvim existir, me pergunte antes e renomeie para `.bak`. Não mexa em `~/.vimrc` nem em `~/.vim`. Depois clone o repositório em `~/.config/nvim`.

4. **Siga o guia** `~/.config/nvim/guides/wsl-install.md` a partir do passo 3 (os passos 1 e 2 já foram cobertos acima). Regras:
   - Comandos com `sudo`: não rode você mesmo. Me diga o comando exato para eu digitar aqui com `!` na frente (ex.: `! sudo apt update`) e espere eu avisar que terminou.
   - Tudo que o guia acrescenta ao `~/.bashrc` (ativação do mise, PATH, aliases): adapte para o meu shell. Antes de acrescentar uma linha, confira se ela já existe.
   - Depois de instalar o mise, o shell desta sessão não vai enxergá-lo. Chame as ferramentas com `~/.local/bin/mise exec -- <comando>`.
   - No passo 7, instale só as linguagens que eu escolhi. Pergunte antes de seguir as dicas opcionais do passo 9.

5. **No passo 8, faça a primeira instalação sem abrir o editor**, usando os comandos *headless* do guia, e me resuma só os `ERROR` do `checkhealth`.

6. **Fechamento:** me diga o que ainda falta eu fazer à mão (fonte no Windows Terminal, `:Copilot auth` se eu quiser o Copilot, fechar e reabrir o terminal) e me indique o `~/.config/nvim/guides/vim-migration.md` para aprender os atalhos.
````

Prefere fazer à mão? Siga os passos abaixo.

---

## 1. No Windows

1. **WSL 2 com Ubuntu 22.04 ou mais novo.** Para conferir, rode no terminal do Ubuntu:

   ```bash
   lsb_release -d
   ```

2. **Windows Terminal** (já vem no Windows 11; no 10, instale pela Microsoft Store).
3. **Uma Nerd Font**, para os ícones aparecerem. Sugestão: *JetBrainsMono Nerd Font*.
   - Baixe em <https://www.nerdfonts.com/font-downloads>, descompacte, selecione os `.ttf`, clique com o botão direito e escolha **Instalar para todos os usuários**.
   - No Windows Terminal: **Configurações → perfil Ubuntu → Aparência → Tipo de fonte** e escolha `JetBrainsMono Nerd Font`.

A fonte é instalada no Windows, não no Ubuntu: quem desenha os caracteres é o Windows Terminal.

---

## 2. Baixar este config

O Ubuntu já vem com o `git`. Se `git --version` não funcionar, rode `sudo apt install -y git` antes.

Se você já tiver algum `~/.config/nvim`, faça backup (se não tiver, o `mv` só reclama e pode ignorar):

```bash
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

Clone o repositório:

```bash
git clone https://github.com/bvicenzo/astro_nvim ~/.config/nvim
```

Para receber as atualizações depois: `cd ~/.config/nvim && git pull`.
Seus ajustes pessoais ficam no `lua/plugins/local.lua` (passo 7), que fica fora do git e nunca conflita com o `git pull`.

---

## 3. Pacotes do sistema

```bash
sudo apt update
sudo apt install -y curl unzip tar gzip build-essential libxml2-utils
```

| Pacote | Para quê |
|--------|----------|
| `curl`, `unzip`, `tar`, `gzip` | O Mason e o mise baixam e descompactam ferramentas |
| `build-essential` | Compilador C, usado pelo Treesitter para compilar os parsers de cada linguagem |
| `libxml2-utils` | Traz o `xmllint`, usado pelo atalho `,xt` (formatar XML) |

---

## 4. Instalar o mise

```bash
curl https://mise.run | sh
echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
```

Feche e abra o terminal de novo. Confira:

```bash
mise doctor
```

> Usa zsh? Troque a segunda linha por
> `echo 'eval "$(~/.local/bin/mise activate zsh)"' >> ~/.zshrc`.

---

## 5. Instalar o Neovim e as ferramentas com o mise

```bash
mise use -g neovim@latest ripgrep fd lazygit tree-sitter node@lts python@3.12
```

| Ferramenta | Para quê |
|------------|----------|
| `neovim` | O editor (precisa ser 0.12+) |
| `ripgrep` | Busca de texto no projeto (`,fw`) |
| `fd` | Busca de arquivos mais rápida (`,ff`, `,pp`) |
| `lazygit` | Interface do git (`,gg`) |
| `tree-sitter` | CLI usada para instalar os parsers do Treesitter |
| `node` | O Mason instala vários LSPs via npm; o Copilot também precisa dele |
| `python` | O Mason instala algumas ferramentas via pip (ex.: `debugpy`) |

Confira:

```bash
nvim --version   # primeira linha deve mostrar NVIM v0.12.x ou maior
```

O `-g` grava as versões em `~/.config/mise/config.toml`, valendo para todas as pastas.
Para atualizar tudo no futuro: `mise upgrade`.

---

## 6. Área de transferência (copiar e colar com o Windows)

O Neovim, dentro do WSL, usa o `win32yank.exe` para falar com a área de transferência do Windows. Instale assim:

```bash
mkdir -p ~/.local/bin
curl -sLo /tmp/win32yank.zip https://github.com/equalsraf/win32yank/releases/latest/download/win32yank-x64.zip
unzip -p /tmp/win32yank.zip win32yank.exe > ~/.local/bin/win32yank.exe
chmod +x ~/.local/bin/win32yank.exe
rm /tmp/win32yank.zip
```

Se `which win32yank.exe` não encontrar nada, coloque `~/.local/bin` no PATH e reabra o terminal:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
```

---

## 7. Linguagens: LSP, formatador e linter

Cada linguagem precisa de duas coisas:

1. **O runtime da linguagem**, instalado pelo mise (o Ruby para Ruby, o Go para Go…). O LSP roda em cima dele.
2. **Um pack do [AstroCommunity](https://github.com/AstroNvim/astrocommunity/tree/main/lua/astrocommunity/pack)**, que instala e configura de uma vez o LSP (autocomplete, ir para definição, renomear), o formatador, o linter, o parser do Treesitter e, quando existe, o debugger.

Lua e Dart já vêm ativados neste config.

### Escolha as suas

| Linguagem | Runtime (mise) | Pack |
|-----------|----------------|------|
| Ruby / Rails | `mise use -g ruby@3.4` (veja abaixo) | `astrocommunity.pack.ruby` |
| JavaScript / TypeScript | Node, já instalado | `astrocommunity.pack.typescript` |
| HTML / CSS | Node, já instalado | `astrocommunity.pack.html-css` |
| JSON | Node, já instalado | `astrocommunity.pack.json` |
| YAML | Node, já instalado | `astrocommunity.pack.yaml` |
| Markdown | — | `astrocommunity.pack.markdown` |
| Bash | Node, já instalado | `astrocommunity.pack.bash` |
| Docker | Node, já instalado | `astrocommunity.pack.docker` |
| Python | Python, já instalado | `astrocommunity.pack.python` |
| Go | `mise use -g go` | `astrocommunity.pack.go` |
| Rust | `mise use -g rust` | `astrocommunity.pack.rust` |

Outras linguagens: veja a lista completa de packs no link acima.

### Ruby

O mise compila o Ruby, então ele precisa destas bibliotecas antes:

```bash
sudo apt install -y libssl-dev libyaml-dev zlib1g-dev libffi-dev libreadline-dev
mise use -g ruby@3.4
```

Para o mise respeitar o `.ruby-version` de cada projeto:

```bash
mise settings add idiomatic_version_file_enable_tools ruby
```

### Ative os packs

Crie o arquivo `~/.config/nvim/lua/plugins/local.lua` com os packs que você escolheu. Exemplo para Ruby e TypeScript:

```lua
-- Configurações só desta máquina. Este arquivo fica fora do git (veja o .gitignore).
---@type LazySpec
return {
  { import = "astrocommunity.pack.ruby" },
  { import = "astrocommunity.pack.typescript" },
}
```

Na próxima vez que o Neovim abrir, ele instala tudo sozinho.

### Uma ferramenta solta, sem pack

Para instalar só um LSP ou formatador, sem mexer em arquivo nenhum, use o Mason dentro do Neovim:

```vim
:Mason
```

Procure com `/`, posicione o cursor e aperte `i` para instalar. Todo LSP instalado pelo Mason é ativado sozinho.

---

## 8. Primeira abertura

```bash
nvim
```

Na primeira vez ele instala tudo sozinho, e isso leva alguns minutos:

1. O **lazy.nvim** baixa os plugins (aparece uma janela com o progresso).
2. O **Mason** instala LSPs e ferramentas em segundo plano. Para acompanhar: `:Mason`.
3. O **Treesitter** compila os parsers das linguagens.

Quando parar de aparecer notificação, feche (`:qa`) e abra o `nvim` de novo. Depois rode:

```vim
:checkhealth astronvim
```

Erros (`ERROR`) precisam de atenção. Avisos (`WARNING`) de coisas opcionais, como `gdu` e `btm`, podem ser ignorados.

### Sem abrir o editor (headless)

O mesmo, direto do terminal, útil para scripts e para o Claude Code:

```bash
nvim --headless "+Lazy! sync" +qa
nvim --headless "+MasonToolsInstallSync" +qa
nvim --headless "+checkhealth astronvim" "+w! /tmp/checkhealth.txt" +qa
grep -n "ERROR" /tmp/checkhealth.txt
```

### Copilot

Este config já vem com o GitHub Copilot. Na primeira vez ele avisa que não está autenticado:

- Tem conta no GitHub com Copilot (o plano Free serve)? Rode `:Copilot auth` e siga as instruções.
- Não quer usar? Pode ignorar o aviso.

---

## 9. Dicas para o WSL

- **Guarde os projetos dentro do Linux** (`~/projetos/...`), não em `/mnt/c/...`. Abrir arquivos do disco do Windows pelo WSL é muito mais lento, e o LSP e as buscas sofrem.
- Quando se sentir em casa, faça o `vim` abrir o Neovim e defina-o como editor padrão:

  ```bash
  echo 'alias vim=nvim' >> ~/.bashrc
  echo 'export EDITOR=nvim' >> ~/.bashrc
  ```

---

## Problemas comuns

| Sintoma | O que fazer |
|---------|-------------|
| Ícones aparecem como quadrados ou `?` | A Nerd Font não está instalada ou não foi escolhida no perfil do Ubuntu no Windows Terminal (passo 1) |
| `nvim: command not found` | O `mise activate` não está no arquivo de inicialização do shell, ou o terminal não foi reaberto (passo 4) |
| `AstroNvim requires Neovim >= 0.12` | Está abrindo um Neovim antigo do `apt`. Rode `which nvim`: deve apontar para algo dentro de `~/.local/share/mise`. Se não, `sudo apt remove neovim` |
| Erro ao compilar parser do Treesitter | Falta o `build-essential` (passo 3) ou o `tree-sitter` (passo 5). Confira com `:checkhealth nvim-treesitter` |
| Copiar/colar com o Windows não funciona | Confira `which win32yank.exe` (passo 6) e rode `:checkhealth vim.provider` |
| O LSP não liga num arquivo | Rode `:LspInfo`. Se o servidor não aparece, confira o pack no `local.lua` e o runtime da linguagem (`mise ls`) |
| Uma ferramenta do Mason falhou | Abra `:Mason`, posicione o cursor nela e aperte `i` para tentar de novo. Detalhes em `:MasonLog` |

---

Tudo pronto? Veja o **[guia de migração do Vim](vim-migration.md)** para achar os atalhos de sempre.
