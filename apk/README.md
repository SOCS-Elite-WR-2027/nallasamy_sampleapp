# apk/

Release APKs for **LogicGames** (`com.logicgames.logic_games`) are copied here after a build. Generated artifacts — do not edit by hand.

```powershell
cd ..\Source-Code
flutter build apk --release
Copy-Item ..\Source-Code\build\app\outputs\flutter-apk\app-release.apk .\LogicGames-1.0.0.apk
```

Install on a connected phone with `adb install -r LogicGames-1.0.0.apk`, or with
`flutter install` from `Source-Code/`.

Release builds currently use the Flutter debug signing config. Configure a production
keystore before publishing to a store.
