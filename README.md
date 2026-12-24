# Meu Linux

Tudo o que instalei, configurei e consertei depois que troquei o Windows 10 pelo **Linux Mint 22.3 Cinnamon** (out/2026), num PC com Xeon de X99.
Serve de guia caso eu formate ou troque de PC, e de diário dos problemas que já resolvi.

---

## 🖥️ Meu hardware (e o que aprendi sobre ele)

| Peça | Observação |
|---|---|
| Xeon E5-2620 v3 · Huananzhi X99-8M-F · 16 GB RAM | Nome do PC: `arruadev`. Ajustado para desempenho máximo (ver [Desempenho](#-desempenho)). |
| SSD Kingston A400 240 GB | O Linux foi instalado num **notebook** e o SSD veio para este PC. No Linux isso funciona normal (ele detecta o hardware a cada boot); só sobraram pacotes de notebook, já removidos. |
| **GeForce RTX 2060 6 GB** (Gigabyte) | Entrou em 04/11/2026 no lugar da GT 420. Driver `nvidia-driver-595-open`, instalado pelo Gerenciador de drivers (ver [Problemas resolvidos](#-problemas-que-já-resolvi)). Tem 4 saídas, por causa do terceiro monitor. Apps Flatpak precisam do pacote da NVIDIA na mesma versão do driver (`org.freedesktop.Platform.GL.nvidia-595-99-02`); depois de atualizar o driver, rodar `flatpak update`. |
| Monitores | HDMI-0 1920x1080 (principal) + DP-4 1440x900 |
| Som | Caixa de som = placa **C-Media CMI8738** (PCI). Precisa do parâmetro de boot `iommu=pt` (ver [Problemas resolvidos](#-problemas-que-já-resolvi)). O som **onboard Realtek não funciona** no Linux (defeito da placa-mãe, não adianta insistir). Headset HyperX Cloud Stinger Core 7.1 USB. A webcam tem microfone. |

---

## 🚀 Reinstalando do zero: ordem dos passos

1. **Instalar o Linux Mint** (Cinnamon) e rodar as atualizações:
   ```bash
   sudo apt update && sudo apt upgrade
   ```
2. **Instalar o Google Chrome**: baixar o `.deb` em google.com/chrome e abrir com dois cliques.
3. **Trazer esta pasta** de volta:
   ```bash
   git clone https://github.com/arrualuiz/linux-setup.git ~/dev/Meu PC/linux-setup
   ```
4. **Programas que precisam de senha** (VS Code, Sublime, Git, GitHub CLI, Docker, DBeaver, Java 21, qBittorrent):
   ```bash
   sudo bash "$HOME/dev/Meu PC/linux-setup/instalar-dev.sh"
   ```
5. **Programas que não precisam de senha** (Postman, Flameshot, NormCap, CopyQ, Smile, Spotify, Node, Jupyter, JetBrains Toolbox, Paseo, config do Git):
   ```bash
   bash "$HOME/dev/Meu PC/linux-setup/instalar-usuario.sh"
   ```
6. **Ajustes do sistema** (parâmetros de boot, nome do PC, zram, remoção de sobras de notebook):
   ```bash
   sudo bash "$HOME/dev/Meu PC/linux-setup/ajustar-sistema.sh"
   ```
7. **Passos manuais** (ver a seção abaixo).
8. **Aplicar as configurações** (barras de tarefas, atalhos, ícones, lançadores, energia):
   ```bash
   bash "$HOME/dev/Meu PC/linux-setup/aplicar-configuracoes.sh"
   ```
9. **Reiniciar o PC.** O grupo do Docker, o nome do PC e os parâmetros de boot só passam a valer depois de reiniciar.

---

## ✋ Passos manuais (não dá pra automatizar)

- **GitHub CLI:** rodar `gh auth login` num **terminal normal**, porque ele é interativo. Escolher GitHub.com → HTTPS → login pelo navegador. Conta: `arrualuiz`.
- **JetBrains Toolbox:** abrir e instalar **IntelliJ**, **PyCharm** e **Android Studio**. Depois fixar eles na barra (botão direito → fixar).
- **Chromes, um por conta:** cada conta do Google tem o próprio Chrome, com botão, ícone e nome próprios na barra. Abrir cada um pelo ícone e entrar com a conta dele:
  - **Chrome Arrua** (`~/.config/google-chrome`, o Chrome normal): `luizarrua16@gmail.com`.
  - **Chrome PUC** (`~/.config/chrome-puc`, ou **Ctrl+Alt+P**): **`dev.luizarrua@gmail.com`**.
  - **Chrome UFPR** (`~/.config/chrome-ufpr`): a conta `oluizarrua`.
  - **Chrome Contas** (`~/.config/chrome-contas`): a conta `arrualuiz`. Ícone roxo.
  - **Chrome Estudos** (`~/.config/chrome-oarrualuiz`, atalho `chrome-oarrualuiz.desktop`): a conta `oarrualuiz@gmail.com`, desde 01/12/2026. Ícone laranja. Cada Chrome tem uma cor só dele: azul Arrua, vinho PUC, verde UFPR, roxo Contas, laranja Estudos.
  - Não adicionar perfis novos dentro de um Chrome (o "Adicionar perfil" do Chrome): eles caem no mesmo botão. Para outra conta, criar outro Chrome separado, como está em [Problemas que já resolvi](#-problemas-que-já-resolvi).
- **Google Agenda:** bloquear as notificações no Chrome Pessoal em `chrome://settings/content/notifications`.
- **Driver da NVIDIA:** abrir o Gerenciador de drivers, escolher o `nvidia-driver-*-open` recomendado, aplicar e reiniciar. Se a tela travar no meio, ver [Problemas que já resolvi](#-problemas-que-já-resolvi).
- **Spotify:** abrir pelo menu e entrar com a minha conta.
- **Paseo** (instalado em 31/10/2026): é o app que eu uso para o Claude Code, no PC e no celular. Ele usa o `claude` que já está instalado e logado, então instalar o Claude Code antes. Fica em `~/.local/opt/paseo/`, com as configurações em `~/.paseo/`, e se atualiza sozinho. Para usar no celular: instalar o app ([Android](https://play.google.com/store/apps/details?id=sh.paseo), [iPhone](https://apps.apple.com/app/paseo-pocket-engineer/id6758887924)) e, no PC, ir em Configurações → o PC → **Pair Device** e ler o QR code com o celular.
- **Meus repositórios:** clonar todos de volta:
  ```bash
  mkdir -p ~/dev/projetos && cd ~/dev/projetos
  gh repo list arrualuiz --limit 300 --json name --jq '.[].name' | xargs -I{} gh repo clone arrualuiz/{}
  ```

---

## ⌨️ Atalhos que configurei (iguais ao Windows)

| Atalho | O que faz | App |
|---|---|---|
| **Print** | Captura de tela (seleciona área, copia/salva/desenha) | Flameshot |
| **Shift + Print** | Copia o **texto** da tela (OCR, pt + en) | NormCap |
| **Super + V** | Histórico da área de transferência | CopyQ |
| **Super + .** | Emojis (fecha sozinho se clicar fora; apertar de novo fecha) | Smile via `smile-auto-fechar` |
| **Super + Tab** | Todas as janelas e espaços de trabalho | Expo (do Cinnamon) |
| **Ctrl + Alt + ↓** | Todas as janelas do espaço atual | Scale (do Cinnamon) |
| **Ctrl + Alt + ← / →** | Troca de espaço de trabalho | Cinnamon |
| **Ctrl + Alt + P** | Abre o Chrome da PUC | — |
| **Super + Shift + P** | Menu do Pomodoro | Pomodoro (applet) |
| **Super + Ctrl + V** | Troca a saída de som entre o fone e a caixa (igual ao Windows 11) | Saída de som (applet meu) |
| **Super + Shift + S** | Abre o menu do volume do monitor onde estou | Som (do Cinnamon) |
| **Super + N** | Abre a lista de notificações | Notificações (applet meu) |
| **Super + Ctrl + N** | Liga/desliga o Não perturbe (também: clique do meio no sino) | Notificações (applet meu) |
| **Super + Shift + C** | Limpa todas as notificações | Notificações (applet meu) |
| **Teclas de mídia** (tocar/pausar, parar, próxima, anterior) | Vão pro player que está tocando; com tudo pausado, pro último que controlei | `teclas-de-midia` |

---

## 🎨 Aparência e barra de tarefas

- **Tema Mint-Y-Dark-Teal, ícones Yaru escuros e cursor Bibata**, com os efeitos visuais ligados (desde a RTX 2060; na época da GT 420 ficavam desligados). Tudo isso, mais a repetição do teclado, as notificações embaixo por 4 s e a área de trabalho com a lixeira e sem o ícone do computador, fica em `configs/cinnamon/aparencia.dconf`.
- **Duas barras, uma por monitor**, no estilo Windows 10:
  - Monitor 1: menu + apps fixados + setinha ^ + rede + saída de som 🎧/🔊 + volume + relógio (duas linhas).
  - Monitor 2: menu + só as janelas abertas nele + saída de som 🎧/🔊 + volume + relógio.
  - Applet "grouped-window-list" (instância 16 no painel 1, 17 no painel 2), altura 46, ícones 36.
  - Ícones da bandeja (rede, som etc.) do mesmo tamanho nas duas barras: o monitor 2 estava com eles maiores (28 em vez de 17). Fica em `panel-zone-symbolic-icon-sizes`, no `paineis.txt`.
  - **Cada janela tem seu botão** (sem agrupar), mostrando o título da janela.
- **Ícones da área de trabalho** nos dois monitores (desde 16/11, pra eu pôr os atalhos dos sites no segundo), **livres pra arrastar** nos dois ("Organizar automaticamente" desligado, mas encaixando na grade). Fica em `~/.config/nemo/desktop-metadata`. Pra ligar/desligar na mão: botão direito na área de trabalho.
- **Explorador (Nemo) com lista de pastas e de arquivos recentes.** Na barra lateral, os **Marcadores** têm as pastas que eu mais uso (Projetos, Rascunhos e anotações, Site do casamento, Site do STIGPR, Faculdade com os arquivos e com os atalhos, Financeiro), e o **Recentes** guarda 30 dias em vez de 7 (`recent-files-max-age`). Os marcadores ficam em `~/.config/gtk-3.0/bookmarks`, e o `aplicar-configuracoes.sh` só acrescenta os que faltam. Pra pôr outra pasta: entrar nela e Ctrl+D. **F3** divide a janela em duas, uma metade numa pasta e a outra no Recentes. O Recentes só mostra arquivo aberto pelo sistema (duplo clique no Nemo, LibreOffice, visualizador de imagens), quase nunca o que eu abro de dentro do VS Code.
- **Google Drive no explorador.** O Google não faz o app do Drive para Linux. Vai pelo **Contas on-line** do Mint (`gnome-online-accounts-gtk` + `gvfs-backends`, os dois já vêm instalados): Google → login → "Arquivos" ligado. O Drive aparece na barra lateral com o e-mail da conta (Meu Drive e Compartilhado comigo) e eu pus um marcador "Google Drive" apontando pro Meu Drive. Não sincroniza: abre e salva direto na nuvem, então sem internet não abre e pasta grande fica lenta. Pra cópia de verdade no PC, o caminho é o rclone. O acesso pode ser cortado a qualquer hora em myaccount.google.com/permissions (o app aparece como "GNOME").
- **Correção da barra (Cinnamon 6.x):** havia um bug em que app fixado, ao abrir, aparecia só como ícone com o traço azul, sem o nome. Corrigi numa cópia do applet em `~/.local/share/cinnamon/applets/grouped-window-list@cinnamon.org/` (que tem prioridade sobre a do sistema). A mudança está em `configs/cinnamon/correcao-barra/appGroup.patch`. Para reaplicar: copiar `/usr/share/cinnamon/applets/grouped-window-list@cinnamon.org` para essa pasta, aplicar o patch e **reiniciar o Cinnamon** (Ctrl+Alt+Esc), porque só recarregar o applet não basta. ⚠️ Essa cópia não recebe as atualizações do Cinnamon. Se a barra der problema depois de uma atualização, apagar a pasta e reiniciar o Cinnamon.
- **Pomodoro** (fica escondido na setinha ^, ver abaixo; applet "Cronômetro Pomodoro", `pomodoro@gregfreeman.org`, da loja do Cinnamon). Mostra `ciclos feitos · tempo que falta`. Clicar abre o menu: a chave liga/pausa, e dá pra zerar ou pular pra próxima etapa. Padrão: 25 min de foco, 5 de pausa e 15 de pausa longa a cada 4 ciclos (mudar em botão direito → Configurar). O som de aviso precisa do `sox` (já está no `instalar-dev.sh`). Sem ele, só aparece a janelinha de aviso.
- **Setinha ^ do lado do relógio (igual ao Windows):** esconde os ícones que ficam à esquerda dela (CopyQ/tesourinha, JetBrains Toolbox, atualizações, HD/SSD conectado e o Pomodoro). Clicar na setinha mostra, clicar de novo esconde. Ficam sempre à vista só rede, saída de som, volume, relógio e o sino das notificações. É o applet "Hideable applets" (`hideable-applets@cardsurf`, da loja do Cinnamon), no modo "Alternar visibilidade", lado "Esquerda". Ele lembra o que está escondido em `~/.local/share/cinnamon/applets/hideable-applets@cardsurf/values/last_values.csv` (cópia em `configs/cinnamon/setinha/`). O Pomodoro continua contando escondido, e o **Super + Shift + P** abre o menu dele normalmente.
  - Pra esconder outro applet: Configurações do sistema → Applets (ou botão direito na barra → "Modo de edição") e arrastar o applet pra esquerda da setinha. O que fica à direita dela não é escondido.
  - ⚠️ Não usar a opção "Restore as hidden" desse applet: com ela, a setinha mostra e esconde na mesma hora (e recarregar o applet com ela ligada travou num loop).
  - Se um HD/pendrive for montado com a setinha fechada, o ícone dele aparece sozinho (o próprio applet de unidades se mostra) e some quando a unidade é desmontada. Enquanto ele estiver à vista, a setinha inverte: mostra os outros e esconde ele.
- **Relógio em duas linhas, igual ao Windows** (hora em cima, data `12/10/2026` embaixo), nos dois monitores. Applet calendário, instâncias 13 (monitor 1) e 20 (monitor 2), com formato personalizado `%H:%M%n%d/%m/%Y` (`%n` quebra a linha). Passando o mouse aparece a data por extenso. Arquivos em `configs/cinnamon/relogio/`. Pra mudar: botão direito no relógio → Configurar.
- **Trocar fone ↔ caixa com um clique (19/10/2026):** o ícone 🎧/🔊 do lado do volume mostra por onde o som está saindo. Clicar troca entre o "Fone HyperX" e a "Caixa de som", e o que está tocando muda junto (o PipeWire leva os apps pra nova saída padrão). Também dá pra trocar com **Super + Ctrl + V**. O botão direito lista todas as saídas (inclusive o monitor) e tem atalho pras Configurações de som. Esse applet eu mesmo fiz (`saida-de-som@arrualuiz`, em `configs/cinnamon/saida-de-som/`), porque o volume do Cinnamon só deixa trocar a saída escondido no botão direito → "Dispositivo de saída". Os nomes das saídas vêm de `configs/wireplumber/` e dá pra mudar em botão direito → Configurar.
- **Sino de notificações com Não perturbe (25/10/2026):** a ordem do canto direito agora é igual à do Windows: setinha ^, rede, saída de som, volume, relógio, **sino** e o mostrar área de trabalho. O sino fica sempre à vista; quando tem notificação ele fica amarelo e o número aparece numa bolinha vermelha (vermelho piscando se for urgente). O **Não perturbe** (clique do meio no sino, **Super + Ctrl + N** ou a chave dentro da lista) troca o ícone por um sino riscado: nada aparece na tela, mas tudo fica guardado e somando no sino. Esse applet eu mesmo fiz (`notificacoes@arrualuiz`, em `configs/cinnamon/notificacoes/`, baseado no `notifications@cinnamon.org`), porque o "Desativar notificações" das Configurações do Cinnamon **apaga** o que chega com ele ligado em vez de guardar. Ligar o Não perturbe também tira da tela o balão que estiver aberto (os urgentes só saem clicando). Ele troca uma função interna da bandeja do Cinnamon (`_showNotification`); se depois de uma atualização do Cinnamon as notificações pararem de aparecer ou de somar, é ali que mexer.
- **Sino: lidas e repetidas (12/11/2026):** o número vermelho conta só as **novas**. Abrir a lista (clique ou **Super + N**) marca tudo como lido: quando ela fecha (clicando fora), o número some e o sino volta ao normal, mas as notificações continuam lá até eu limpar. Tem que ser ao fechar: o Cinnamon abre o menu quando o botão do mouse desce, e se o número sumisse nessa hora o sino encolhia, o botão subia fora dele e a lista fechava sozinha. E notificação repetida não soma: 6 prints no Flameshot viram uma só, "Flameshot Info · 6×", com a hora do último. Repetida = mesmo app, mesmo título e mesmo texto; caminho de arquivo não conta, então "Captura salva como …/a.png" e "…/b.png" também se juntam.
- **Volume nas duas barras:** o applet de som do Cinnamon diz que só aceita uma cópia, então as Configurações → Applets não deixam pôr outra. Mas ele funciona com duas: coloquei a segunda (instância 23, no monitor 2) direto no `enabled-applets` (está no `paineis.txt`). As duas mostram o mesmo volume e dividem as mesmas configurações.
- **Atalhos de projeto (29/10/2026):** Casamento, Eleições, Financeiro, Meu site e STIGPR. Desde 16/11 eles ficam só no menu; na área de trabalho, quem faz isso são os "trabalhar (VS Code)" dos sites (ver os atalhos dos sites abaixo). Dois cliques abrem o VS Code na pasta do projeto e uma aba do Claude Code com a frase de retomar já escrita ("Vamos continuar o site do casamento. Lê os arquivos do projeto…"): é só conferir e apertar Enter, ou acrescentar o que eu quero fazer no dia. Se o projeto já estiver aberto, ele só vem pra frente. Do projeto fechado até a frase aparecer leva uns 10 segundos. Também aparecem no menu, buscando pelo nome.
  - Quem faz o trabalho é o `configs/bin/abrir-projeto PASTA "FRASE"`: abre a pasta com `code`, espera a janela aparecer (`wmctrl`), põe ela na frente e abre o link `vscode://anthropic.claude-code/open?prompt=FRASE`, que a extensão do Claude Code entende. O link cai na janela do VS Code que estiver na frente.
  - Projeto novo: copiar um `configs/aplicativos/projeto-*.desktop`, trocar o nome, a pasta e a frase, pôr na lista da `aplicar-configuracoes.sh` e rodar ela (ou copiar o arquivo pra `~/.local/share/applications/` e pra área de trabalho).
  - **Pastas "Últimos projetos" e "Faculdade"** na área de trabalho, com o mesmo tipo de atalho (ícone do VS Code). "Últimos projetos" tem todo repositório do `~/dev` com commit desde 01/09/2026 ou com arquivo sem commit, do mais recente pro mais antigo (28 em 29/10). "Faculdade" tem uma entrada por matéria do último período da PUCPR (as pastas `NN - Matéria` com o maior NN; o nome vem do título do `revisao-*.md`, senão da pasta; abre a pasta `pucpr/ads`, onde fica o `00 - Geral/instrucoes-revisao.md`), a da UFPR e os links "Arquivos PUCPR" e "Arquivos UFPR" (o antigo link "Faculdade" virou essa pasta). Quem monta as duas é o `configs/bin/pastas-de-projetos`. Rodar `pastas-de-projetos` de novo atualiza a lista; `pastas-de-projetos 2026-10-01` muda a data de corte.
  - **Atalhos dos sites (16/11/2026), soltos na área de trabalho** (eu arrumo no segundo monitor): dois por projeto, um que abre o site no navegador ("Casamento - site"; o STIGPR e o financeiro têm mais de um) e um "Casamento - trabalhar (VS Code)", igual aos de cima, os dois com o ícone do projeto. O arquivo é reescrito no lugar, então rodar de novo não tira o atalho da posição. A lista dos endereços fica no `SITES.md` do caderno (`rascunhos-e-anotacoes`, privado), e não aqui, porque este repositório é público e alguns endereços não são. Também é o `pastas-de-projetos` que monta, a partir da tabela "## Sites" daquele arquivo: site novo é uma linha nova lá e rodar `pastas-de-projetos`. Atalho que eu guardei numa pasta da área de trabalho ("Pasta Eleições") é reescrito lá, sem cópia solta. Atalho que eu fiz à mão (os do Futebol, o do Meus caminhos) não pode ter a linha `X-Sites=1`: com ela, o script tira o atalho por não estar na tabela.
  - Rodar o `abrir-projeto` de dentro de um terminal do VS Code não serve pra testar: o link vai pra janela daquele terminal. Testar pelo atalho mesmo.
- **Apps fixados no monitor 1:** Terminal, Chrome Arrua, Chrome PUC, Chrome UFPR, Chrome Contas, Chrome Estudos, Jupyter Lab, VS Code, IntelliJ, PyCharm, Android Studio, DBeaver.

---

## ⚡ Desempenho

| Ajuste | Onde | O que faz |
|---|---|---|
| `cpufreq.default_governor=performance` | boot (GRUB) | Processador sempre pronto na frequência máxima, sem esperar "acordar". |
| Menu do GRUB escondido, 3 s | `/etc/default/grub.d/99-inicio-rapido.cfg` | Entra sozinho no Mint. Pra escolher outra coisa (memtest, modo de recuperação), apertar **Esc** nesses 3 s. Antes o menu esperava pra sempre: em 12/11/2026 foram 51 s até eu apertar Enter, de 1min25 do boot inteiro. Depois de um travamento, o GRUB mostra o menu sozinho por 30 s. |
| `mitigations=off` | boot (GRUB) | Desliga as proteções contra falhas do tipo Spectre/Meltdown. Num Xeon v3 dá uns 5–15% a mais em compilação, Docker e disco. **Troca segurança por velocidade**: para voltar, tirar o parâmetro de `/etc/default/grub`, rodar `sudo update-grub` e reiniciar. |
| **zram** (8 GB, zstd, prioridade 100) | `/etc/systemd/zram-generator.conf` (pacote `systemd-zram-generator`) | Swap comprimida dentro da própria RAM (uns 3 pra 1), muito mais rápida que o `/swapfile` no SSD, que fica de reserva só pra quando o zram encher. Entrou em 12/11/2026: com o Chrome cheio de abas, o PC tinha gravado 4,3 GB no swap do SSD nos primeiros 25 min ligado, e é isso que trava ao voltar pra uma aba velha. |
| `vm.swappiness=180` e mais 3 | `/etc/sysctl.d/99-desempenho.conf` | Com o zram, usar swap é barato, então o sistema manda pra lá o que está parado e guarda RAM pro que estou usando (valores do ArchWiki pra zram; antes era `swappiness=10`, pensado pro swap no SSD). |
| Perfil de energia **desempenho** | `powerprofilesctl set performance` | Turbo mais agressivo. |
| Efeitos visuais (ligados desde a RTX 2060) | Cinnamon | Com placa de vídeo fraca, desligar em Configurações > Efeitos. |

Os cinco primeiros ficam em `ajustar-sistema.sh` e os dois últimos em `aplicar-configuracoes.sh`. Para conferir depois de reiniciar:
```bash
cat /proc/cmdline                                           # parâmetros de boot
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor   # performance
powerprofilesctl get                                        # performance
zramctl; swapon --show                                      # zram0 com prioridade 100, /swapfile com -1
```

### 🌡️ Placa de vídeo e temperatura

O Monitor do Sistema não mostra a placa de vídeo, então uso o **Resources** (`net.nokyan.Resources`, Flatpak), que aparece no menu como **Recursos**. Na aba GPU ficam os gráficos de uso, codificador e decodificador de vídeo, memória de vídeo e temperatura, além da frequência e do consumo. O processador também tem gráfico de temperatura. Os gráficos são só do momento: fechou o app, perdeu o histórico.

Quem guarda o histórico é o **`vigia-temperatura`**, um serviço do usuário que fica ligado direto e grava processador e placa a cada 30 s em `~/.local/share/vigia-temperatura/AAAA-MM.csv`.

| | Placa de vídeo | Processador | O que acontece |
|---|---|---|---|
| Atenção | 80 °C | 75 °C | Aviso na tela |
| **Pico** | **85 °C** | **82 °C** | Aviso crítico e alarme, porque em jogo de tela cheia o aviso pode não aparecer |

Só avisa de novo depois de esfriar 5 °C. Os limites ficam no começo de `configs/bin/vigia-temperatura`. Para desligar: `systemctl --user disable --now vigia-temperatura`.

### 🧹 Limpar o PC

Atalho **Limpar o PC** na área de trabalho (dois cliques), que roda o `limpar-pc.sh` num terminal. Criei em 05/12/2026, com o disco em 92%.

- **Apaga só o que se refaz sozinho:** o cache dos Chromes (páginas e imagens guardadas; as contas, senhas, favoritos, histórico e abas ficam em `~/.config` e não são tocados), o do pip, as miniaturas e o cache de shaders. Se tiver Chrome aberto, ele pede pra fechar ou pular.
- **Com a minha senha:** `apt clean` (instaladores baixados), `apt autoremove` (pacotes que sobraram; o kernel atual e o anterior ficam) e o log do sistema com mais de 4 semanas. Sem senha: os restos de Flatpak (como o pacote do driver antigo da NVIDIA).
- **No fim mostra:** quanto liberou, se tem atualização esperando, as temperaturas agora e a tendência dos últimos 7 dias contra os 7 anteriores (do histórico do `vigia-temperatura`).
- **Não mexe:** na lixeira (só mostra o tamanho), nos Downloads, nos projetos e no Playwright.

Se o atalho sumir, é um `.desktop` com `Exec=gnome-terminal --title="Limpar o PC" -- bash "$HOME/dev/Meu PC/linux-setup/limpar-pc.sh"` e ícone `edit-clear-all`.

### 💾 Sessão: reabrir tudo depois de desligar (17/12/2026)

O **`sessao`** (`configs/bin/sessao`) fotografa o que está aberto e reabre depois. Dois atalhos na área de trabalho:

- **Sessão - guardar antes de desligar** (`sessao guardar`): guarda as janelas do Chrome (e copia as sessões dele), as pastas abertas no VS Code, os textos do xed que não foram salvos e as conversas do Claude no terminal.
- **Sessão - voltar de onde parei** (`sessao voltar`): reabre tudo. `sessao voltar --ensaio` só mostra o que faria.
- **Timer `sessao-guardar`**: guarda sozinho a cada 10 minutos (`sessao guardar --auto`). Depois que o PC liga, o primeiro "guardar" separa o ponto de antes de desligar em `ponto-anterior.json`, e o primeiro "voltar" usa sempre esse.
- Tudo fica em `~/.local/share/sessao`, só neste PC. Os contêineres do Docker e os serviços voltam sozinhos.
- Testei reiniciando o PC de verdade em 17/12: voltaram 5 janelas do Chrome com 43 abas, 3 VS Code, o texto do xed e o terminal. **Problema conhecido:** as janelas do Chrome voltam sem estar maximizadas.

### 🔄 Reiniciar o Chrome travado (18/12/2026)

Dois atalhos na área de trabalho, os dois usando o `configs/bin/chrome-reiniciar`. Fiz depois que o Chrome travou com muita aba aberta.

- **Reiniciar Chrome Arrua** (`chrome-reiniciar`): fecha só o Chrome Arrua, que é o processo principal do `chrome` sem `--user-data-dir`. Os outros continuam abertos.
- **Reiniciar todos os Chromes** (`chrome-reiniciar --todos`): fecha todos os que estiverem abertos (Arrua, PUC, UFPR, Contas, Estudos) e reabre só esses.

Os dois:

1. rodam `sessao guardar`, que guarda uma cópia das abas;
2. anotam as opções com que cada Chrome estava aberto (`--user-data-dir`, `--class`…), sem os endereços (senão o PUC abriria o Teams duas vezes);
3. fecham o Chrome e, se ele não fechar em 15 segundos, forçam;
4. reabrem cada um com as mesmas opções e `--restore-last-session`. O Arrua volta sempre com a rolagem pela rodinha (`--enable-blink-features=MiddleClickAutoscroll`).

Se faltar alguma janela, **Ctrl+Shift+T** traz de volta.

### 🔔 Aviso no celular quando o PC liga

O **`avisa-pc-ligou`** é um serviço do usuário que manda uma notificação pelo app **ntfy** quando o PC liga e também quando acorda da suspensão, que é o mais comum aqui. O aviso diz a hora e quanto tempo ele ficou suspenso. Sem internet na hora, ele espera e manda depois, com a hora certa.

Para configurar (uma vez): instalar o ntfy no celular, rodar `avisa-pc-ligou --configurar` num terminal e assinar no app o tópico que aparecer. O tópico é a senha do aviso e fica em `~/.config/avisa-pc-ligou/topico`, fora do git. Testar: `avisa-pc-ligou --teste`. Ver o que ele fez: `journalctl --user -u avisa-pc-ligou`. Desligar: `systemctl --user disable --now avisa-pc-ligou`.

Só funciona no Linux: se o PC ligar no Windows, não avisa. E só avisa depois que o sistema entra, então o tempo parado no menu do GRUB não conta.

### 🎬 Vídeo

Na época da GT 420 o YouTube rodava todo no processador, e por isso a extensão **enhanced-h264ify** (Chrome Pessoal) bloqueia os formatos pesados (VP8, VP9, AV1) e os vídeos a 60 fps. Com a RTX 2060 a aceleração do Chrome voltou, mas a extensão continua lá. **Atenção:** vídeo gravado a 60 fps (futebol, jogo, muito canal novo) só tem 720p e 1080p a 60 fps, então com o "Block 60fps" marcado ele fica em **480p** no Chrome. Para ver em 1080p 60 fps, desmarcar essa opção nas configurações da extensão.

**Super + Y passa o vídeo do Chrome pro mpv (30/10/2026):** com o vídeo tocando no YouTube, Super + Y pausa o Chrome e abre o mesmo vídeo no mpv, do mesmo segundo, em até 1080p 60 fps. Nasceu na época da GT 420, quando o Chrome sem aceleração fazia tudo (decodificar, redimensionar, desenhar a página) no processador; no mpv o processador só decodifica e o `vo=xv` põe a imagem na tela. Com a RTX 2060 e o "Block 60fps" desmarcado ele deixa de ser necessário para a imagem, e sobra a vantagem de ver sem propaganda. Teste com o Chrome aberto: 30 s de 1080p60, em H.264 ou VP9, decodificados em ~24 s, ou seja, sobra. Sem vídeo tocando, ele abre o link do YouTube que estiver copiado.
  - Quem faz é o `configs/bin/youtube-no-mpv`: o Chrome mostra o vídeo que está tocando no controle de mídia do sistema (MPRIS), com título e posição, mas não com o link. O script procura esse título no histórico do Chrome (uma cópia do `History`, que fica travado) e manda o link pro mpv com `--start`. O formato escolhido está no `ytdl-format` do `configs/mpv/mpv.conf` (H.264 até 1080p; sem H.264, qualquer um menos AV1).
  - Quem baixa o vídeo é o `yt-dlp` que vem dentro do Flatpak do mpv. Quando o YouTube muda alguma coisa ele para de funcionar (aparece um aviso); `flatpak update` traz o novo.
  - No mpv não tem comentário nem recomendação, e também não tem propaganda.

Os filmes eu baixo com o **qBittorrent** (versão 4.6.3), instalado em 13/10/2026 com `sudo apt install qbittorrent`. Ele vem do repositório normal do Ubuntu 24.04 (*noble*), que é a base do Mint 22.3, então não precisou de repositório extra. No `instalar-dev.sh` ele já está junto dos outros programas.

Filmes do PC abrem no **mpv** (`io.mpv.Mpv`, Flatpak), não no Celluloid. A configuração (`configs/mpv/mpv.conf`) manda o processador decodificar (`hwdec=no`) e mostra a imagem com `vo=xv`, o caminho mais leve. Atalhos do mpv: **espaço** pausa, **duplo clique** ou **F** põe em tela cheia, **setas** voltam e avançam, **#** troca o áudio, **J** troca a legenda e **V** liga ou desliga a legenda.

---

## 🩺 Problemas que já resolvi

### Teclas de mídia pausando o Chrome em vez do Spotify (12/11/2026)
No teclado HyperX Alloy Core RGB, volume e mudo funcionavam, mas tocar/pausar, parar, próxima e anterior não faziam nada na música. As teclas chegavam certas (conferi com `xinput test-xi2 --root` no "Consumer Control" do teclado): o problema era o `csd-media-keys` do Cinnamon, que manda essas teclas sempre pro **primeiro player que abriu** (MPRIS) e fica nele até ele fechar. Era o Chrome, com uma aba de vídeo pausada, então o comando ia pra lá e o Spotify não obedecia.
  - Solução: as cinco teclas saíram dos atalhos de mídia do Cinnamon (`media-keys` vazios no `atalhos.dconf`) e viraram atalhos personalizados (custom6 a custom10) que chamam o `configs/bin/teclas-de-midia`. Ele escolhe o player que está tocando (se forem vários, o último que eu controlei) e, com tudo pausado, o último que controlei, que fica anotado em `~/.cache/teclas-de-midia/`. Volume e mudo continuam com o Cinnamon.
  - Pra ver quem recebe hoje: `dbus-monitor --session "interface='org.mpris.MediaPlayer2.Player'"` e apertar a tecla.

### PC travou no meio da instalação do driver da NVIDIA (04/11/2026)
- **Sintoma:** a tela congelou enquanto o Gerenciador de drivers instalava o `nvidia-driver-595-open`, e o PC reiniciou sem desligar direito. Depois disso o driver novo funcionava, mas a instalação tinha ficado pela metade: 46 pacotes de 32 bits sem configurar e a imagem de inicialização sem refazer.
- **Causa:** durante a instalação a RTX 2060 ainda roda no `nouveau`, e ele derrubou a tela (`gsp: mmu fault` e `Xorg: channel 5 killed!` em `journalctl -b -1 -k`). O PC continuou ligado por baixo, então a instalação andou mais 37 segundos e parou no `libc6:i386`.
- **Solução:** `sudo dpkg --configure -a` num terminal e reiniciar.
- **Como conferir:** `dpkg --audit` não mostra nada e `nvidia-smi` mostra a placa.

### Todas as contas do Chrome no mesmo botão da barra (28/10/2026)
- **Sintoma:** eu tinha 4 contas (Arrua, PUCPR, UFPR e Contas) como perfis dentro do mesmo Chrome. Todas as janelas ficavam com o mesmo ícone e iam para o botão do "Chrome Arrua", sem dar para saber qual era qual.
- **Causa:** no Linux, todas as janelas de um Chrome têm a mesma "classe" (`Google-chrome`), não importa o perfil. É pela classe que a barra decide o botão. O Chrome não tem opção para mudar a classe de um perfil só.
- **Solução:** um Chrome separado para cada conta, igual ao da PUC: cada um tem a própria pasta (`--user-data-dir=~/.config/chrome-<nome>`), a própria classe (`--class=Chrome<Nome>`) e um atalho em `configs/aplicativos/` com `StartupWMClass` igual à classe. O ícone com o nome escrito fica em `configs/icones/`. Para levar um perfil que já existe sem perder login, extensões e abas: fechar o Chrome com **Ctrl+Shift+Q** (fechar no X não basta, porque ele continua rodando em segundo plano), mover a pasta `~/.config/google-chrome/Profile N` para `~/.config/chrome-<nome>/Default` e copiar junto o `Local State`, deixando nele só esse perfil. É no `Local State` que fica a aceleração de vídeo desligada.
- **Para conferir:** `wmctrl -lx | grep -i chrome` mostra a classe de cada janela.

### Filme 1080p travando no Celluloid (13/10/2026)
- **Sintoma:** filme 1080p (H.264) engasgando no player padrão do Mint (Celluloid).
- **Não era falta de placa de vídeo:** o Xeon decodificou o mesmo filme a ~750 quadros por segundo, e o filme só precisa de 24.
- **Causa provável:** o Celluloid é um app GTK4. Com o `GSK_RENDERER=cairo` (que impede os travamentos da GT 420), cada quadro sai da placa de vídeo e é redesenhado pelo processador. Além disso, o `hwdec=yes` dele tenta usar o decodificador da GT 420, que não funciona no nouveau (`msvld: unable to load firmware data` no `journalctl -k`).
- **Solução:** mpv (Flatpak) com `vo=xv` e `hwdec=no`, como player padrão. Teste em tela cheia nos dois monitores: 0 quadros perdidos. Para voltar ao Celluloid: botão direito no vídeo → Abrir com → Celluloid → "definir como padrão".

### Chrome abrindo num botão separado do "Chrome Arrua" na barra (11/10/2026)
- **Sintoma:** clicava no "Chrome Arrua" fixado e a janela aparecia num botão novo do lado, em vez de ocupar o próprio atalho (no Windows 10 isso não acontecia).
- **Causa:** o sistema tem dois atalhos próprios do Chrome (`google-chrome.desktop` e `com.google.Chrome.desktop`) que também dizem "sou a janela `google-chrome`". O Cinnamon ligava as janelas a eles, não ao meu atalho.
- **Solução:** esconder os dois com cópias `Hidden=true` em `~/.local/share/applications/` e deixar o `chrome-pessoal.desktop` como navegador padrão. Depois reiniciar o Cinnamon (Ctrl+Alt+Esc).

### PC congelando inteiro, precisando reiniciar no botão (06/10/2026)
- **Sintoma:** a tela travava por completo e só voltava reiniciando. Aconteceu 2 vezes seguidas.
- **Causa:** o Chrome usa a placa de vídeo para desenhar as páginas. Com a GT 420 e o driver nouveau, ele manda comandos que a placa não aguenta, e ela trava. Como ela também desenha a tela toda, o PC inteiro congela. O log mostrava milhares de erros `nouveau ... gr: DATA_ERROR ... chrome[...]` e um `TRAP` logo antes de cada travamento.
- **Solução:** aceleração de hardware **desligada** nos dois Chromes (`chrome://settings/system` → "Usar aceleração gráfica quando disponível") e no VS Code (`"disable-hardware-acceleration": true` em `~/.vscode/argv.json`, que usa o mesmo motor do Chrome). O **Spotify** (instalado em 10/10) também usa esse motor, então fica igual: `ui.hardware_acceleration=false` em `~/.var/app/com.spotify.Client/config/spotify/prefs`, ou no app em Configurações → Compatibilidade. Tudo isso foi desfeito em 04/11/2026, quando a RTX 2060 entrou no lugar da GT 420. O **Paseo** (31/10) também usa esse motor: o lançador dele abre com `env PASEO_ELECTRON_FLAGS=--disable-gpu`, porque ele não aceita o `--disable-gpu` direto (dá `error: unknown option '--disable-gpu'` e não abre).
- **Como conferir se voltou a acontecer:**
  ```bash
  journalctl -b -1 -k | grep -c DATA_ERROR   # erros da placa no boot anterior
  ```

### Congelou de novo, agora com o Chrome já sem aceleração (07/10/2026)
- **Sintoma:** o PC travou inteiro entre 21:32 e 22:17. O log simplesmente para (não deu tempo de gravar o erro), e nem a tarefa automática das 22:17 rodou, ou seja, o sistema todo parou, não só a tela.
- **Suspeito principal:** o **Monitor do Sistema** (`gnome-system-monitor`). Ele é um app GTK4, que também desenha usando a placa de vídeo. Em 2 dias ele derrubou a GT 420 três vezes (`nouveau ... gr: TRAP ... gnome-system-mo[...]` e depois o app fecha sozinho). A última foi às 21:00, meia hora antes do travamento. Depois de um erro desses o driver nouveau pode ficar instável.
- **Solução:** `export GSK_RENDERER=cairo` no `~/.profile`, para os apps GTK4 desenharem sem a placa de vídeo. Vale a partir do próximo login. Desfeito em 04/11/2026, com a RTX 2060.
- **Como conferir:**
  ```bash
  echo $GSK_RENDERER                       # tem que mostrar: cairo
  journalctl -b -1 -k | grep -c 'gr: TRAP' # erros da placa no boot anterior
  ```

### Erros "DMAR" da placa de som (06/10/2026)
- **Sintoma:** milhares de linhas `DMAR: [DMA Read NO_PASID] Request device [07:00.0] ... PTE Read access is not set` no log (4.524 num boot só). Pode causar estalos ou cortes no som.
- **Causa:** o kernel liga a proteção de memória (IOMMU) no modo "Translated". A placa de som PCI antiga (C-Media) lê um pouquinho além do buffer dela, e a proteção bloqueia.
- **Solução:** parâmetro de boot `iommu=pt` (os dispositivos do próprio PC acessam a memória direto; a proteção continua disponível para máquinas virtuais).

### SSD veio de um notebook (06/10/2026)
- O PC continuava se chamando `notebook` e tinha pacotes de notebook instalados: applet de placa híbrida NVIDIA, leitor de digital, sensor de rotação, controle térmico de notebook (thermald), driver de vídeo Intel, gerenciador de modem 3G e o verificador do pendrive de instalação (`casper-md5check`, que aparecia como "falhou").
- **Solução:** `ajustar-sistema.sh` troca o nome para `arruadev` e remove essas sobras.

### Barra de tarefas sem o nome dos apps fixados (03/10/2026)
- Ver [Aparência e barra de tarefas](#-aparência-e-barra-de-tarefas).

### Som onboard sem saída (02/10/2026)
- O codec Realtek ALC662 da placa-mãe Huananzhi tem o pino da saída ligado como entrada. É defeito de hardware, não tem conserto por software. Solução: usar a placa C-Media PCI.

---

## 📁 Minhas pastas

```
~/dev/
├── projetos/            ← repositórios do GitHub (git pull antes, git push depois)
├── faculdade/pucpr/ads/ ← NN - <matéria>/ (NN = período, 00 = geral) com Prova/revisao-<matéria>.md, PDFs, xlsx...
│   └── instrucoes-revisao.md  ← meu método de revisão para as provas
└── linux-setup/         ← esta pasta
```

- Pasta **"Faculdade"** na área de trabalho: um atalho por matéria (VS Code + Claude) e os links "Arquivos PUCPR" → `~/dev/faculdade/pucpr/ads` e "Arquivos UFPR" → `~/dev/faculdade/ufpr`.
- **Pendente:** trazer o resto do antigo `C:\dev` (~5 GB) do HD externo, sem `node_modules`, e sincronizar a pasta da faculdade com o **Google Drive via rclone**, ignorando `node_modules`, `.venv` etc.

---

## 🗂️ O que tem nesta pasta

| Arquivo | Para quê |
|---|---|
| `instalar-dev.sh` | Programas via apt (precisa de `sudo`) |
| `instalar-usuario.sh` | Flatpaks, Node, Jupyter, Toolbox, Paseo, Git (sem senha) |
| `ajustar-sistema.sh` | Boot (GRUB), nome do PC, zram (swap comprimida na RAM), remoção de sobras de notebook (precisa de `sudo`) |
| `limpar-pc.sh` | Faxina de dois cliques (atalho **Limpar o PC** na área de trabalho): ver [Limpar o PC](#-limpar-o-pc) |
| `aplicar-configuracoes.sh` | Barras, Pomodoro, setinha da bandeja, saída de som, atalhos, ícones, lançadores, som, energia, aceleração de vídeo |
| `configs/cinnamon/` | Barras de tarefas (16/17.json), painéis e favoritos do menu (`paineis.txt`), atalhos (`atalhos.dconf`), tema, ícones, cursor, efeitos, teclado e notificações (`aparencia.dconf`), setinha da bandeja (`setinha/`), relógio (`relogio/`), applet de trocar a saída de som (`saida-de-som/`), sino de notificações (`notificacoes/`) |
| `configs/aplicativos/` + `configs/icones/` | Lançadores dos Chromes (Arrua, PUC, UFPR, Contas e Estudos), do Jupyter, do Paseo e dos projetos (`projeto-*.desktop`) |
| `configs/bin/` | Scripts dos atalhos: `smile-auto-fechar` (Super + .) e `abrir-projeto` (atalhos de projeto) e `pastas-de-projetos` (pastas "Últimos projetos" e "Faculdade", e os atalhos dos sites) e `teclas-de-midia` (tocar/pausar, próxima e anterior no player certo) e `sessao` e `chrome-reiniciar` (ver [Sessão](#-sessão-reabrir-tudo-depois-de-desligar-17122026)) |
| `configs/wireplumber/` | Nomes amigáveis do som (só serve com o mesmo hardware) |
| `configs/autostart/` | Abrem junto com o sistema: CopyQ, ilha do Jarvis e `rolagem-botao-do-meio.sh` (segurar a rodinha e mover o mouse rola a página) |
| `configs/systemd/` | Serviços do `vigia-temperatura` e do `avisa-pc-ligou`, e o timer do `sessao-guardar` |

## Quando eu mudo alguma configuração na tela (19/12/2026)

Na passagem pro SSD PNY, o `aplicar-configuracoes.sh` estava parado no tempo: faltavam 4 atalhos (Super+P, Super+J, Super+Shift+J, Super+R), os apps fixados nas barras tinham mudado e o tema, os ícones, o cursor, o teclado, as notificações e 2 programas de início nunca tinham sido guardados. Trouxe tudo do disco antigo e regravei os arquivos a partir do PC. Para não acontecer de novo, depois de mexer em algo pelas Configurações:

```bash
cd "$HOME/dev/Meu PC/linux-setup"
dconf dump /org/cinnamon/desktop/keybindings/ > configs/cinnamon/atalhos.dconf     # atalhos
cp ~/.config/cinnamon/spices/grouped-window-list@cinnamon.org/1[67].json configs/cinnamon/   # apps fixados
```

e, se for tema, ícones, efeitos, teclado ou notificações, trocar o valor no `configs/cinnamon/aparencia.dconf` (`dconf read /org/cinnamon/...` mostra o valor de agora).

