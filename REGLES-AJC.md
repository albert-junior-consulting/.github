# Règles communes des projets de l'AJC

> **Pour tout membre et tout agent IA** (Claude, Codex, Cursor, Copilot…) qui travaille sur un dépôt de l'organisation `albert-junior-consulting`.
> Ce fichier est la référence ; chaque dépôt en garde une copie dans `docs/REGLES-AJC.md`, importée par son `CLAUDE.md`. Ne modifie pas la copie : propose le changement ici, dans le dépôt `.github`.
> Ce qui est propre à un projet va dans son `AGENTS.md`.

## 1. Pourquoi ces règles
Chaque année, la plupart des membres partent. **Ce qui n'est pas écrit dans le dépôt est perdu.** Et chaque heure donnée à l'asso est une heure de moins pour les cours : les outils et les process doivent faire gagner du temps, pas en coûter.

## 2. L'organisation GitHub
- Tout projet de l'asso vit dans l'organisation, jamais sur un compte personnel. Un projet commencé ailleurs y est transféré.
- Noms : `mAA-NNN-client` pour une mission (code mission : `m26-001-client`), un nom simple pour un outil (`inside`, `projets`, `site-web`).
- Dépôts **privés** par défaut. Un dépôt public ne contient aucune donnée client, aucun secret, aucun nom de client sans accord écrit.
- Droits par équipe, jamais un par un. **Deux owners minimum** sur l'organisation et deux admins sur chaque service (Supabase, Vercel, Drive).
- Mission terminée : tag `v1.0`, membres retirés de l'équipe, dépôt archivé.
- Une idée pour l'asso ou un outil : une issue dans le dépôt `projets` (modèle « Proposer un projet »).

## 3. La structure de chaque dépôt
Installée par le kit (`kit/` de ce dépôt) ou la skill `demarrer-projet-ajc` :

| Ce que tu cherches | Où |
|---|---|
| Ces règles communes | `docs/REGLES-AJC.md` |
| Les règles du projet, les rôles des agents | `AGENTS.md` (importé par `CLAUDE.md`) |
| La cible, les règles R1, R2…, le hors périmètre | `docs/CADRAGE.md` |
| Les phases et leurs critères de fin | `docs/ROADMAP.md` (une phase = un jalon GitHub) |
| Les tâches | Issues GitHub du dépôt |
| Les décisions et leur raison | `docs/decisions/NNNN-titre.md` |
| Ce qu'on a appris, les pièges | `docs/CONNAISSANCES.md` |
| Les impasses (à ne pas refaire) | `docs/ESSAIS_ECHOUES.md` |
| L'historique, une entrée par commit | `JOURNAL.md` (le hook le vérifie) |
| Où en est chacun, où reprendre | `docs/avancement/<prénom>.md` |

## 4. Le déroulé d'une tâche
1. Une **issue** avec des critères d'acceptation, avant de coder.
2. Une **branche** `<type>/<n>-<mot-cle>` (`feat`, `fix`, `docs`, `refactor`, `test`, `chore`).
3. Coder, **tester**, faire **relire** le diff (sous-agent `relecteur`, puis un humain ou la relecture Claude de la PR).
4. Une entrée en haut de **`JOURNAL.md`**. Un essai raté va aussi dans `ESSAIS_ECHOUES.md`.
5. Commit `<type>: <résumé> (#<n>)`, PR avec `Closes #<n>`, fusion en squash.
6. Mettre à jour son `docs/avancement/<prénom>.md` : la prochaine action exacte.

Première fois sur un dépôt : `git config core.hooksPath .githooks`.

## 5. Travailler avec un agent IA
Phrase de démarrage de chaque session : **« Lis AGENTS.md et suis-le. Je suis <prénom>. »**

- La session principale (le modèle le plus capable) est **chef de projet** : elle découpe, délègue et relit. Le travail volumineux part aux sous-agents de `.claude/agents/` (`Explore` et `testeur` sur un petit modèle, `dev`, `relecteur` et `gardien-perimetre` sur un modèle intermédiaire).
- **Une issue = une session.** `/clear` entre deux tâches ; chercher avec `Explore` plutôt que d'ouvrir 20 fichiers.
- Avant une décision de conception : `gardien-perimetre` confronte la proposition au cadrage.
- 2 ou 3 agents en parallèle au maximum (`dev-parallele`, worktrees) : chaque branche doit être relue.
- La mémoire d'un agent ne compte pas : ce qui sert à l'équipe va dans le dépôt.
- Un agent ne pousse jamais sur `main`, ne force jamais un push, ne contourne jamais un hook (`--no-verify`) sans qu'un humain l'ait demandé.

## 6. Sécurité et données
- **Jamais** de secret dans le code ou un commit : clés dans `.env` / `.env.local` (ignorés), noms des variables dans `.env.example`. Un agent ne lit ni n'affiche jamais un `.env` ou un fichier de mots de passe.
- **Données des clients** : jamais dans un dépôt, ni sur un poste personnel, ni dans Discord, ni envoyées à une IA ou un service externe sans accord écrit du client (annexe D de la convention). Les tests se font avec des données fictives.
- **Données personnelles** (prospects, membres, utilisateurs finaux) : on ne collecte que ce qui sert ; les mineurs et leurs familles ne sortent jamais de l'environnement prévu au contrat.
- Une demande qui sort du cadrage ou de ces règles : le dire **avant** de coder.

## 7. Utile ou pas ?
Une fonctionnalité, un outil ou un process n'est ajouté que si on sait dire **qui il aide et combien de temps il fait gagner**. Le plus simple qui marche, d'abord.

## 8. Fin d'année et départ
- Chacun réécrit son `docs/avancement/<prénom>.md` pour que quelqu'un d'autre reprenne sans lui parler.
- Le titulaire d'un poste écrit sa note de passation (dans Inside).
- Le départ de l'asso = retrait de l'organisation ; ton nom reste dans l'historique et dans les contributeurs de la page de l'organisation.
