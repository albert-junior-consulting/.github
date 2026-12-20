# Comment travailler sur un projet de l'AJC

1. **Lis les [règles communes](REGLES-AJC.md)** (10 minutes). Elles valent pour tous les projets et tous les agents IA.
2. **Nouveau projet ou dépôt à ranger** : demande à Claude Code « Utilise la skill demarrer-projet-ajc », après avoir copié le dossier [`.claude/skills/demarrer-projet-ajc`](.claude/skills/demarrer-projet-ajc) dans `~/.claude/skills/` (une fois par ordinateur). Sans Claude, lance à la racine du dépôt :
   ```bash
   curl -fsSL https://raw.githubusercontent.com/albert-junior-consulting/.github/main/kit/installer.sh | sh
   ```
3. **À chaque session avec un agent IA** : « Lis AGENTS.md et suis-le. Je suis <prénom>. »
4. **Une idée pour l'asso** : une issue « Proposer un projet » dans le dépôt `projets`.

Le kit (`kit/`) contient la structure installée dans chaque dépôt : `AGENTS.md`, `CLAUDE.md`, sous-agents, hooks git, modèles d'issues et de PR, CI, documents de suivi.
