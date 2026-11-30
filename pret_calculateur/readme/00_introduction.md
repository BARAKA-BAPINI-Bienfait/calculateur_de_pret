# 📚 Documentation du projet — Calculateur de Prêt
> Chaque étape du développement est documentée ici, avec le code et son explication.

---

## 🗂️ Index des étapes

| Fichier | Contenu |
|---|---|
| `00_introduction.md` | Présentation du projet et structure |
| `01_pubspec.md` | Configuration des dépendances |
| *(à venir...)* | *(au fur et à mesure)* |

---

## 🎯 Objectif du projet

Construire un **calculateur de prêt immobilier** en Flutter avec l'architecture **MVVM + Clean Architecture**.

L'utilisateur pourra :
- Saisir le montant du prêt
- Saisir le taux d'intérêt annuel
- Saisir la durée (en mois ou en années)
- Voir la mensualité calculée
- Voir le coût total du crédit

---

## 🏗️ Structure du dossier `lib/`

```
lib/
├── config/                        → Thème, routes, constantes
├── features/
│   ├── data/
│   │   ├── repositories/          → Implémentations concrètes des repos
│   │   └── services/              → Sources de données (API, local, etc.)
│   ├── domain/
│   │   ├── entities/              → Modèles purs (ex: Loan)
│   │   ├── repositories/          → Interfaces / Contrats
│   │   └── usecase/               → Cas d'utilisation métier
│   └── ui/
│       ├── core/                  → Widgets réutilisables
│       └── home/
│           ├── view_models/       → Logique de présentation (ViewModel)
│           └── widgets/           → Composants visuels (View)
├── utils/                         → Helpers, formatters, validators
└── main.dart                      → Point d'entrée de l'application
```

---

## ⚡ Règle de base MVVM

```
Widget → ViewModel → UseCase → Repository (interface) → Repository (impl) → Service
```

Chaque couche ne connaît **que** sa voisine directe. Jamais un widget n'accède directement à une base de données.
