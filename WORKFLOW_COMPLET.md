# 🇨🇮 Workflow Complet - Alerte Enlèvement CI

## 📋 Vue d'Ensemble de l'Application

### 🎯 Mission
Système d'alerte ultra-rapide pour signaler les enlèvements en Côte d'Ivoire avec une interface accessible à tous (enfants, adultes, seniors).

### 👥 Acteurs Principaux
- **👤 Citoyen** : Utilisateur standard qui peut créer et consulter des alertes
- **⚖️ Modérateur** : Valide les alertes et gère le contenu
- **🛡️ Administrateur** : Gère le système, les utilisateurs et les statistiques

---

## 🗺️ Architecture Globale du Workflow

```mermaid
graph TB
    A[Lancement App] --> B{Utilisateur connecté?}
    B -->|Non| C[Écran d'authentification]
    B -->|Oui| D{Authentification biométrique?}
    
    C --> E[Login/Register]
    E --> F[Vérification JWT]
    F --> G[Accueil]
    
    D -->|Activée| H[Authentification biométrique]
    D -->|Désactivée| G
    H -->|Succès| G
    H -->|Échec| C
    
    G --> I{Type d'utilisateur}
    I -->|Citoyen| J[Dashboard Citoyen]
    I -->|Modérateur| K[Dashboard Modérateur]
    I -->|Admin| L[Dashboard Admin]
    
    J --> M[Actions Citoyens]
    K --> N[Actions Modération]
    L --> O[Actions Administration]
    
    M --> P[🚨 BOUTON SOS TOUJOURS VISIBLE]
    N --> P
    L --> P
```

---

## 🚨 WORKFLOW D'URGENCE - Création d'Alerte (2 Taps Maximum)

### ⚡ Parcours Ultra-Rapide

```mermaid
sequenceDiagram
    participant U as Utilisateur
    participant App as Application
    participant GPS as Service GPS
    participant Camera as Caméra
    participant API as Backend API
    participant Push as Service Push
    
    U->>App: 🚨 TAP BOUTON SOS
    Note over App: Vibration + Son d'urgence
    App->>GPS: Récupérer position
    App->>Camera: Ouvrir caméra
    U->>Camera: 📸 PRENDRE PHOTO
    
    Note over App: TAP 2/2 - Formulaire pré-rempli
    GPS-->>App: Lat/Lng + Adresse
    App->>U: Formulaire avec géoloc auto
    U->>App: Validation (nom, âge, type)
    
    App->>API: POST /alerts (multipart)
    API-->>App: Alerte créée + ID
    
    Note over API: Diffusion immédiate
    API->>Push: Notification urgence
    Push-->>App: Alerte diffusée
    
    App->>U: ✅ Confirmation + Partage
```

### 📝 Détails du Formulaire Urgence

1. **🚨 TAP 1** : Bouton SOS géant (toujours visible)
2. **📸 Photo** : Caméra s'ouvre automatiquement
3. **📍 Géolocalisation** : Position auto-récupérée
4. **📝 TAP 2** : Formulaire minimal pré-rempli :
   - Nom de la personne (requis)
   - Âge approximatif (slider)
   - Type : 👶 Enfant / 👨 Adulte / 🚗 Véhicule
   - Description rapide (optionnel)

---

## 👤 WORKFLOW CITOYEN STANDARD

### 🏠 Dashboard Principal

```mermaid
graph LR
    A[Home Screen] --> B[Statistiques Visuelles]
    A --> C[Alertes Récentes]
    A --> D[Actions Rapides]
    A --> E[🚨 Bouton SOS Flottant]
    
    B --> B1[Alertes Actives]
    B --> B2[Retrouvailles]
    
    C --> C1[3 dernières alertes]
    C --> C2[Voir toutes les alertes]
    
    D --> D1[📍 Carte Interactive]
    D --> D2[📋 Mes Alertes]
    D --> D3[🔔 Notifications]
    D --> D4[☎️ Contacts Urgence]
    
    E --> F[Création Alerte Urgence]
```

### 📱 Navigation Bottom Tab

| Tab | Icône | Fonction | Couleur |
|-----|-------|----------|---------|
| 🏠 Accueil | `home` | Dashboard principal | Orange |
| 🚨 Alerter | `warning` | Création alerte urgence | Rouge |
| 📍 Carte | `map` | Carte interactive | Vert |
| 👤 Profil | `person` | Gestion compte | Bleu |
| ⚙️ Admin* | `admin_panel` | Interface admin | Or |

*Visible uniquement pour les admins/modérateurs

### 🔔 Workflow Notifications

```mermaid
stateDiagram-v2
    [*] --> Reçue
    Reçue --> NonLue: Stockage local
    NonLue --> Lue: Tap notification
    NonLue --> Supprimée: Swipe delete
    Lue --> Supprimée: Action utilisateur
    
    Reçue --> ActionDirecte: Notification urgence
    ActionDirecte --> AppOuverte: Ouvre alerte
    
    note right of Reçue
        Types: 🚨 Urgence, ✅ Résolue,
        📍 Proximité, ⚖️ Modération,
        ℹ️ Système
    end note
```

---

## ⚖️ WORKFLOW MODÉRATEUR

### 🔍 Queue de Modération

```mermaid
graph TD
    A[Dashboard Modérateur] --> B[Queue Alertes Pendantes]
    B --> C{Analyse Alerte}
    
    C --> D[Alerte Légitime?]
    D -->|Oui| E[✅ APPROUVER]
    D -->|Non| F[❌ REJETER]
    D -->|Douteux| G[🚩 SIGNALER]
    
    E --> H[Alerte Publiée]
    F --> I[Alerte Rejetée + Raison]
    G --> J[Escalade Admin]
    
    H --> K[Notification Créateur]
    I --> L[Notification Rejet]
    J --> M[Review Admin Requis]
    
    B --> N[Actions en Lot]
    N --> O[Bulk Approve]
    N --> P[Bulk Reject]
```

### 📊 Métriques Modération

| Métrique | API Endpoint | Description |
|----------|--------------|-------------|
| **Alertes Pendantes** | `GET /moderation/pending` | Alertes en attente de validation |
| **Alertes Signalées** | `GET /moderation/reported-alerts` | Alertes signalées par les utilisateurs |
| **Historique Actions** | `GET /moderation/history/:id` | Historique des actions de modération |
| **Stats Performance** | `GET /moderation/stats` | Performance du modérateur |

---

## 🛡️ WORKFLOW ADMINISTRATEUR

### 📈 Dashboard Admin Complet

```mermaid
graph TB
    A[Dashboard Admin] --> B[Métriques Temps Réel]
    A --> C[Gestion Utilisateurs]
    A --> D[Gestion Système]
    A --> E[Analytics IA]
    
    B --> B1[Stats Utilisateurs]
    B --> B2[Stats Alertes]
    B --> B3[Stats Modération]
    B --> B4[Santé Système]
    
    C --> C1[Liste Utilisateurs]
    C --> C2[Bannir/Débannir]
    C --> C3[Export Données]
    
    D --> D1[Logs Système]
    D --> D2[Métriques Performance]
    D --> D3[Configuration]
    
    E --> E1[Analyse Comportementale]
    E --> E2[Détection Attaques]
    E --> E3[Zones à Risque]
```

### 🚀 Actions Administratives

| Action | API | Description |
|--------|-----|-------------|
| **Diffusion Urgence** | `POST /notifications/broadcast` | Message à tous les utilisateurs |
| **Export Utilisateurs** | `GET /admin/export/users` | Export CSV des utilisateurs |
| **Export Alertes** | `GET /admin/export/alerts` | Export CSV des alertes |
| **Analyse IA** | `GET /ai/detect-coordinated-attacks` | Détection d'attaques coordonnées |

---

## 🔄 WORKFLOW TECHNIQUE - États BLoC

### 🔐 AuthBloc Workflow

```mermaid
stateDiagram-v2
    [*] --> Initial
    Initial --> Loading: CheckAuthRequested
    Loading --> Authenticated: Token Valid
    Loading --> Unauthenticated: No Token/Invalid
    Loading --> BiometricRequired: Token Valid + Biometric Enabled
    
    Unauthenticated --> Loading: LoginRequested
    Unauthenticated --> Loading: RegisterRequested
    
    BiometricRequired --> Loading: BiometricAuthRequested
    BiometricRequired --> Unauthenticated: BiometricFailed
    
    Authenticated --> Loading: LogoutRequested
    Authenticated --> Loading: TokenRefreshRequested
    Authenticated --> Unauthenticated: TokenExpired
    
    Loading --> Error: API Error
    Error --> Loading: Retry
    Error --> Unauthenticated: Fatal Error
```

### 🚨 AlertsBloc Workflow

```mermaid
stateDiagram-v2
    [*] --> Initial
    Initial --> Loading: GetAlerts
    Loading --> Loaded: Success
    Loading --> Error: API Error
    
    Loaded --> CreatingAlert: CreateAlert
    CreatingAlert --> AlertCreated: Success
    CreatingAlert --> Error: Creation Failed
    
    AlertCreated --> Loading: Refresh List
    
    Loaded --> UpdatingStatus: UpdateAlertStatus
    UpdatingStatus --> StatusUpdated: Success
    StatusUpdated --> Loading: Refresh
    
    Error --> Loading: Retry
```

### 🔔 NotificationsBloc Workflow

```mermaid
stateDiagram-v2
    [*] --> Initial
    Initial --> Loading: GetNotifications
    Loading --> Loaded: Success
    
    Loaded --> MarkingRead: MarkAsRead
    MarkingRead --> MarkedRead: Success
    MarkedRead --> Loaded: Update State
    
    Loaded --> MarkingAllRead: MarkAllAsRead
    MarkingAllRead --> AllMarkedRead: Success
    AllMarkedRead --> Loaded: Update State
    
    Loaded --> Deleting: DeleteNotification
    Deleting --> Deleted: Success
    Deleted --> Loaded: Update State
```

---

## 🌐 WORKFLOW API - Intégration Complète

### 🔗 Mapping Endpoints par Fonctionnalité

#### 🔐 Authentification (5 endpoints)
```
POST /auth/register      → Inscription utilisateur
POST /auth/login         → Connexion utilisateur
POST /auth/refresh       → Rafraîchir tokens JWT
POST /auth/logout        → Déconnexion
GET  /auth/profile       → Profil utilisateur connecté
```

#### 👤 Gestion Utilisateurs (4 endpoints)
```
GET    /users/me              → Mes informations
PATCH  /users/me              → Mettre à jour profil
PATCH  /users/me/location     → Mettre à jour position
PATCH  /users/me/fcm-token    → Mettre à jour token push
GET    /users/nearby          → Utilisateurs à proximité
```

#### 🚨 Système d'Alertes (6 endpoints)
```
POST   /alerts               → Créer alerte (multipart/form-data)
GET    /alerts               → Liste alertes (pagination + filtres)
GET    /alerts/my            → Mes alertes
GET    /alerts/nearby        → Alertes à proximité (lat/lng/radius)
GET    /alerts/:id           → Détail alerte
PATCH  /alerts/:id/status    → Changer statut alerte
POST   /alerts/:id/share     → Partager alerte
```

#### 🔔 Notifications (5 endpoints)
```
GET    /notifications                 → Liste notifications
GET    /notifications/unread-count    → Nombre non lues
PATCH  /notifications/:id/read       → Marquer comme lue
PATCH  /notifications/mark-all-read  → Tout marquer comme lu
DELETE /notifications/:id            → Supprimer notification
```

#### 🤖 Intelligence Artificielle (8 endpoints)
```
POST /ai/analyze-alert              → Analyser alerte (admin/modérateur)
GET  /ai/analyze-user-behavior/:id  → Comportement user (admin/modérateur)
GET  /ai/my-behavior-analysis       → Ma propre analyse
POST /ai/translate                  → Traduire texte
GET  /ai/detect-language           → Détecter langue
GET  /ai/supported-languages       → Langues supportées
GET  /ai/detect-coordinated-attacks → Attaques coordonnées (admin/modérateur)
GET  /ai/predicted-hotspots        → Zones à risque (admin/modérateur)
```

#### ⚙️ Administration (10 endpoints)
```
GET /admin/dashboard          → Métriques tableau de bord
GET /admin/system-health      → Santé système
GET /admin/statistics/users   → Stats utilisateurs
GET /admin/statistics/alerts  → Stats alertes
GET /admin/statistics/moderation → Stats modération
GET /admin/export/users       → Export utilisateurs
GET /admin/export/alerts      → Export alertes
GET /admin/logs/recent        → Logs récents
GET /admin/alerts/flagged     → Alertes signalées
GET /admin/performance/metrics → Métriques performance
```

#### ⚖️ Modération (14 endpoints)
```
GET  /moderation/queue            → Queue modération
POST /moderation/action           → Créer action de modération
GET  /moderation/pending          → Alertes en attente
GET  /moderation/history/:id      → Historique modération
POST /moderation/bulk-approve     → Approuver en lot
POST /moderation/bulk-reject      → Rejeter en lot
GET  /moderation/pending-alerts   → Alertes pendantes
GET  /moderation/reported-alerts  → Alertes signalées
GET  /moderation/stats           → Stats modération
GET  /moderation/approve/:id     → Approuver alerte
GET  /moderation/reject/:id      → Rejeter alerte
GET  /moderation/report/:id      → Signaler alerte
GET  /moderation/dismiss-report/:id → Rejeter signalement
DELETE /moderation/delete/:id    → Supprimer alerte
```

#### 📡 Diffusion (2 endpoints)
```
POST /notifications/broadcast       → Diffuser à tous
POST /notifications/system-message  → Message système ciblé
```

---

## 📍 WORKFLOW GÉOLOCALISATION

### 🌍 Service de Localisation

```mermaid
sequenceDiagram
    participant App as Application
    participant GPS as Service GPS
    participant API as Backend
    participant BG as Background Service
    
    App->>GPS: Demander permissions
    GPS-->>App: Permissions accordées
    
    App->>GPS: getCurrentPosition()
    GPS-->>App: Position actuelle
    
    App->>API: PATCH /users/me/location
    API-->>App: Position mise à jour
    
    Note over BG: Tracking en arrière-plan
    BG->>GPS: Position périodique (5min)
    BG->>API: Mise à jour silencieuse
    
    Note over App: Proximité d'alertes
    API->>App: GET /alerts/nearby
    App->>App: Notifications proximité
```

### 📊 Calculs de Proximité

| Fonction | Utilisation | Précision |
|----------|-------------|-----------|
| **Haversine** | Distance entre 2 points | ±10m |
| **Géofencing** | Zone de 1km autour alertes | Temps réel |
| **Bearing** | Direction vers alerte | Navigation |

---

## 🔔 WORKFLOW NOTIFICATIONS PUSH

### 📨 Types de Notifications

```mermaid
graph LR
    A[Notification Reçue] --> B{Type?}
    
    B -->|🚨 kidnapping| C[Vibration Urgence]
    B -->|✅ found| D[Vibration Succès]  
    B -->|📍 nearby| E[Vibration Standard]
    B -->|⚖️ moderation| F[Vibration Douce]
    B -->|ℹ️ system| G[Son Standard]
    
    C --> H[Son Alarme + Écran Plein]
    D --> I[Son Succès + Badge]
    E --> J[Son Notification + Badge]
    F --> K[Son Doux + Badge]
    G --> L[Notification Simple]
    
    H --> M[Action: Ouvrir Carte]
    I --> N[Action: Voir Alerte]
    J --> O[Action: Voir Proximité]
    K --> P[Action: Interface Modération]
    L --> Q[Action: Voir Message]
```

### 🎯 Topics Firebase

| Topic | Audience | Utilisation |
|-------|----------|-------------|
| **alerts** | Tous les utilisateurs | Nouvelles alertes |
| **emergency** | Tous les utilisateurs | Alertes critiques |
| **moderation** | Modérateurs uniquement | Actions de modération |
| **admin** | Administrateurs uniquement | Messages admin |
| **region_abidjan** | Utilisateurs Abidjan | Alertes géolocalisées |

---

## 🔒 WORKFLOW SÉCURITÉ

### 🛡️ Authentification & Autorisation

```mermaid
graph TB
    A[Requête API] --> B[Token JWT Présent?]
    B -->|Non| C[401 Unauthorized]
    B -->|Oui| D[Token Valide?]
    
    D -->|Non| E{Refresh Token Valide?}
    D -->|Oui| F[Vérifier Permissions]
    
    E -->|Non| C
    E -->|Oui| G[Générer Nouveau Token]
    G --> F
    
    F --> H{Rôle Autorisé?}
    H -->|Non| I[403 Forbidden]
    H -->|Oui| J[Exécuter Requête]
    
    J --> K[Response + Log]
```

### 🔐 Gestion des Tokens

| Type | Durée | Stockage | Auto-Refresh |
|------|-------|----------|--------------|
| **Access Token** | 15 minutes | Memory | ✅ Automatique |
| **Refresh Token** | 7 jours | Secure Storage | ❌ Manuel |
| **Biometric Key** | Permanent | Keychain | ✅ Au démarrage |

---

## 📊 WORKFLOW ANALYTICS & IA

### 🤖 Analyse Comportementale

```mermaid
graph TD
    A[Action Utilisateur] --> B[Collecte Données]
    B --> C[Analyse IA Backend]
    C --> D{Comportement Suspect?}
    
    D -->|Non| E[Score Confiance +]
    D -->|Oui| F[Score Confiance -]
    
    F --> G{Score < Seuil?}
    G -->|Oui| H[🚩 Signalement Auto]
    G -->|Non| I[Surveillance Renforcée]
    
    H --> J[Queue Modération]
    I --> K[Analyse Continue]
    E --> K
    
    J --> L[Review Humaine]
    L --> M[Action Corrective]
```

### 📈 Métriques Collectées

| Métrique | Fréquence | Utilisation |
|----------|-----------|-------------|
| **Temps de création alerte** | Temps réel | Optimisation UX |
| **Taux de fausses alertes** | Quotidien | Score utilisateur |
| **Zones d'activité** | Temps réel | Prédiction hotspots |
| **Patterns temporels** | Hebdomadaire | Détection anomalies |

---

## 🎯 WORKFLOW OPTIMISATION UX

### ⚡ Performance Temps Réel

```mermaid
graph LR
    A[Action Utilisateur] --> B[Feedback Immédiat]
    B --> C[Vibration/Son]
    C --> D[Animation Visuelle]
    D --> E[Requête API]
    E --> F[Mise à jour UI]
    
    B --> G[Loading State]
    G --> H[Progress Indicator]
    H --> F
    
    F --> I[Success State]
    F --> J[Error State]
    
    I --> K[Confimation Visuelle]
    J --> L[Retry Mechanism]
```

### 🎨 Accessibilité Universelle

| Fonctionnalité | Implémentation | Bénéficiaires |
|----------------|----------------|---------------|
| **TalkBack/VoiceOver** | Semantic labels | Malvoyants |
| **Contraste Élevé** | Thème automatique | Malvoyants |
| **Texte Large** | Taille scalable | Seniors |
| **Vibrations** | Patterns différenciés | Malentendants |
| **Interface Simple** | Navigation linéaire | Enfants |

---

## 🔄 WORKFLOW DONNÉES - Cycle de Vie

### 📈 Cycle de Vie d'une Alerte

```mermaid
stateDiagram-v2
    [*] --> Créée
    Créée --> Pendante: Soumission modération
    Pendante --> Active: Validation modérateur
    Pendante --> Rejetée: Rejet modérateur
    
    Active --> Investigating: Enquête en cours
    Active --> Resolved: Personne retrouvée
    Active --> Cancelled: Fausse alerte
    
    Investigating --> Resolved: Enquête concluante
    Investigating --> Cancelled: Enquête non concluante
    
    Resolved --> [*]: Archivage
    Cancelled --> [*]: Archivage
    Rejetée --> [*]: Suppression
    
    note right of Active
        🚨 Notifications push
        📍 Visible sur carte
        🔍 Recherche active
    end note
```

### 💾 Gestion des Données

| Type | Stockage | Rétention | Backup |
|------|----------|-----------|--------|
| **Alertes Actives** | PostgreSQL | Illimitée | Quotidien |
| **Photos** | S3/CloudStorage | 2 ans | Hebdomadaire |
| **Logs Système** | ElasticSearch | 90 jours | Temps réel |
| **Analytics** | InfluxDB | 1 an | Quotidien |
| **Cache** | Redis | 24h | Aucun |

---

## 🚀 WORKFLOW DÉPLOIEMENT

### 📱 Pipeline CI/CD

```mermaid
graph LR
    A[Git Push] --> B[Tests Unitaires]
    B --> C[Tests d'Intégration]
    C --> D[Build Flutter]
    D --> E[Tests E2E]
    E --> F{Branch?}
    
    F -->|develop| G[Deploy Staging]
    F -->|main| H[Deploy Production]
    
    G --> I[Tests Manuels]
    I --> J[Feedback QA]
    
    H --> K[Release APK/IPA]
    K --> L[Store Deployment]
```

### 🌍 Environnements

| Environnement | URL API | Base de données | Notifications |
|---------------|---------|-----------------|---------------|
| **Development** | `localhost:3000` | PostgreSQL local | Firebase Test |
| **Staging** | `staging-api.alerteci.gov.ci` | PostgreSQL staging | Firebase Test |
| **Production** | `api.alerteci.gov.ci` | PostgreSQL cluster | Firebase Prod |

---

## 📋 CHECKLIST WORKFLOW COMPLET

### ✅ Fonctionnalités Critiques
- [x] **Création alerte en 2 taps**
- [x] **Géolocalisation automatique**
- [x] **Notifications push urgence**
- [x] **Interface accessible seniors/enfants**
- [x] **Authentification biométrique**
- [x] **Modération en temps réel**
- [x] **Dashboard administrateur**
- [x] **Analytics IA comportementale**

### ✅ Intégrations Techniques
- [x] **52 endpoints API implémentés**
- [x] **BLoC state management complet**
- [x] **Clean Architecture respectée**
- [x] **Gestion erreurs robuste**
- [x] **Cache et performance optimisés**
- [x] **Sécurité renforcée (JWT + biométrie)**

### ✅ Expérience Utilisateur
- [x] **Design aux couleurs ivoiriennes**
- [x] **Feedback haptique différencié**
- [x] **Animations fluides 60fps**
- [x] **Support hors-ligne basique**
- [x] **Accessibilité WCAG compliant**

---

## 🎯 CONCLUSION

L'application **Alerte Enlèvement CI** propose un workflow complet et optimisé pour la gestion d'urgences en Côte d'Ivoire. Chaque interaction utilisateur a été pensée pour la rapidité, la simplicité et l'accessibilité universelle.

**🚨 MISSION ACCOMPLIE : Sauver des vies en 2 taps ! 🇨🇮**