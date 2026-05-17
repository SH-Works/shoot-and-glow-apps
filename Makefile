# ─────────────────────────────────────────────────────────────────────────────
# ShootAndGlow — Makefile shortcuts
# Usage: make <target>
# ─────────────────────────────────────────────────────────────────────────────

.PHONY: run-dev run-staging run-prod \
        build-dev-apk build-staging-apk build-prod-apk \
        build-prod-ipa \
        icons \
        test analyze clean get

# ── Run ───────────────────────────────────────────────────────────────────────

run-dev:
	flutter run --flavor dev -t lib/main_dev.dart

run-staging:
	flutter run --flavor staging -t lib/main_staging.dart

run-prod:
	flutter run --flavor prod -t lib/main_prod.dart --release

# ── Build Android APK ─────────────────────────────────────────────────────────

build-dev-apk:
	flutter build apk --flavor dev -t lib/main_dev.dart --debug

build-staging-apk:
	flutter build apk --flavor staging -t lib/main_staging.dart --release

build-prod-apk:
	flutter build apk --flavor prod -t lib/main_prod.dart --release

# ── Build Android App Bundle ─────────────────────────────────────────────────

build-prod-aab:
	flutter build appbundle --flavor prod -t lib/main_prod.dart --release

# ── Build iOS ─────────────────────────────────────────────────────────────────

build-prod-ipa:
	flutter build ipa --flavor prod -t lib/main_prod.dart --release

# ── Splash screen ─────────────────────────────────────────────────────────────
# Run after changing flutter_native_splash.yaml or the source image.

splash:
	dart run flutter_native_splash:create --path=flutter_native_splash.yaml

# ── Icons ─────────────────────────────────────────────────────────────────────
# Run after replacing any file in assets/icons/ to regenerate all native icons.

icons:
	dart run flutter_launcher_icons -f flutter_launcher_icons-dev.yaml
	dart run flutter_launcher_icons -f flutter_launcher_icons-staging.yaml
	dart run flutter_launcher_icons -f flutter_launcher_icons-prod.yaml

# ── Utilities ─────────────────────────────────────────────────────────────────

get:
	flutter pub get

analyze:
	flutter analyze

test:
	flutter test

clean:
	flutter clean && flutter pub get
