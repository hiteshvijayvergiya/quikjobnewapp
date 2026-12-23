# QuikJob app (v2)

Flutter app for Android and iOS. It talks to the v2 API (`../api`) the same way the web does:
JSON `{data}` / `{error}`, a Bearer session token (sign-in sends `client: android|ios`), labels from
`/v1/meta/enums`, limits and patterns from `/v1/settings/public`.

Built with the system Flutter 3.50.1 / Dart 3.14.

## Run

```sh
flutter pub get
# emulator: the API on this PC is 10.0.2.2:4000 (the default)
flutter run --dart-define-from-file=config/dev.json
# real phone on the same wifi: copy config/lan.example.json to config/lan.json and put this PC's IP in it
flutter run --dart-define-from-file=config/lan.json
```

Debug builds allow plain http (dev API); release builds are https-only. There is no prod config yet.
`SITE_URL` (default `https://quikjob.in`, like the web's) is the website that shared links point to, e.g. the invite link.

## Files that are not in git

This app replaces the live one (`quikjobapp`), so it uses that app's own files. On a new computer copy them from there:

| File | For | Without it |
|---|---|---|
| `android/app/google-services.json` | push (Firebase project of the live app) | builds and runs, push off |
| `android/key.properties`, `android/app/quikjob.jks` | signing a release; Play accepts updates only with this key | release is signed with debug keys, Play refuses it |

Push needs the API too: `FCM_SERVICE_ACCOUNT_FILE` and `OUTBOX_PUSH_TRANSPORT=fcm` in `api/.env`. Code: `lib/features/notifications/push*.dart`.
Android only for now; the Firebase project has no iOS app.

## Check

```sh
flutter analyze
flutter test
flutter build apk --debug --dart-define-from-file=config/dev.json
```

## Layout

```
lib/
  main.dart              start: shared preferences, ProviderScope
  app/                   app widget, router (go_router), providers, build config, theme mode
  core/
    analytics/           Tracker: queued usage events (views, searches) to POST /v1/events, props as EVENT_PROPS in shared
    api/                 ApiClient (envelope, errors, retry, logging), ApiException + ApiErrorCode, token store
    config/              enum registry, public settings, cached loader (API -> device copy -> bundled copy)
    validation/          the shared Zod rules, mirrored with the same messages
    ui/                  theme from the prototype tokens, QjIcon (shared SVG icons), common widgets, paged list
  features/<name>/       one folder per feature: repository + screens
assets/fallback/         bundled enums.json and public_settings.json for a first start offline
tool/gen_icons.dart      regenerates lib/core/ui/icons.g.dart from ../shared/src/react/icons-data.ts
```

## Keeping in step with shared

- Icons: `dart run tool/gen_icons.dart` after `shared/src/react/icons-data.ts` changes.
- Fallback copies: refresh `assets/fallback/*.json` from `/v1/meta/enums` and `/v1/settings/public` before a release.
  The app always prefers the live values; the copies only matter on a first start without network.
- The app id (`com.quikjob.quikjob`, the live Play listing) is in `android/gradle.properties`.
