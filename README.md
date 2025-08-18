# Rowan

A small salon in Clapton. Cut, colour, the chair by the window. Card is the till.

![Landing](docs/landing.png)

The menu:

![Menu](docs/menu.png)

On the phone:

![Phone](docs/mobile.png)

## Run

```
cp .env.example apps/web/.env.local
cd apps/web && npm install && npm run dev
```

```
cd apps/mobile
flutter pub get
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

- `sasha@rowan.test` / `rowan-sasha` — guest
- `chair@rowan.test` / `rowan-chair` — staff
