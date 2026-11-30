# 🔤 Étape 03 — Police locale Inter

## 📁 Structure à créer

```
pret_calculateur/
└── fonts/
    ├── Inter-Regular.ttf
    ├── Inter-Medium.ttf
    ├── Inter-SemiBold.ttf
    ├── Inter-Bold.ttf
    ├── Inter-ExtraBold.ttf
    └── Inter-Black.ttf
```

> Mets uniquement les fichiers `.ttf` que tu possèdes réellement.

---

## 💻 Code — `pubspec.yaml` (section `flutter:`)

```yaml
flutter:
  uses-material-design: true

  fonts:
    - family: Inter
      fonts:
        - asset: fonts/Inter-Regular.ttf
        - asset: fonts/Inter-Medium.ttf
          weight: 500
        - asset: fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: fonts/Inter-Bold.ttf
          weight: 700
        - asset: fonts/Inter-ExtraBold.ttf
          weight: 800
        - asset: fonts/Inter-Black.ttf
          weight: 900
```

---

## 💻 Code — `main.dart` (appliquer la police globalement)

```dart
MaterialApp(
  theme: ThemeData(
    fontFamily: 'Inter',
  ),
  home: ...,
)
```

---

## 🔍 Explication

### Les `weight` (graisses) pour Inter

| Valeur | Nom Inter | Utilisation |
|---|---|---|
| `400` (défaut) | Regular | Texte courant |
| `500` | Medium | Légèrement accentué |
| `600` | SemiBold | Sous-titres |
| `700` | Bold | Titres |
| `800` | ExtraBold | Grands titres |
| `900` | Black | Affichage / Hero text |

### Comment utiliser un poids spécifique dans le code ?

```dart
Text(
  'en toute fiabilité',
  style: TextStyle(
    fontWeight: FontWeight.w900, // → utilise Inter-Black.ttf automatiquement
  ),
)
```

### `fontFamily: 'Inter'` dans le thème
En le déclarant dans `ThemeData`, **tous les textes** de l'app utilisent Inter par défaut,
sans avoir à écrire `fontFamily: 'Inter'` sur chaque `TextStyle`.

---

## ⚠️ Après modification du `pubspec.yaml`

```bash
flutter pub get
```

Faire un **Hot Restart** (pas Hot Reload) pour que la police s'applique.

---

## 🔜 Prochaine étape
Dis-moi ce qu'on continue !
