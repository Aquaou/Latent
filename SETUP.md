# LangApp — Setup Guide

## Prerequisites

### 1. Install Flutter (3.19+)
```
https://docs.flutter.dev/get-started/install/windows/desktop
```
After installing, add Flutter to your PATH and verify:
```bash
flutter doctor
```

### 2. Install Dart (bundled with Flutter — no separate install needed)

### 3. Install Melos (monorepo manager)
```bash
dart pub global activate melos
```

### 4. Install native build tools

**All platforms:**
- CMake 3.18+ (https://cmake.org/download/)

**Android:**
- Android Studio + NDK r26+ (`sdkmanager "ndk;26.3.11579264"`)

**iOS / macOS:**
- Xcode 15+ with Command Line Tools (`xcode-select --install`)

**Windows:**
- Visual Studio 2022 with "Desktop development with C++" workload

**Linux:**
- `sudo apt install build-essential cmake ninja-build libgtk-3-dev`

---

## Project Setup

### 1. Clone the repo and init submodules
```bash
git clone <your-repo-url> lang_app
cd lang_app

# Add llama.cpp submodule (pin to a specific release tag)
git submodule add https://github.com/ggerganov/llama.cpp packages/llama_flutter/src/llama.cpp
git -C packages/llama_flutter/src/llama.cpp checkout b3447   # pin to tested SHA

# Add whisper.cpp submodule
git submodule add https://github.com/ggerganov/whisper.cpp packages/whisper_flutter/src/whisper.cpp
git -C packages/whisper_flutter/src/whisper.cpp checkout v1.7.1   # pin to tested tag
```

### 2. Bootstrap the monorepo
```bash
melos bootstrap
```
This runs `flutter pub get` in all packages simultaneously.

### 3. Run code generation (Drift schema + Riverpod providers)
```bash
melos run gen
```
This generates:
- `packages/data/lib/src/database/app_database.g.dart`
- `packages/data/lib/src/database/daos/*.g.dart`
- `apps/lang_app/lib/core/di/providers.g.dart`
- `apps/lang_app/lib/core/routing/router.g.dart`
- All feature `*.g.dart` files

### 4. Generate localizations
```bash
cd apps/lang_app
flutter gen-l10n
```

---

## Running the App

### Desktop (fastest for development)
```bash
cd apps/lang_app
flutter run -d windows    # or macos, linux
```

### Android
```bash
flutter run -d android
```

### iOS
```bash
flutter run -d ios
```

---

## Model Download

On first launch, the app shows the model download screen.
For development, you can pre-place models at:
```
{ApplicationSupportDirectory}/models/llm.gguf
{ApplicationSupportDirectory}/models/whisper.bin
```

**Recommended development models:**
- LLM: `Phi-3-mini-4k-instruct-q4.gguf` from HuggingFace (microsoft/Phi-3-mini-4k-instruct-gguf)
- ASR: `ggml-base.bin` from https://huggingface.co/ggerganov/whisper.cpp

**Windows dev path:** `C:\Users\<you>\AppData\Roaming\lang_app\models\`
**macOS dev path:** `~/Library/Application Support/lang_app/models/`

---

## Running Tests

### Fast domain tests (no Flutter, no native libs)
```bash
melos run test:domain
# or
cd packages/domain && dart test
```

### All widget tests (mocked FFI)
```bash
melos run test
```

### FFI integration tests (requires compiled native libs)
```bash
cd apps/lang_app
flutter test integration_test/ --tags ffi -d macos
```

---

## Code Generation: What Generates What

| Tool | Input | Output |
|---|---|---|
| `drift_dev` | `@DriftDatabase`, `@DriftAccessor` annotations | `*.g.dart` with SQL query methods |
| `riverpod_generator` | `@riverpod` annotations | `*.g.dart` with provider/notifier boilerplate |
| `flutter gen-l10n` | ARB files in `lib/core/l10n/` | `app_localizations.dart` |

Always run `melos run gen` after:
- Adding a new Drift table or DAO
- Adding a new `@riverpod` provider
- Changing a Drift table schema

---

## Architecture Quick Reference

```
apps/lang_app/lib/
  core/
    di/providers.dart          ← All Riverpod providers (wire everything together)
    routing/router.dart        ← go_router route definitions
    l10n/app_en.arb            ← English strings (source of truth)
  features/<name>/
    presentation/screens/      ← Flutter widgets only
    presentation/providers/    ← Riverpod notifiers (call use cases)

packages/
  domain/                      ← Pure Dart — no Flutter. Test with `dart test`.
    lib/src/
      entities/                ← Immutable data classes
      repositories/            ← Abstract interfaces (ports)
      services/                ← FsrsScheduler, PronunciationAnalyzer, etc.
      use_cases/               ← Business logic

  data/                        ← Drift SQLite. Implements domain interfaces.
    lib/src/database/
      app_database.dart        ← @DriftDatabase (all tables + DAOs)
      tables/                  ← Drift Table subclasses
      daos/                    ← @DriftAccessor query methods
    lib/src/repositories/      ← Implements IXxxRepository, maps DB rows → entities

  llama_flutter/               ← FFI plugin: llama.cpp
    src/llama_dart_bridge.h    ← C API (extern "C")
    src/llama_dart_bridge.cpp  ← C++ implementation wrapping llama.cpp
    src/CMakeLists.txt         ← Build config for all platforms
    lib/src/llama_bindings.dart← dart:ffi bindings
    lib/src/llama_service.dart ← High-level Dart API + Isolate management

  whisper_flutter/             ← FFI plugin: whisper.cpp (same pattern)
```

---

## Adding a New Language (L10n)

1. Create `apps/lang_app/lib/core/l10n/app_<locale>.arb`
2. Copy all keys from `app_en.arb` and translate values
3. Run `flutter gen-l10n`
4. The language automatically appears in the onboarding language picker if added to `_languages` in `onboarding_screen.dart`

For RTL languages (Arabic `ar`, Hebrew `he`):
- Flutter's `Directionality` widget handles layout automatically
- Verify custom painters and animations flip correctly
- Test with a physical device or emulator set to that locale

---

## Known Issues / TODOs

- [ ] `whisper_dart_bridge.cpp` — needs to be written (mirror pattern of `llama_dart_bridge.cpp`)
- [ ] Narrow listening track download flow — `ContentDao` exists, UI stub in place
- [ ] Narrative screen — FSM rendering not yet implemented
- [ ] FSRS optimizer (gradient descent on w0–w18) — scheduler uses defaults; optimizer class not yet implemented
- [ ] Phoneme dictionary loader — `PronunciationAnalyzer` needs a service that reads `cmu_sample.txt` into a `Map<String, List<String>>`
- [ ] `router.g.dart` needs to be generated by running `melos run gen`
- [ ] Feature `*.g.dart` files need code generation before first compile
