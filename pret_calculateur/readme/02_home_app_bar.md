# 🧩 Étape 02 — Widget `HomeAppBar` (AppBar personnalisée)

## 📁 Fichier à créer
```
lib/features/ui/home/widgets/home_app_bar.dart
```

---

## 🎨 Design visuel

L'AppBar contient :
- Une **ligne teal** en haut (bordure)
- Le texte **"CALCULATEUR INTELLIGENT DE"** → petit, teal, lettres espacées
- Le texte **"Prêt"** → gras, noir, taille moyenne
- Le texte **"en toute fiabilité"** → très gras, noir, grande taille

---

## 💻 Code complet

```dart
import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      // Ligne teal en haut de l'AppBar
      shape: const Border(
        top: BorderSide(
          color: Color(0xFF00BFA5), // couleur teal
          width: 4,
        ),
      ),
      // Le contenu textuel de l'AppBar
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ligne 1 : "CALCULATEUR INTELLIGENT DE"
          Text(
            'CALCULATEUR INTELLIGENT DE',
            style: TextStyle(
              color: Color(0xFF00BFA5), // teal
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 2),
          // Ligne 2 : "Prêt"
          Text(
            'Prêt',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Ligne 3 : "en toute fiabilité"
          Text(
            'en toute fiabilité',
            style: TextStyle(
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
      // Hauteur totale de notre AppBar personnalisée
      toolbarHeight: 100,
    );
  }

  // Obligatoire pour PreferredSizeWidget
  @override
  Size get preferredSize => const Size.fromHeight(100);
}
```

---

## 🔍 Explication des concepts

### `PreferredSizeWidget`
Flutter a besoin de connaître la **hauteur** d'une AppBar à l'avance.
En implémentant `PreferredSizeWidget`, on lui dit :
> "Mon widget fait 100px de haut"

```dart
@override
Size get preferredSize => const Size.fromHeight(100);
```

### `implements` vs `extends`
- `extends AppBar` → on hérite d'AppBar directement
- `implements PreferredSizeWidget` → on **promet** de fournir `preferredSize`

Ici on `extends StatelessWidget` + `implements PreferredSizeWidget` pour garder un contrôle total sur le build.

### `shape: Border(...)`
La propriété `shape` de l'AppBar permet de lui donner une forme personnalisée.
On l'utilise ici pour ajouter une **bordure teal** en haut uniquement.

### `toolbarHeight: 100`
Par défaut une AppBar fait 56px. On l'agrandit à 100px pour que nos 3 lignes de texte rentrent bien.

---

## 📲 Comment l'utiliser dans `main.dart` ou ta `HomeScreen`

```dart
Scaffold(
  appBar: HomeAppBar(), // ← ici
  body: ...,
)
```

---

## 🔜 Prochaine étape
Dis-moi ce qu'on ajoute ensuite dans la page principale !
