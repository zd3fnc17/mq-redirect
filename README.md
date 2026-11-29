# mq-redirect list

Central list of destinations that guests of our VPS nodes reach through the node's SOCKS5 proxy
(mq-redirect: MetaQuotes / MQL5, plus brokers on request).

Every node running mq-redirect fetches [`mq-list.txt`](mq-list.txt) every 15 minutes from
`https://raw.githubusercontent.com/zd3fnc17/mq-redirect/main/mq-list.txt`. A change pushed here reaches
every node within about 20 minutes; nothing has to be changed on the nodes.

- `[global]` applies to every node. Other sections only to nodes that opted in
  (`mq-redirect.sh --apply ... --groups "<section>"`).
- Run `./check.sh` before every push. A file the nodes refuse is ignored (they keep their last good copy).
- This repo is public: put only ASNs, IPs and hostnames here, never credentials or customer names.

The script and the procedure live in the private `remote-vps` workspace (`proxmox/scripts/mq-redirect.sh`,
`proxmox/runbooks/mql5-block.md`).
