# 🌱 FarmWise - Déploiement étape par étape (100% Français)

Tu as coché : J'ai GitHub + Vercel + Firebase. Parfait, on va en 5 étapes.

---

## ✅ ÉTAPE 1 - TERMINÉE (je l'ai faite pour toi)
- Git initialisé, branche `main`
- Commit créé : "FarmWise v1.0 - SaaS agricole 100% français"
- 31 fichiers prêts (app, components, api/meteo, ParcelMap, auth, admin, prisma, vercel.json)
- Build Next.js testé OK, API météo Sali live 27°C

**Tu n'as rien à faire pour cette étape.**

---

## 👉 ÉTAPE 2 - Créer repo GitHub + pousser (2 min)

### Option A : Via le site GitHub (le plus simple)
1. Va sur https://github.com/new
2. Nom du repo : `farmwise-senegal`
3. Description : "SaaS agricole premium 100% français pour le Sénégal - Sali Thiès"
4. Public (ou Private si tu veux)
5. NE coche PAS "Add README"
6. Clique "Create repository"

GitHub va te donner une URL genre `https://github.com/TON_USER/farmwise-senegal.git`

### Dans ton terminal local (ou dans ce workspace si tu veux que je le fasse) :

```bash
# Remplace par ton URL GitHub
git remote add origin https://github.com/TON_USER/farmwise-senegal.git
git push -u origin main
```

**Si tu es dans ce workspace Arena, copie ces 2 commandes et dis-moi ton URL GitHub, je pousse pour toi.**

---

## 🔥 ÉTAPE 3 - Configurer Firebase (3 min) - Tu as dit que c'est déjà fait, vérifie :

Va dans Firebase Console > Ton projet > Paramètres du projet > Général > Tes applications

Tu dois avoir :
```
apiKey
authDomain
projectId
storageBucket
messagingSenderId
appId
```

Si tu les as, on les mettra sur Vercel à l'étape 5.

---

## 🐘 ÉTAPE 4 - Base de données PostgreSQL (2 min)

### Le plus simple : Neon (gratuit, 0 config)

1. Va sur https://neon.tech → Sign up
2. Create Project → `farmwise-db`
3. Region : `EU Central (Frankfurt)` le plus proche du Sénégal
4. Copie la `Connection string` qui ressemble à :
```
postgresql://user:password@ep-xxx.eu-central-1.aws.neon.tech/farmwise?sslmode=require
```

C'est ton `DATABASE_URL`.

**Alternative : Vercel Postgres**
Dans Vercel Dashboard > Storage > Create Database > Postgres > Copie DATABASE_URL

---

## 🚀 ÉTAPE 5 - Déployer sur Vercel (3 min) - LE GRAND MOMENT

1. Va sur https://vercel.com/new
2. "Import Git Repository" → choisis `farmwise-senegal`
3. Vercel détecte Next.js automatiquement → Laisse tout par défaut
4. **Déroule "Environment Variables" et ajoute :**

| Name | Value | Exemple |
|------|-------|---------|
| `DATABASE_URL` | Ta string Neon | `postgresql://...` |
| `NEXT_PUBLIC_FIREBASE_API_KEY` | depuis Firebase | `AIza...` |
| `NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN` |  | `farmwise-senegal.firebaseapp.com` |
| `NEXT_PUBLIC_FIREBASE_PROJECT_ID` |  | `farmwise-senegal` |
| `NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET` |  | `farmwise-senegal.appspot.com` |
| `NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID` |  | `123456...` |
| `NEXT_PUBLIC_FIREBASE_APP_ID` |  | `1:123...` |

5. Clique **Deploy** → Attends 45 secondes

Vercel va builder et te donner : `https://farmwise-senegal.vercel.app`

### Test immédiat après deploy :
- `/` → Landing française doit s'afficher
- `/api/meteo` → Doit retourner `{"localisation":"Sali, Thiès","actuel":{"temperature":27,...}}`
- `/auth` → Page connexion française
- `/admin` → Admin privé (ne partage pas ce lien publiquement)

---

## 🌍 ÉTAPE 6 - Domaine farmwise.sn (optionnel, 5 min)

1. Dans Vercel > Ton projet > Settings > Domains
2. Add → `farmwise.sn` (ou `www.farmwise.sn`)
3. Vercel te donne des DNS à mettre chez ton registrar (GoDaddy, Namecheap, etc.)
4. Attends 5 min, c'est en ligne

---

## ✅ CHECKLIST FINALE

- [ ] Repo GitHub créé et poussé
- [ ] Firebase config copiée
- [ ] DATABASE_URL Neon copiée
- [ ] Projet importé sur Vercel
- [ ] 6 variables d'env ajoutées sur Vercel
- [ ] Deploy réussi, site accessible
- [ ] /api/meteo renvoie 27°C Sali
- [ ] Test landing → dashboard → carte satellite

**Dès que tu as fini l'ÉTAPE 2 (push GitHub), dis-moi "étape 2 faite" et on passe à l'étape 3 ensemble.**

Besoin d'aide pour une étape ? Dis-moi le numéro de l'étape où tu bloques.
