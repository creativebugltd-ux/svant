# Svanta

Daily practice and living tradition — a cross-platform (Flutter) app for aartis,
stotras and mantras, the meaning behind them, and a lifestyle brand around it.
See the founding brief for concept, monetisation and roadmap.

Working name: **Svanta** (स्वान्त, "one's own inner heart"). Package id: `com.svanta.app`.

## Structure

Feature-first. Each capability is a folder under `lib/features/`.

```
lib/
  core/
    router/      go_router config
    theme/       colour + type foundations (from the brief)
  features/
    home/        two-tab shell (Library, Favourites)
    aarti/       domain / data / application / presentation
    favorites/   locally-persisted favourites (shared_preferences)
assets/
  data/aartis.json   seed collection (5 aartis; grows / moves to a backend later)
```

State management: Riverpod. Navigation: go_router.

## Run

```bash
flutter pub get
flutter run                 # pick a device, or:
flutter run -d chrome       # web preview, no Android device needed
```

## Check

```bash
flutter analyze
flutter test
```
