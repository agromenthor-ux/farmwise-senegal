#!/bin/bash
# FarmWise - Script de déploiement étape par étape - Tout le Sénégal
# 100% Français

echo "🌱 FarmWise - Déploiement production - 54 localités Sénégal"
echo ""

# ÉTAPE 2 - GitHub
echo "=== ÉTAPE 2: GitHub ==="
echo "1. Va sur https://github.com/new"
echo "   Nom: farmwise-senegal"
echo "   Description: SaaS agricole premium 100% français - 54 localités Sénégal"
echo ""
echo "2. Puis exécute (remplace TON_USER):"
echo "   git remote add origin https://github.com/TON_USER/farmwise-senegal.git"
echo "   git push -u origin main"
echo ""
read -p "Appuie sur Entrée quand c'est fait (ou Ctrl+C pour arrêter)..."

# ÉTAPE 3 - Firebase déjà fait
echo ""
echo "=== ÉTAPE 3: Firebase ==="
echo "Tu as déjà Firebase, parfait. Note tes clés:"
echo "NEXT_PUBLIC_FIREBASE_API_KEY=..."
echo "NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=..."
echo "etc. Tu en auras besoin à l'étape 5."
echo ""
read -p "Entrée pour continuer..."

# ÉTAPE 4 - Base de données
echo ""
echo "=== ÉTAPE 4: Base de données Neon (gratuit) ==="
echo "1. Va sur https://neon.tech → New Project → farmwise-db"
echo "2. Region: EU Frankfurt"
echo "3. Copie la connection string DATABASE_URL"
echo "   Exemple: postgresql://user:pass@ep-xxx.neon.tech/farmwise?sslmode=require"
echo ""
read -p "Copie ton DATABASE_URL et appuie Entrée..."

# ÉTAPE 5 - Vercel
echo ""
echo "=== ÉTAPE 5: Vercel - LE GRAND MOMENT ==="
echo "1. Va sur https://vercel.com/new"
echo "2. Import Git Repository → farmwise-senegal"
echo "3. Framework: Next.js (détecté auto)"
echo "4. Dans Environment Variables, colle:"
echo ""
echo "DATABASE_URL=postgresql://... (Neon)"
echo "NEXT_PUBLIC_FIREBASE_API_KEY=..."
echo "NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=farmwise-senegal.firebaseapp.com"
echo "NEXT_PUBLIC_FIREBASE_PROJECT_ID=farmwise-senegal"
echo "NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=farmwise-senegal.appspot.com"
echo "NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=..."
echo "NEXT_PUBLIC_FIREBASE_APP_ID=..."
echo ""
echo "5. Clique Deploy → 45 secondes → https://farmwise-senegal.vercel.app est en ligne !"
echo ""
read -p "Appuie Entrée quand c'est déployé..."

echo ""
echo "=== TEST FINAL ==="
echo "Teste ces URLs:"
echo "https://ton-projet.vercel.app/ → Landing 14 régions"
echo "https://ton-projet.vercel.app/api/meteo?localite=kaolack → Doit retourner 27°C Kaolack"
echo "https://ton-projet.vercel.app/api/meteo?localite=ziguinchor → Météo Ziguinchor"
echo "https://ton-projet.vercel.app/auth → Connexion française"
echo ""
echo "✅ FarmWise tout Sénégal est en production !"
