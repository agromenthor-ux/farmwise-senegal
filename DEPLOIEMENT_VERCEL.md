# 🚀 Guide de déploiement FarmWise sur Vercel - 100% Français

## 1. Pré-requis (2 minutes)
- Compte GitHub
- Compte Vercel (vercel.com)
- Projet Firebase (console.firebase.google.com)

## 2. Firebase - Auth + Storage
1. Crée projet "farmwise-senegal"
2. Active Authentication > Email/Password + Google
3. Active Storage > Mode production
4. Récupère config dans Paramètres > Généraux
5. Copie les 6 clés dans `.env.local`

## 3. PostgreSQL (Vercel Postgres ou Neon)
Option A - Vercel Postgres (recommandé):
- Dans Vercel Dashboard > Storage > Create Postgres
- Copie DATABASE_URL

Option B - Neon gratuit:
- neon.tech > nouveau projet > copie connection string

## 4. Variables d'environnement sur Vercel
Ajoute dans Vercel > Settings > Environment Variables:
```
DATABASE_URL=postgresql://...
NEXT_PUBLIC_FIREBASE_API_KEY=...
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=farmwise-senegal.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=farmwise-senegal
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=farmwise-senegal.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=...
NEXT_PUBLIC_FIREBASE_APP_ID=...
NEXT_PUBLIC_APP_URL=https://farmwise.sn
```

## 5. Déploiement (une commande)
```bash
npm i -g vercel
vercel --prod
```
Ou via GitHub: importe repo GitHub dans Vercel, il build auto.

## 6. Vérification
- https://ton-projet.vercel.app/ → Landing française
- https://ton-projet.vercel.app/auth → Connexion
- https://ton-projet.vercel.app/api/meteo → Doit retourner JSON Sali 27°C
- https://ton-projet.vercel.app/admin → Admin privé

## 7. Domaine .sn
Dans Vercel > Domains > Add `farmwise.sn`
Configure DNS chez ton registrar.

## 8. Post-déploiement
- Active 2FA sur admin
- Configure whitelist IP admin dans Vercel > Security
- Teste météo: curl https://farmwise.sn/api/meteo

Temps total: ~7 minutes
Coût: 0 FCFA (Free tier Vercel + Firebase + Neon)
