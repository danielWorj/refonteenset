#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# ENSET Douala — Script de téléchargement des images officielles
# Usage : bash download-images.sh
# ═══════════════════════════════════════════════════════════════

IMGDIR="assets/images"
BASE="https://enset-douala.cm/wp-content/uploads"

echo "📥 Téléchargement des images depuis enset-douala.cm..."
echo ""

download() {
  local url="$1"
  local file="$2"
  echo -n "  → $file ... "
  curl -s -L -o "$IMGDIR/$file" "$url"
  if [ -f "$IMGDIR/$file" ] && [ -s "$IMGDIR/$file" ]; then
    echo "✓"
  else
    echo "✗ (échec)"
  fi
}

# Logo
download "$BASE/2025/07/LOGO-ENSET-UNIVERSITE-DOUALA-400x89.png"   "logo.png"
download "$BASE/2025/07/LOGO-ENSET-UNIVERSITE-DOUALA-300x67.png"   "logo-footer.png"

# Sections "À propos" / présentation
download "$BASE/2025/06/thumb-enset-400x257.jpg"                    "thumb-enset.jpg"
download "$BASE/2025/05/stud-400x257.jpg"                           "stud.jpg"
download "$BASE/2025/06/couture-400x257.jpg"                        "couture.jpg"
download "$BASE/2025/06/etudiants-enset-400x257.jpg"                "etudiants.jpg"

# Actualités — grandes images (600x333)
download "$BASE/2025/07/ENSET-IA10-600x333.jpeg"                    "news-ia-full.jpg"
download "$BASE/2025/07/seminaire-pedagogique-enset-600x333.jpg"    "news-seminaire-full.jpg"
download "$BASE/2025/07/S-02-scaled-600x333.jpg"                    "news-s02-full.jpg"
download "$BASE/2025/06/Image_fx-11-600x333.png"                    "news-climat-full.png"
download "$BASE/2025/06/Image_fx-9-600x333.png"                     "news-ai-full.png"

# Actualités — vignettes (150x150)
download "$BASE/2025/07/ENSET-IA10-150x150.jpeg"                    "news-ia.jpg"
download "$BASE/2025/07/seminaire-pedagogique-enset-150x150.jpg"    "news-seminaire.jpg"
download "$BASE/2025/07/S-02-150x150.jpg"                           "news-s02.jpg"
download "$BASE/2025/06/Image_fx-11-150x150.png"                    "news-climat.png"
download "$BASE/2025/06/Image_fx-9-150x150.png"                     "news-ai.png"
download "$BASE/2025/05/Slide-02-150x150.jpg"                       "news-formation.jpg"

# Brochure
download "$BASE/2025/06/ico-downoad-600x490.jpg"                    "brochure-cover.jpg"

echo ""
echo "✅ Terminé. Images dans : $IMGDIR/"
ls -lh "$IMGDIR/"
