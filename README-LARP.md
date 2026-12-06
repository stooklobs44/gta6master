# gta6master on larp 1.1.8

[Français plus bas](#français)

This fork of [oakboat/gta6master](https://github.com/oakboat/gta6master) adds one fix so the trainer does not crash the game under **larp 1.1.8**: native calls run under a fault guard, so a call that faults in game code is skipped and logged instead of killing the process. Everything else is upstream gta6master.

Tested: about one hour of Story Mode on larp 1.1.8 with the Xbox build 1.0.2.1, 28 vehicle spawns, no crash. Not every feature has been tried.

No game files and no larp files are included. You need your own working larp setup.

## Install

1. Download the zip from the Releases page and extract it anywhere (for example into a `mod-menu` folder next to `larp.exe`).
2. Start the game with larp and get into Story Mode.
3. Run `attach-larp.cmd`. It finds `larp.exe` and injects the menu. You can also run `gta6master.exe` and pick the larp window.
4. In game, press **F5** or **Insert** to open the menu, **Esc** to close it.

If Windows Defender or SmartScreen complains: the DLL is injected into another process, which antivirus software flags. The full source is in this repository; build it yourself if you prefer (see [README.md](README.md#building)).

## If it crashes

Send the end of the log (path shown on the **Session** tab) and what you clicked. Lines such as `Native 0x... faulted; call skipped` mean the guard caught a fault; the game should keep running.

---

## Français

Ce fork de [oakboat/gta6master](https://github.com/oakboat/gta6master) ajoute un correctif pour que le trainer ne fasse plus crasher le jeu sous **larp 1.1.8** : un appel au jeu qui plante est annulé et noté dans le log au lieu de fermer le jeu. Le reste est gta6master d'origine.

Testé : environ 1 h en mode histoire sur larp 1.1.8 avec le build Xbox 1.0.2.1, 28 véhicules spawnés, aucun crash. Toutes les fonctions n'ont pas été essayées.

Aucun fichier du jeu ni de larp n'est fourni : il faut ton propre larp qui marche.

### Installation

1. Télécharge le zip dans Releases et extrais-le où tu veux (par exemple dans un dossier `mod-menu` à côté de `larp.exe`).
2. Lance le jeu avec larp et entre en mode histoire.
3. Lance `attach-larp.cmd` : il trouve `larp.exe` et injecte le menu. Tu peux aussi lancer `gta6master.exe` et choisir la fenêtre de larp.
4. En jeu : **F5** ou **Inser** ouvre le menu, **Échap** le ferme.

Si Defender ou SmartScreen râle : la DLL est injectée dans un autre processus, ce que les antivirus signalent. Tout le code source est dans ce dépôt ; compile-le toi-même si tu préfères.
