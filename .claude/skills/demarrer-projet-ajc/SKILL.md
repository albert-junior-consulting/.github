---
name: demarrer-projet-ajc
description: Démarre ou range un projet de l'AJC (mission client, outil interne) dans l'organisation GitHub albert-junior-consulting, avec la structure commune (règles AJC, chef de projet et sous-agents, issues et jalons, journal, hooks, relecture des PR). Utiliser quand un membre lance un projet de l'asso ou veut organiser un dépôt existant de l'asso.
---

# Démarrer un projet de l'AJC

Les règles communes sont dans `REGLES-AJC.md` (dépôt `albert-junior-consulting/.github`) : lis-les avant tout. Cette skill les met en place dans un dépôt.

## 1. Questions (une fois, 4 au maximum ; déduis le reste)
1. **Projet** : mission client (code `mAA-NNN`, client) ou outil de l'asso ? Objectif en une phrase, échéance.
2. **Équipe** : prénoms, rôles, logins GitHub. Données client ou personnelles ? (Presque toujours oui pour une mission.)
3. **Dépôt** : nouveau ou existant ?
4. **Stack** : langage principal (Python par défaut pour la data, Next.js + Supabase pour un outil web).

## 2. Le dépôt
- **Mission** : seul un owner de l'organisation peut créer un dépôt. Depuis le modèle :
  `gh repo create albert-junior-consulting/mAA-NNN-client --private --template albert-junior-consulting/modele-mission --clone`
- **Outil** : `gh repo create albert-junior-consulting/<nom> --private --clone --description "<objectif>"`
- **Existant** : travaille dans le clone. N'écrase jamais un fichier : fusionne et montre ce qui change.
- Un projet sur un compte perso est **transféré** dans l'organisation (Settings > Transfer ownership), pas recopié : l'historique et les auteurs restent.

## 3. Installer le kit
À la racine du dépôt :
```bash
curl -fsSL https://raw.githubusercontent.com/albert-junior-consulting/.github/main/kit/installer.sh | sh
```
Le script n'écrase rien et copie `docs/REGLES-AJC.md`. Remplace ensuite les `{{…}}` :
`{{PROJET}}` · `{{DESCRIPTION}}` · `{{ECHEANCE}}` · `{{EQUIPE}}` · `{{STACK}}` · `{{TEST_CMD}}` · `{{DATE}}` · `{{AUTEUR}}`.
Remplis `docs/CADRAGE.md` et `docs/ROADMAP.md` avec l'équipe (« (à confirmer) » si incertain) et crée `docs/avancement/<prénom>.md` pour chaque membre.
Mission avec données client : ajoute au cadrage « aucune donnée du client dans le dépôt ni envoyée à un service externe sans accord écrit (annexe D) », et les dossiers de données au `.gitignore`.

## 4. Premier commit
```bash
git add -A
git update-index --chmod=+x .githooks/pre-commit .githooks/pre-push
git commit -m "chore: structure de départ du projet"
git push -u origin main
```

## 5. Labels, jalons, issues
```bash
for l in "type:fonctionnalite 0E8A16" "type:bug D73A4A" "type:tache C5DEF5" "type:doc 0075CA" "priorite:haute B60205" "priorite:moyenne FBCA04" "priorite:basse C2E0C6" "statut:bloque 000000" "agent:ok 5319E7"; do
  set -- $l; gh label create "$1" --color "$2" --force; done
```
- Un jalon par phase de la ROADMAP : `gh api repos/albert-junior-consulting/<dépôt>/milestones -f title="Phase 1 — <thème>"`.
- Une issue par case de la phase en cours, avec critères d'acceptation. Montre la liste à l'équipe avant de la créer.

## 6. Équipe et droits (un owner)
Une équipe GitHub par mission (parent `missions`), droit Write sur le dépôt, Maintain pour le chef de projet. Pas d'invitation individuelle.

## 7. Relecture automatique des PR (optionnel)
Les workflows `claude.yml` et `claude-review.yml` demandent l'app GitHub Claude sur l'organisation et le secret `CLAUDE_CODE_OAUTH_TOKEN`. C'est une décision du bureau (compte Claude de l'asso) : sans eux, ces deux vérifications échouent sans bloquer les autres. Ne manipule jamais ce jeton toi-même.

## 8. Récapitulatif à l'équipe
Lien du dépôt et des issues ; ce qui reste à faire (droits, secret) ; la phrase de démarrage : « Lis AGENTS.md et suis-le. Je suis <prénom>. »
