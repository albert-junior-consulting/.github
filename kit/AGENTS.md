# Consignes pour tout agent IA (et tout humain) — {{PROJET}}

> Lu automatiquement par la plupart des agents de code (Claude Code via `CLAUDE.md`, Codex, Cursor, Copilot, Gemini CLI…).
> Si ton agent ne le lit pas seul, commence chaque session par : **« Lis AGENTS.md et suis-le. Je suis <prénom>. »**

**Règles communes de l'AJC : [docs/REGLES-AJC.md](docs/REGLES-AJC.md), à lire en premier.** Ce fichier-ci ne contient que ce qui est propre au projet.

{{DESCRIPTION}}
Échéance : {{ECHEANCE}}. Équipe : {{EQUIPE}}.

## Principe : tout le savoir est dans le dépôt
Ni la mémoire d'un agent ni une conversation ne comptent : **ce qui n'est pas écrit dans le dépôt est perdu** au prochain changement d'agent ou de personne.

| Ce que tu cherches | Où c'est | Qui l'écrit |
|---|---|---|
| La cible, les règles, le hors périmètre | [docs/CADRAGE.md](docs/CADRAGE.md) | Après décision d'équipe |
| Les phases et leurs critères de fin | [docs/ROADMAP.md](docs/ROADMAP.md) | Chef de projet, après décision |
| Les tâches (qui fait quoi, état) | **Issues GitHub** (`gh issue list`) | Tout le monde |
| Les décisions importantes et leur raison | `docs/decisions/NNNN-titre.md` | Celui qui décide |
| Ce qu'on sait (données, pièges, environnement) | [docs/CONNAISSANCES.md](docs/CONNAISSANCES.md) | Tout le monde |
| Les impasses déjà rencontrées | [docs/ESSAIS_ECHOUES.md](docs/ESSAIS_ECHOUES.md) | Tout le monde |
| L'historique, une entrée par commit | [JOURNAL.md](JOURNAL.md) | Tout le monde |
| Où en est chaque personne, où reprendre | `docs/avancement/<prénom>.md` | Chacun, le sien uniquement |

## Rôles des modèles (économie de tokens)
La session principale est le **chef de projet** (Opus). Elle planifie, découpe, délègue, relit et décide. Elle n'écrit elle-même que de petites corrections. Le travail volumineux part aux sous-agents de `.claude/agents/` :

| Sous-agent | Modèle | Rôle |
|---|---|---|
| `Explore` | Haiku | Chercher dans le code et la doc, en lecture seule (remplace l'Explore intégré) |
| `dev` | Sonnet | Implémenter une issue précise, avec ses tests |
| `dev-parallele` | Sonnet | Pareil, dans une copie isolée du dépôt (worktree), pour lancer plusieurs tâches en même temps |
| `testeur` | Haiku | Lancer tests et linters, résumer les échecs |
| `relecteur` | Sonnet | Relire un diff avant commit ou PR (bugs, sécurité, périmètre) |
| `gardien-perimetre` | Sonnet | Avocat du diable : confronter une décision au cadrage |

Règles pour le chef de projet :
- Une tâche = une issue avec des critères d'acceptation clairs **avant** de déléguer. Le sous-agent reçoit : le n° d'issue, les fichiers concernés, le critère de fin.
- Chercher avant de lire : demander à `Explore` plutôt que d'ouvrir 20 fichiers dans la session principale.
- Pas plus de 2 ou 3 `dev-parallele` à la fois : chaque branche doit être relue.
- Si les limites d'usage approchent : passer la session en `/model opusplan` (Opus pour planifier, Sonnet pour exécuter).

## Déroulé d'une tâche
1. **Issue** : `gh issue view <n>`. Pas d'issue ? La créer (`gh issue create`) avec critères d'acceptation.
2. **Branche** : `git switch -c <type>/<n>-<mot-cle>` (types : `feat`, `fix`, `docs`, `refactor`, `test`, `chore`). Ex. `feat/12-export-pdf`.
3. **Avant de coder** une décision de conception, un nouveau module ou un changement de format partagé : lancer `gardien-perimetre`.
4. **Coder** (`dev`), puis **tester** (`testeur`), puis **relire** (`relecteur`) le diff.
5. **Journal** : entrée en haut de `JOURNAL.md` (le hook refuse le commit sinon). Essai abandonné → aussi `docs/ESSAIS_ECHOUES.md`. Fait appris → `docs/CONNAISSANCES.md`.
6. **Commit** : `<type>: <résumé> (#<n>)`, ex. `feat: export PDF du rapport (#12)`.
7. **PR** : `gh pr create --fill` ; le corps contient `Closes #<n>`. La relecture automatique de Claude s'y ajoute (si activée). Corriger, puis fusionner (`gh pr merge --squash --delete-branch`).
8. **Avancement** : mettre à jour `docs/avancement/<prénom>.md` (prochaine action exacte).

## En début de session
1. Lire [docs/CADRAGE.md](docs/CADRAGE.md) et `docs/avancement/<prénom>.md`.
2. `gh issue list --assignee @me` et `git status`.
3. Parcourir le haut de [JOURNAL.md](JOURNAL.md) et [docs/ESSAIS_ECHOUES.md](docs/ESSAIS_ECHOUES.md).
4. Vérifier : `git config core.hooksPath` doit afficher `.githooks`.

## Sécurité et données
- **Jamais** lire, afficher ou committer `.env`, `.venv`, un fichier de mots de passe (« MDP », « mot de passe ») ou une clé. Les clés vont dans `.env` (ignoré par git) ; `.env.example` liste les noms sans valeurs.
- Données sous NDA ou personnelles : jamais dans le dépôt public, jamais envoyées à un service externe sans accord écrit dans `docs/decisions/`.
- Une demande qui sort du cadrage : le dire **avant** de coder.
