# ENSET Douala — Maquette site web
## Structure du projet

```
enset-project/
│
├── index.html                  ← Page principale (ouvrir dans un navigateur)
├── download-images.sh          ← Script de téléchargement des images
├── README.md                   ← Ce fichier
│
└── assets/
    ├── css/
    │   └── enset-styles.css    ← Toutes les règles CSS (préfixe enset-)
    │
    └── images/                 ← Dossier images (à remplir via le script)
        ├── logo.png
        ├── logo-footer.png
        ├── thumb-enset.jpg
        ├── stud.jpg
        ├── couture.jpg
        ├── etudiants.jpg
        ├── news-ia-full.jpg
        ├── news-seminaire-full.jpg
        ├── news-s02-full.jpg
        ├── news-climat-full.png
        ├── news-ai-full.png
        ├── news-ia.jpg
        ├── news-seminaire.jpg
        ├── news-s02.jpg
        ├── news-climat.png
        ├── news-ai.png
        ├── news-formation.jpg
        └── brochure-cover.jpg
```

---

## Mise en route

### 1. Télécharger les images (connexion internet requise)
```bash
bash download-images.sh
```

### 2. Utilisation hors-ligne (images locales)
Après le téléchargement, remplacer dans `index.html` les URLs distantes :
```
https://enset-douala.cm/wp-content/uploads/...
```
Par des chemins locaux :
```
assets/images/<nom-du-fichier>
```

### 3. Ouvrir le site
Double-cliquer sur `index.html` ou démarrer un serveur local :
```bash
python3 -m http.server 8080
# Puis ouvrir : http://localhost:8080
```

---

## Informations CSS

- **Préfixe** : Toutes les classes CSS utilisent le préfixe `enset-`
- **Variables** : Définies dans `:root` (couleurs, polices, ombres)
- **Polices** : Cormorant Garamond (titres) + Jost (corps) via Google Fonts
- **Couleur primaire** : `#696cff`
- **Responsive** : Breakpoints à 1100px, 860px et 600px

## Sources des images
Toutes les images proviennent du site officiel **https://enset-douala.cm/**
Droits réservés à l'ENSET de Douala / Université de Douala.
