# FarmWise - SaaS Agricole Premium 100% Français - Sénégal

**Langue : Français intégral (100%)**

## 🇸🇳 Pour qui ?
Agriculteurs, maraîchers, éleveurs, producteurs des Niayes, Petite Côte, Casamance, Fleuve Sénégal.

## ✨ Fonctionnalités complètes

### Authentification
- Inscription avec localisation (Sali, Thiès...)
- Connexion / Déconnexion
- Réinitialisation mot de passe
- Profil utilisateur
- Page `/auth` en français complet

### Tableau de bord
- Nombre de parcelles, cultures, dépenses totales, revenus, bénéfices
- Activités prévues aujourd'hui, calendrier des tâches
- Alertes météo temps réel Sali
- Graphiques interactifs évolution revenus/dépenses
- Carte satellite parcellaire interactive (vue satellite + plan)

### Exploitations
- Création multi-exploitations
- Localisation, superficie, description, photos Firebase Storage

### Parcelles
- Nom, superficie, culture, variété, dates semis/récolte, statut, notes
- Carte satellite avec santé des cultures (%), GPS 2,3m
- 6 parcelles exemple Sali/Mboro

### Calendrier agricole
- Semis, fertilisation, irrigation, traitements, récoltes
- Rappels automatiques

### Dépenses
- Catégories: semences, engrais, phyto, carburant, transport, salaires, matériel
- Total auto en FCFA, PieChart répartition

### Récoltes
- Quantité, unité (kg, tonne, sac), prix vente, client, revenu total, bénéfice estimé

### Statistiques
- Dépenses mensuelles, revenus, bénéfices, rendement/culture, comparatif saisons
- Graphiques BarChart niveau Stripe

### Météo temps réel
- API `/api/meteo` -> Open-Meteo (gratuit, sans clé)
- Coordonnées Sali: 14.4446 N, -17.0303 W
- Température, ressentie, humidité, pluie, vent, prévisions 7 jours
- Conseils agronomiques IA basés sur météo

### Journal agricole
- Observations quotidiennes, photos, problèmes, solutions

### Design
- Inspiré Linear, Notion, Stripe, Vercel, Figma
- Palette vert émeraude #10B981, blanc, gris, bleu
- Cartes ombres douces, grandes icônes, animations fluides, hiérarchie visuelle
- Mode clair/sombre, responsive ordinateur/tablette/smartphone
- 100% français

## 🛠 Stack
- Frontend: Next.js 14, React 18, TypeScript, Tailwind, Shadcn UI, Recharts
- Backend: Node.js Express `/server`, API Routes Next.js
- DB: PostgreSQL + Prisma
- Auth: Firebase Authentication
- Storage: Firebase Storage
- Météo: Open-Meteo API temps réel
- Carte: Composant ParcelMap satellite custom
- Deploy: Vercel (cdg1 Paris)

## 🚀 Lancer
```
npm install
npm run dev
```
→ http://localhost:3000
- Landing -> bouton "Commencer" -> Dashboard
- /auth -> connexion/inscription
- /admin -> panneau admin privé

## 📦 Déploiement Vercel
```
vercel --prod
```
Configurer variables Firebase dans dashboard Vercel.

## 🔒 Admin privé
Route `/admin` jamais mentionnée publiquement. Gère users, activités, IP, logs, stats, rôles.

Fait avec ❤️ pour le Sénégal.
