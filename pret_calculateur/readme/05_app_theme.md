# 🎨 Étape 05 (final) — `app_theme.dart` simplifié

## 📁 Fichier
```
lib/config/app_theme.dart
```

---

## 💻 Code — `app_theme.dart`

```dart
import 'package:flutter/material.dart';
import 'app_color.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColor.background,
  );
}
```

---

## 🔍 Explication

| Propriété | Valeur | Rôle |
|---|---|---|
| `useMaterial3` | `true` | Active le design Material 3 |
| `fontFamily` | `'Inter'` | Police par défaut sur **tous** les textes de l'app |
| `scaffoldBackgroundColor` | `AppColor.background` | Fond blanc sur toutes les pages |

### Pourquoi si simple ?
On ajoute au thème **au fur et à mesure** des besoins.
Inutile de tout déclarer d'avance — on enrichira `AppTheme` quand on créera les boutons, les champs de texte, etc.

---

## 🔜 Prochaine étape
Dis-moi ce qu'on continue !
