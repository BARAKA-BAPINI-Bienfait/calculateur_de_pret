# 🎨 Étape 06 — Fichier des couleurs `app_colors.dart`

## 📁 Fichier à créer
```
lib/config/app_colors.dart
```

---

## 💻 Code complet — `app_colors.dart`

```dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // empêche l'instanciation

  // ═══════════════════════════════════════
  // COULEURS PRIMAIRES
  // ═══════════════════════════════════════
  static const Color primary      = Color(0xFF00BFA5);
  static const Color primaryDark  = Color(0xFF00897B);
  static const Color primaryLight = Color(0xFFB2DFDB);

  // ═══════════════════════════════════════
  // ARRIÈRE-PLANS
  // ═══════════════════════════════════════
  static const Color background   = Color(0xFFFFFFFF);
  static const Color surface      = Color(0xFFF5F5F5);
  static const Color cardBg       = Color(0xFFFAFAFA);

  // ═══════════════════════════════════════
  // TEXTES
  // ═══════════════════════════════════════
  static const Color textDark     = Color(0xFF1A1A1A);
  static const Color textGrey     = Color(0xFF757575);
  static const Color textLight    = Color(0xFFBDBDBD);

  // ═══════════════════════════════════════
  // ÉTATS
  // ═══════════════════════════════════════
  static const Color error        = Color(0xFFE53935);
  static const Color success      = Color(0xFF43A047);
  static const Color warning      = Color(0xFFFB8C00);

  // ═══════════════════════════════════════
  // DIVERS
  // ═══════════════════════════════════════
  static const Color divider      = Color(0xFFE0E0E0);
  static const Color shadow       = Color(0x1A000000);
  static const Color white        = Color(0xFFFFFFFF);
  static const Color transparent  = Colors.transparent;
}
```

---

## 💻 Code mis à jour — `app_theme.dart`

```dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',

    colorScheme: const ColorScheme.light(
      primary:   AppColors.primary,
      secondary: AppColors.primaryDark,
      surface:   AppColors.surface,
      error:     AppColors.error,
      onPrimary: AppColors.white,
      onSurface: AppColors.textDark,
    ),

    scaffoldBackgroundColor: AppColors.background,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textDark),
    ),

    textTheme: const TextTheme(
      displayLarge:   TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.textDark),
      displayMedium:  TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textDark),
      headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textDark),
      titleLarge:     TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textDark),
      bodyLarge:      TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textDark),
      bodyMedium:     TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textGrey),
      labelLarge:     TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        textStyle: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: 16),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      labelStyle: const TextStyle(color: AppColors.textGrey, fontFamily: 'Inter'),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
  );
}
```

---

## 🔍 Explication

### Pourquoi un fichier séparé pour les couleurs ?
Si demain tu veux changer le teal en bleu, tu modifies **un seul fichier** (`app_colors.dart`)
et **tout** l'app se met à jour automatiquement.

### `AppColors._()` — Constructeur privé
```dart
AppColors._();
```
Cela **interdit** d'écrire `AppColors()` par accident.
Toutes les couleurs sont `static`, donc on n'a jamais besoin d'une instance.

### Format des couleurs `0xFF...`
```
0xFF  → opacité (FF = 100% opaque)
00BFA5 → code hexadécimal de la couleur
```
Pour une couleur semi-transparente : `0x80000000` (50% noir)

### Couleurs d'état
| Couleur | Usage |
|---|---|
| `error` (rouge) | Champ invalide, message d'erreur |
| `success` (vert) | Calcul réussi, confirmation |
| `warning` (orange) | Avertissement (taux élevé, etc.) |

### Utilisation dans n'importe quel widget
```dart
import 'package:pret_calculateur/config/app_colors.dart';

Container(
  color: AppColors.primary,
  child: Text('Résultat', style: TextStyle(color: AppColors.white)),
)
```

---

## 🔜 Prochaine étape
Dis-moi ce qu'on continue !
