# Gnome File Transferitor

Ativador simples do **File transfer** (MTP) para o GNOME — o mesmo recurso do
Cheip OS ("usb files") e do pShell (Settings → USB and file transfer), agora
como aplicativo próprio para o tablet com GNOME.

Ligado, o tablet mostra as suas pastas (Documents, Downloads, Pictures, Music,
Movies + o cartão SD) para o computador em que o cabo USB estiver plugado, com
a rede 172.16.42.1 do gadget intacta.

## Interface

Janela com barra de título (fechar, maximizar, minimizar) e dois switches:

- **File transfer** — o switch em si:
  - **File transfer off** — "Your folders on the computer, over the cable"
  - **File transfer on** — "The computer sees your folders. Plug the cable into a computer."
- **Quick Settings** — coloca o mesmo switch como tile nas **Configurações
  Rápidas** do GNOME (menu de notificação), para ativar a função sem abrir
  o aplicativo. Na primeira vez é preciso reiniciar a sessão: o shell só
  descobre a extensão ao iniciar (a linha avisa quando for o caso).

Erros (sudo, script ausente, bind falhando) aparecem numa banner no topo.
O estado dos dois switches é relido a cada 2s, então mudanças feitas pelo
pShell, pelo tile ou por aqui aparecem em todos.

## Como funciona

Igual ao pShell (`src/services/mtp.rs`):

- estado: o marcador `/var/lib/gtowifi/mtp` que o script raiz mantém (lido sem sudo);
- chave: `sudo -n /usr/local/sbin/gtowifi-mtp on|off` — regra de sudoers só
  para esse comando (`/etc/sudoers.d/gtowifi-mtp`);
- o script monta a função `ffs.mtp` no gadget USB ao lado da rede CDC-ECM e
  sobe o `umtprd` (uMTP-Responder) como daemon MTP.

O app não faz nada sozinho: a infraestrutura vem do **arch-port**
(`configs/sbin/gtowifi-mtp`, `configs/sudoers/gtowifi-mtp`,
`scripts/build-umtprd.sh`), a mesma que as imagens gtowifi instalam.

## Instalar (no tablet)

```sh
# infraestrutura, uma vez (se a imagem não tiver):
sudo install -m755 configs/sbin/gtowifi-mtp /usr/local/sbin/
sudo install -Dm440 configs/sudoers/gtowifi-mtp /etc/sudoers.d/gtowifi-mtp
sh scripts/build-umtprd.sh --native && sudo install -m755 configs/bin/umtprd /usr/local/sbin/

# o aplicativo:
sudo sh install.sh
```

Depois é só abrir **Gnome File Transferitor** na gaveta de apps.

## Créditos

- **Cheip OS** — o File transfer original (cheip-usb / cheip-helper
  `files on|off`), portado para o gtowifi no arch-port.
- **arch-port** — `gtowifi-mtp`, sudoers e o `umtprd` (uMTP-Responder 1.8.1,
  viveris/uMTP-Responder).
- **pShell** — o `services/mtp.rs` que este app espelha.

## Licença

AGPL-3.0-or-later (mesma do pShell e do Cheip OS).
