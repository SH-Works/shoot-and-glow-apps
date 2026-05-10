# iOS Flavor Setup

Xcode doesn't support flavors natively the way Android does. Flutter maps flavors to
**Xcode Schemes + Build Configurations**. Follow these steps once, inside Xcode.

---

## Step 1 — Open the project in Xcode

```bash
open ios/Runner.xcworkspace
```

---

## Step 2 — Create Build Configurations

In Xcode:  
`Runner` (project, not target) → `Info` tab → `Configurations`

Duplicate **Debug** and **Release** three times each:

| Configuration name   | Based on  |
|----------------------|-----------|
| `Debug-dev`          | Debug     |
| `Debug-staging`      | Debug     |
| `Debug-prod`         | Debug     |
| `Release-dev`        | Release   |
| `Release-staging`    | Release   |
| `Release-prod`       | Release   |

Delete the original plain `Debug` and `Release` if you want a clean setup,
or leave them as fallbacks.

---

## Step 3 — Create Schemes

`Product` menu → `Scheme` → `New Scheme…` → Target: `Runner`

Create three schemes:

| Scheme name          | Run config        | Archive config    |
|----------------------|-------------------|-------------------|
| `dev`                | `Debug-dev`       | `Release-dev`     |
| `staging`            | `Debug-staging`   | `Release-staging` |
| `prod`               | `Debug-prod`      | `Release-prod`    |

For each scheme:
1. `Edit Scheme…` → `Run` → `Info` → set **Build Configuration** to the matching one above.
2. `Edit Scheme…` → `Archive` → set **Build Configuration** accordingly.

---

## Step 4 — Set per-flavor Bundle ID and Display Name

Select the `Runner` **target** → `Build Settings` tab → search `PRODUCT_BUNDLE_IDENTIFIER`.

Set values per configuration:

| Configuration   | Bundle ID                              |
|-----------------|----------------------------------------|
| `Debug-dev`     | `com.shootandglow.app.dev`             |
| `Release-dev`   | `com.shootandglow.app.dev`             |
| `Debug-staging` | `com.shootandglow.app.staging`         |
| `Release-staging` | `com.shootandglow.app.staging`       |
| `Debug-prod`    | `com.shootandglow.app`                 |
| `Release-prod`  | `com.shootandglow.app`                 |

For the display name, add a **User-Defined** build setting named `APP_DISPLAY_NAME`:

| Configuration     | Value                  |
|-------------------|------------------------|
| Debug-dev         | ShootAndGlow Dev       |
| Release-dev       | ShootAndGlow Dev       |
| Debug-staging     | ShootAndGlow Staging   |
| Release-staging   | ShootAndGlow Staging   |
| Debug-prod        | ShootAndGlow           |
| Release-prod      | ShootAndGlow           |

Then in `ios/Runner/Info.plist`, replace the static display name:

```xml
<key>CFBundleDisplayName</key>
<string>$(APP_DISPLAY_NAME)</string>
```

---

## Step 5 — Verify Flutter can see the schemes

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

Flutter passes `--flavor dev` as the Xcode scheme name.
If Xcode complains it can't find the scheme, make sure it is marked **Shared**:  
`Manage Schemes…` → check the **Shared** checkbox next to each scheme.

---

## Result

| Command                                               | Bundle ID                     | App Name             |
|-------------------------------------------------------|-------------------------------|----------------------|
| `flutter run --flavor dev -t lib/main_dev.dart`       | com.shootandglow.app.dev      | ShootAndGlow Dev     |
| `flutter run --flavor staging -t lib/main_staging.dart` | com.shootandglow.app.staging | ShootAndGlow Staging |
| `flutter run --flavor prod -t lib/main_prod.dart`     | com.shootandglow.app          | ShootAndGlow         |

All three can be installed simultaneously on the same device.
