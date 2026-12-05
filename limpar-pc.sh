#!/usr/bin/env bash
# Limpa o que o PC refaz sozinho e mostra como ele está.
# Abre pelo atalho "Limpar o PC" da área de trabalho (dois cliques).
#
# Não mexe em: senhas, contas, favoritos, histórico e abas dos Chromes
# (ficam em ~/.config), lixeira, Downloads, projetos, Playwright.

set -u

cinza() { printf '\033[2m%s\033[0m\n' "$*"; }
titulo() { printf '\n\033[1;36m== %s ==\033[0m\n' "$*"; }
livre() { df -h / | awk 'NR==2 {print $4 " livres de " $2 " (" $5 " usado)"}'; }
livre_kb() { df -k / | awk 'NR==2 {print $4}'; }

antes=$(livre_kb)
titulo "Disco antes"
livre

# 1. Cache dos Chromes: só as páginas guardadas, não a conta do Google.
titulo "Cache dos Chromes"
if pgrep -x chrome >/dev/null; then
    echo "Tem Chrome aberto. Feche todos para limpar o cache deles."
    read -rp "Fechou? Aperte Enter (ou digite p para pular os Chromes): " resp
fi
if [ "${resp:-}" != "p" ] && ! pgrep -x chrome >/dev/null; then
    for d in "$HOME/.cache/google-chrome" "$HOME/.cache/google-chrome-headless" "$HOME"/.cache/chrome-*; do
        [ -d "$d" ] || continue
        printf '  %-28s %s\n' "$(basename "$d")" "$(du -sh "$d" 2>/dev/null | cut -f1)"
        rm -rf "$d"
    done
else
    cinza "  pulado (Chrome ainda aberto)"
fi

# 2. Outros caches que se refazem sozinhos.
titulo "Outros caches"
for d in pip thumbnails mesa_shader_cache mesa_shader_cache_db; do
    [ -d "$HOME/.cache/$d" ] || continue
    printf '  %-28s %s\n' "$d" "$(du -sh "$HOME/.cache/$d" 2>/dev/null | cut -f1)"
    rm -rf "$HOME/.cache/$d"
done

# 3. Parte do sistema (pede a senha uma vez).
titulo "Sistema (vai pedir a sua senha)"
if sudo -v; then
    echo "  instaladores baixados do apt"
    sudo apt-get clean
    echo "  pacotes que sobraram (kernels velhos ficam: o atual e o anterior)"
    sudo apt-get autoremove --purge -y | grep -E "^Removendo|^Removing" || cinza "  nada para tirar"
    echo "  log do sistema com mais de 4 semanas"
    sudo journalctl --vacuum-time=4weeks 2>&1 | tail -1
else
    cinza "  pulado (sem senha)"
fi
if command -v flatpak >/dev/null; then
    echo "  restos de Flatpak"
    flatpak uninstall --unused -y 2>/dev/null | tail -1
    # Pacote da NVIDIA de driver antigo: fica fixado e o --unused não tira.
    atual=$(sed -n 's/.*Kernel Module.*  \([0-9.]*\)  .*/\1/p' /proc/driver/nvidia/version 2>/dev/null | tr . -)
    if [ -n "$atual" ]; then
        for velho in $(flatpak list --runtime --columns=application | grep '^org.freedesktop.Platform.GL.nvidia-' | grep -v "nvidia-$atual$"); do
            echo "  pacote de driver antigo: $velho"
            flatpak pin --remove "runtime/$velho/x86_64/1.4" >/dev/null 2>&1
            flatpak uninstall -y --noninteractive "$velho" >/dev/null 2>&1
        done
    fi
fi

# 4. Como o PC está.
titulo "Disco depois"
livre
depois=$(livre_kb)
echo "Liberado: $(( (depois - antes) / 1024 )) MB"

titulo "Atualizações"
n=$(apt list --upgradable 2>/dev/null | tail -n +2 | wc -l)
if [ "$n" -gt 0 ]; then
    echo "$n atualizações esperando. Abra o Gerenciador de atualizações (escudo na barra)."
else
    echo "Tudo atualizado."
fi
[ -f /var/run/reboot-required ] && echo "O sistema pede para reiniciar."

titulo "Temperaturas agora"
sensors 2>/dev/null | awk '/Package id 0/ {print "  Processador: " $4 "  (alto a partir de +75 °C)"}'
nvidia-smi --query-gpu=temperature.gpu,fan.speed --format=csv,noheader 2>/dev/null \
    | awk -F', ' '{print "  Placa de vídeo: +" $1 " °C, ventoinha " $2 "  (ruim acima de 80 °C)"}'

# Tendência, pelo histórico do vigia-temperatura: últimos 7 dias contra os 7 anteriores.
python3 - <<'EOF' 2>/dev/null
import csv, glob, statistics
from datetime import datetime, timedelta
hoje = datetime.now()
grupos = {'7 dias antes': ([], []), 'últimos 7 dias': ([], [])}
for f in glob.glob(f'{__import__("os").path.expanduser("~")}/.local/share/vigia-temperatura/*.csv'):
    for r in csv.DictReader(open(f)):
        idade = (hoje - datetime.fromisoformat(r['quando'])).days
        g = 'últimos 7 dias' if idade < 7 else '7 dias antes' if idade < 14 else None
        if not g:
            continue
        for i, col in enumerate(('processador_c', 'placa_c')):
            if r[col]:
                grupos[g][i].append(int(r[col]))
print('  Tendência (mediana / máxima):')
for nome, (c, p) in grupos.items():
    if c:
        print(f'    {nome:15} processador {statistics.median(c):.0f}/{max(c)} °C   placa {statistics.median(p):.0f}/{max(p)} °C')
EOF

lixeira=$(du -sh "$HOME/.local/share/Trash" 2>/dev/null | cut -f1)
[ -n "$lixeira" ] && cinza "Lixeira: $lixeira (não mexi; esvazie você se quiser)"

echo
read -rp "Pronto. Aperte Enter para fechar."
