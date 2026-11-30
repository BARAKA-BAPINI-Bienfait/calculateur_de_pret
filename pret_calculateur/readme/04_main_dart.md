# 🚀 Étape 04 — `main.dart`

## 📁 Fichier
```
lib/main.dart
```

---

## 💻 Code complet

```dart
import 'package:flutter/material.dart';
import 'features/ui/home/widgets/home_app_bar.dart';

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
      theme: ThemeData(
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00BFA5),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: HomeAppBar(),
      body: SizedBox.shrink(), // ← on remplira ça ensemble
    );
  }
}
```

---

## 🔍 Explication

### `void main() => runApp(const MyApp())`
Le point d'entrée de toute app Flutter. `runApp` prend un widget et l'affiche à l'écran.

### `MaterialApp`
Le widget racine qui configure toute l'application :

| Propriété | Rôle |
|---|---|
| `title` | Nom affiché dans le switcher d'apps |
| `debugShowCheckedModeBanner: false` | Cache le bandeau rouge "DEBUG" |
| `theme` | Thème global (couleurs, polices...) |
| `home` | L'écran affiché au démarrage |

### `ThemeData`

| Propriété | Rôle |
|---|---|
| `fontFamily: 'Inter'` | Applique Inter sur **tous** les textes de l'app |
| `ColorScheme.fromSeed(...)` | Génère une palette cohérente à partir d'une couleur de base (teal) |
| `useMaterial3: true` | Active le design Material 3 (le plus récent) |

### `HomeScreen`
Classe temporaire dans `main.dart` — on la déplacera dans :
```
lib/features/ui/home/home_screen.dart
```
quand on commencera à construire le body.

### `SizedBox.shrink()`
Un widget vide qui ne prend aucun espace. Placeholder en attendant le vrai contenu.

---

## 🔜 Prochaine étape
On commence à remplir le `body` de `HomeScreen` !
