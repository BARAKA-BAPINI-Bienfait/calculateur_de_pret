# 🎨 Étape 06 (final) — Palette de couleurs `app_color.dart`

## 📁 Fichier
```
lib/config/app_color.dart
```

---

## 💻 Code — `app_color.dart`

```dart
import 'package:flutter/material.dart';

class AppColor {
  AppColor._(); // empêche l'instanciation

  static const Color background     = Color(0xFFFFFFFF);
  static const Color primaryText    = Color(0xFF1EAC84);
  static const Color bouton         = Color(0xFF49858E);
  static const Color infobackground = Color(0xFFAEBEC2);
  static const Color champtext      = Color(0xFFFFFFFF);
  static const Color black          = Color(0xFF000000);
  static const Color error          = Color(0xFFE53935);
}
```

---

## 💻 Code mis à jour — `app_theme.dart`

```dart
import 'package:flutter/material.dart';
import 'app_color.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',

    colorScheme: const ColorScheme.light(
      primary:   AppColor.primaryText,
      secondary: AppColor.bouton,
      surface:   AppColor.infobackground,
      error:     AppColor.error,
      onPrimary: AppColor.champtext,
      onSurface: AppColor.black,
    ),

    scaffoldBackgroundColor: AppColor.background,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.background,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColor.black),
    ),

    textTheme: const TextTheme(
      displayLarge:   TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColor.black),
      displayMedium:  TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColor.black),
      headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColor.black),
      titleLarge:     TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColor.black),
      bodyLarge:      TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColor.black),
      bodyMedium:     TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColor.infobackground),
      labelLarge:     TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColor.champtext),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.bouton,
        foregroundColor: AppColor.champtext,
        textStyle: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: 16),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: AppColor.infobackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: AppColor.primaryText, width: 2),
      ),
      labelStyle: TextStyle(color: AppColor.black, fontFamily: 'Inter'),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
  );
}
```

---

## 💻 Code mis à jour — `home_app_bar.dart`

```dart
import 'package:flutter/material.dart';
import '../../../../config/app_color.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.background,
      elevation: 0,
      shape: const Border(
        top: BorderSide(color: AppColor.primaryText, width: 4),
      ),
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CALCULATEUR INTELLIGENT DE',
            style: TextStyle(
              color: AppColor.primaryText,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Prêt',
            style: TextStyle(color: AppColor.black, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            'en toute fiabilité',
            style: TextStyle(color: AppColor.black, fontSize: 22, fontWeight: FontWeight.w900),
          ),
        ],
      ),
      toolbarHeight: 100,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(100);
}
```

---

## 🔍 Explication de ta palette

| Nom | Couleur | Usage |
|---|---|---|
| `background` | ⬜ Blanc | Fond général de l'app |
| `primaryText` | 🟢 Vert/Teal `#1EAC84` | Titres, accents, bordure AppBar |
| `bouton` | 🔵 Bleu-gris `#49858E` | Boutons principaux |
| `infobackground` | 🩶 Gris-bleu `#AEBC2` | Fond des cartes info, champs |
| `champtext` | ⬜ Blanc | Texte sur bouton, sur fond foncé |
| `black` | ⬛ Noir | Texte principal |
| `error` | 🔴 Rouge | Messages d'erreur |

### ⚠️ Pourquoi `AppColor` et pas `AppTheme` ?
On a deux fichiers dans `config/` :
- `app_color.dart` → classe `AppColor` (les couleurs)
- `app_theme.dart` → classe `AppTheme` (le thème Flutter complet)

Si les deux s'appelaient `AppTheme`, Dart ne saurait pas lequel utiliser → **erreur de compilation**.

---

## 🔜 Prochaine étape
Dis-moi ce qu'on continue !
