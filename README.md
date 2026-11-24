# Vérification locale de la preuve Lean de l'hypothèse de Riemann

Export Lean de la preuve d'Alpöge (20 novembre 2026) accepté par le checker indépendant Gruszka (noyau séparé de Lean), sur un Mac personnel, en 3 min 04,5 s. Énoncé formalisé : hypothèse de Riemann généralisée aux caractères de Dirichlet. Ce dépôt contient uniquement des faits, des liens officiels, des hashes, des scripts et le reçu.

## Résultat

| Élément | Valeur |
|---|---|
| Verdict | `accepted`, code de sortie 0 |
| Date (UTC) | 2026-11-21T22:53:50Z |
| Machine | Apple M4 Pro, 48 Go RAM, macOS 26.7.3 |
| Checker | [Gruszka](https://github.com/jasisz/gruszka) @ `edd7d47521626f959f23af9a418c32718009d2a9` |
| Entrée | `rh-alpoge-5ea74b91.susz`, 5 825 045 873 octets |
| SHA-256 de l'entrée | `a5b17c25c97daf1ab1ed69addc1a0be09f1ccdd122e718c3a7670d9044d7aceb` |
| Mode | contrôle complet, sans `--only`, 8 workers |
| Durée, mémoire | 184,53 s ; 13,1 Go de mémoire résidente au maximum |

Détails : [`receipt.md`](receipt.md), [`HASHES.md`](HASHES.md), log complet dans [`logs/`](logs/).

## Ce que ça prouve

Le terme de preuve exporté est accepté par un noyau indépendant (critère Q4 du cadre de Buzzard).

## Ce que ça ne prouve pas

- La fidélité de l'énoncé (critère Q3), qui demande un contrôle croisé (`con-leche --compare`) : non fait ici.
- Le lien entre le `.susz` et l'export NDJSON repose sur les métadonnées Hugging Face ; l'export NDJSON n'a pas été recalculé localement.

## Reproduire

Prérequis : git, Rust via rustup, ~8 Go d'espace disque libres, 16 Go de RAM au minimum (le run de référence en a utilisé 17 ; celui-ci 13,1).

```
bash scripts/verify-rh-gruszka.sh
```

Le script utilise `~/rh-verify` comme répertoire de travail (surchargeable via `WORK`), épingle Gruszka sur le commit documenté, vérifie le SHA-256 de l'entrée avant tout usage, puis lance le contrôle complet (sans `--only`, 8 workers) et écrit `receipt.md` à la fin.

## Sources et ce qu'elles établissent

| Source | Lien | Ce qu'elle établit |
|---|---|---|
| Note d'Alpöge | [remark.pdf](https://alpo.ge/remark.pdf) | annonce de la preuve, 20 nov. 2026 |
| Fil Zulip Lean | [fil](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/Discussion.3A.20Alp.C3.B6ge.20Proves.20the.20Riemann.20Hypothesis/near/642224678) | vérification par la communauté, message par message |
| Communiqué Lean et Mathlib | [billet](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) | acceptation par le noyau Lean |
| Dépôt communautaire | [riemann-hypothesis](https://github.com/leanprover-community/riemann-hypothesis) | énoncé et challenge |
| Suivi de Sutherland | [grh](https://math.mit.edu/~drew/grh/) | export de référence et état des autres checkers |
| Cadre de Buzzard | [billet](https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/) | définition des critères Q1 à Q4 |
| Export Susz | [Hugging Face](https://huggingface.co/datasets/jasisz/susz/blob/main/susz-0.1/rh-alpoge-5ea74b91.susz) | hash du `.susz` et hash NDJSON déclaré |
| Run de référence de Szymon Teżewski | [message #642395135](https://leanprover.zulipchat.com/#narrow/channel/113488-general/topic/Discussion.3A.20Alp.C3.B6ge.20Proves.20the.20Riemann.20Hypothesis/near/642395135) | 4 min 30, 17 Go, 8 threads |

## Licences

Textes : [CC BY 4.0](LICENSE-TEXT). Scripts : [MIT](LICENSE-CODE).

## Mention de fin

Vérification menée par Thomas Suau (GTB), avec Claude (Opus 5.5) et une veille par l'agent pi.

Dépôt assemblé par l'agent pi (provider strata, modèle inkling-2-mini-sq-20, reasoning off) le 24 novembre 2026.
