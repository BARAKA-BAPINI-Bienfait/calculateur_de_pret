# 📦 Étape 01 — Configuration du `pubspec.yaml`

## 📄 Le fichier `pubspec.yaml`

C'est le fichier de configuration de tout projet Flutter/Dart. Il définit :
- Le **nom** de l'app
- La **version**
- Les **dépendances** (packages externes)
- Les **assets** (images, polices...)

---

## 📝 Code actuel

```yaml
name: pret_calculateur
description: "A new Flutter project."
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: ^3.14.0

dependencies:
  flutter:
    sdk: flutter
  material_ui: ^1.1.0
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0

flutter:
  uses-material-design: true
```

---

## 🔍 Explication ligne par ligne

| Clé | Explication |
|---|---|
| `name: pret_calculateur` | Le nom technique du projet Dart |
| `publish_to: 'none'` | Empêche la publication accidentelle sur pub.dev |
| `version: 1.0.0+1` | Version de l'app (1.0.0) + numéro de build (+1) |
| `sdk: ^3.14.0` | Version minimale de Dart requise |
| `flutter: sdk: flutter` | Dépendance Flutter de base (obligatoire) |
| `material_ui: ^1.1.0` | Package pour les composants Material Design |
| `cupertino_icons: ^1.0.8` | Icônes style iOS |
| `flutter_lints` | Règles de style/qualité de code (dev only) |
| `uses-material-design: true` | Active les icônes Material dans l'app |

---

## ⚠️ Note importante

Le `^` devant les versions signifie **"compatible avec"**.
- `^1.1.0` = accepte toute version `>= 1.1.0` et `< 2.0.0`

---

## 🔜 Prochaine étape

Nous allons créer nos **dépendances MVVM** (ex: `riverpod` ou `provider` pour la gestion d'état).
