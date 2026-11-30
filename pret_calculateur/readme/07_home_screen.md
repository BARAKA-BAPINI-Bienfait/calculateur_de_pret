# 🏠 Étape 07 — `home_screen.dart` (fond + police)

## 📁 Fichier à créer
```
lib/features/ui/home/home_screen.dart
```

---

## 💻 Code — `home_screen.dart`

```dart
import 'package:flutter/material.dart';
import '../../../config/app_color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: const DefaultTextStyle(
        style: TextStyle(
          fontFamily: 'Inter',
          color: AppColor.black,
        ),
        child: SizedBox.shrink(), // ← on remplira ça ensemble
      ),
    );
  }
}
```

---

## 💻 Code mis à jour — `main.dart`

```dart
import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'features/ui/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculateur de Prêt',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
```

---

## 🔍 Explication

### `backgroundColor: AppColor.background`
Définit la couleur de fond du `Scaffold` = toute la page.
On utilise `AppColor.background` (blanc) centralisé dans `app_color.dart`.

### `DefaultTextStyle`
Applique un style de texte **par défaut** à tous les widgets enfants.
Ainsi tous les `Text(...)` dans le body héritent automatiquement de :
- `fontFamily: 'Inter'`
- `color: AppColor.black`

> **Note :** La police `Inter` est déjà déclarée dans `AppTheme.lightTheme` (via `fontFamily: 'Inter'`).
> Le `DefaultTextStyle` ici est un **filet de sécurité** pour s'assurer qu'elle s'applique partout dans le body.

### Pourquoi `HomeScreen` dans son propre fichier ?
On supprime la classe `HomeScreen` temporaire de `main.dart`.
Le `main.dart` doit rester **le plus court possible** — juste le démarrage de l'app.

---

## 🔜 Prochaine étape
Dis-moi ce qu'on ajoute dans le body !
