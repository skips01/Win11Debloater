# Guide d'utilisation (Français)

> Ce guide a été traduit avec l'IA. En cas de doute, le [README en anglais](../../README.md) fait foi. Les corrections sont les bienvenues.

Scripts de nettoyage (debloat) et d'optimisation pour Windows 11, avec 3 profils :

| Profil | Pour |
|---|---|
| **Gaming** | PC de bureau gaming avec SSD (ex. i5-12400F / RTX 3060 Ti / 32 Go de RAM) |
| **Laptop** | N'importe quel portable. Le mode d'alimentation, la batterie et les températures ne sont pas modifiés |
| **Low-spec** | PC anciens ou peu puissants (4-8 Go de RAM, disque dur) |

Liste complète des modifications : [TWEAKS.md](../TWEAKS.md)

---

## Avant de lancer (une seule fois)

1. Appuyez sur Win, tapez « Créer un point de restauration » et ouvrez-le.
2. Dans l'onglet « Protection du système », le lecteur C: doit indiquer « Activé ».
3. S'il indique « Désactivé » : sélectionnez C: > Configurer... > « Activer la protection du système » > Appliquer > OK.

Le script essaie de l'activer lui-même, mais mieux vaut vérifier.

---

## Comment le lancer

1. Sur GitHub : bouton vert **Code** > **Download ZIP**, puis **extrayez** l'archive (ne lancez rien depuis l'intérieur du ZIP).
2. Double-cliquez sur **`START-HERE.bat`** et acceptez la demande administrateur. Si « Windows a protégé votre ordinateur » s'affiche : **Informations complémentaires > Exécuter quand même**.
3. Choisissez d'abord **Preview** (4, 5 ou 6) pour voir ce qui va changer. L'aperçu ne modifie rien.
4. Choisissez votre profil (1, 2 ou 3) et patientez 1 à 3 minutes.
5. **Redémarrez le PC** pour que toutes les modifications s'appliquent.

Vous pouvez aussi lancer directement les scripts des dossiers `gaming-highend`, `laptop-balanced` et `low-spec`.

---

## Ce qui se passe à chaque exécution

1. Un **point de restauration** est créé puis **vérifié**. En cas d'échec, le script demande avant de continuer.
2. Avant la première modification, la valeur d'origine est sauvegardée dans `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Tout est aussi écrit dans un journal dans `C:\ProgramData\WinDebloatToolkit\logs\`.

Vous pouvez le relancer sans risque : les valeurs d'origine de la sauvegarde ne sont jamais écrasées.

---

## Comment annuler

- **Revert** (menu 7, 8 ou 9, ou `Revert-<profil>.bat`) : remet exactement vos valeurs précédentes depuis la sauvegarde.
- **Restauration du système** : Win + R, tapez `rstrui`, Entrée, choisissez le point `WinDebloatToolkit before ...`.
- Les **applications supprimées** ne peuvent pas être réinstallées par Revert. Revert affiche la liste ; réinstallez celles que vous voulez depuis le Microsoft Store (ou utilisez la Restauration du système).

---

## Options avancées

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: affiche seulement ce qui changerait
- `-Skip network.nagle`: ignore le réglage réseau
- `-Skip input`: laisse l'accélération de la souris telle quelle

---

## Remarques importantes

- Les **effets visuels** n'augmentent pas les FPS en jeu ; ils rendent seulement le bureau plus réactif. Les polices restent lissées (ClearType).
- **SysMain/Superfetch** n'est désactivé qu'en Low-spec. Sur un SSD, le désactiver n'apporte rien.
- **Low-spec supprime les composants Xbox** : la Game Bar et la connexion Xbox dans certains jeux Game Pass (Forza, etc.) ne fonctionnent plus. Si vous les utilisez, choisissez Laptop ou lancez avec `-Skip apps.bloatware`.
- **Le réglage réseau (Nagle)** ne s'applique qu'aux cartes physiques (Ethernet/Wi-Fi), jamais à Docker/WSL/VPN.
- La **mise en veille prolongée** n'est désactivée que sur les PC de bureau (ignorée automatiquement sur les portables).
- Ensuite, Edge et les Paramètres peuvent afficher « Certains paramètres sont gérés par votre organisation ». C'est normal et disparaît après Revert.
- Jamais modifiés : Windows Update, Defender, pare-feu, pilotes, Microsoft Store.
