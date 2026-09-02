# Svānt

Daily practice and living tradition — a cross-platform (Flutter) app for aartis,
stotras and mantras, the meaning behind them, and a lifestyle brand around it.
See the founding brief for concept, monetisation and roadmap.

Working name: **Svānt** (from Sanskrit स्वान्त *svānta*, "one's own inner heart";
final schwa dropped). Package id: `com.svant.app`. The Dart package is `svant`;
the brand is written with the macron, ASCII `svant` for identifiers.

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
  data/aartis.json   seed collection (61 texts migrated from the legacy app;
                     regenerate via tool/import_legacy_aartis.dart)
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
