#!/bin/sh
# Installe le kit de projet AJC dans le dépôt courant, sans écraser un fichier existant.
# Usage, à la racine du dépôt :
#   curl -fsSL https://raw.githubusercontent.com/albert-junior-consulting/.github/main/kit/installer.sh | sh
set -e
BASE="https://raw.githubusercontent.com/albert-junior-consulting/.github/main"
FICHIERS="AGENTS.md CLAUDE.md README.md JOURNAL.md .gitignore .env.example .worktreeinclude
.claude/settings.json .claude/agents/explore.md .claude/agents/dev.md .claude/agents/dev-parallele.md
.claude/agents/testeur.md .claude/agents/relecteur.md .claude/agents/gardien-perimetre.md
.githooks/pre-commit .githooks/pre-push
.github/ISSUE_TEMPLATE/fonctionnalite.yml .github/ISSUE_TEMPLATE/bug.yml .github/ISSUE_TEMPLATE/config.yml
.github/pull_request_template.md .github/workflows/ci.yml .github/workflows/claude.yml
.github/workflows/claude-review.yml .github/workflows/regles-ajc.yml
docs/CADRAGE.md docs/ROADMAP.md docs/CONNAISSANCES.md docs/ESSAIS_ECHOUES.md
docs/decisions/0000-modele.md docs/avancement/README.md"
for f in $FICHIERS; do
  if [ -e "$f" ]; then echo "= $f existe déjà : gardé (fusionner à la main si besoin)"; continue; fi
  mkdir -p "$(dirname "$f")"
  curl -fsSL "$BASE/kit/$f" -o "$f" && echo "+ $f"
done
mkdir -p docs
curl -fsSL "$BASE/REGLES-AJC.md" -o docs/REGLES-AJC.md && echo "+ docs/REGLES-AJC.md (mis à jour)"
chmod +x .githooks/pre-commit .githooks/pre-push 2>/dev/null || true
git config core.hooksPath .githooks
echo
echo "Kit installé. Reste à remplacer les {{…}} (nom, description, équipe, échéance) dans AGENTS.md, CLAUDE.md, README.md,"
echo "docs/CADRAGE.md et JOURNAL.md, ou à demander à Claude : « Utilise la skill demarrer-projet-ajc. »"
