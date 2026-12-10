# Changelog

## [1.1.2](https://github.com/impaktfull/dart_impaktfull_cli/compare/v1.1.1...v1.1.2) (2026-12-10)


### Bug Fixes

* **testflight:** start altool with /dev/null as its stdin ([#82](https://github.com/impaktfull/dart_impaktfull_cli/issues/82)) ([e0d51b7](https://github.com/impaktfull/dart_impaktfull_cli/commit/e0d51b7e4d827c7e3722bf05eef4f83a13187bb4))

## [1.1.1](https://github.com/impaktfull/dart_impaktfull_cli/compare/v1.1.0...v1.1.1) (2026-12-10)


### Bug Fixes

* a failed command shows the end of its output and the signal that killed it ([#80](https://github.com/impaktfull/dart_impaktfull_cli/issues/80)) ([b294119](https://github.com/impaktfull/dart_impaktfull_cli/commit/b2941190228881d4a9b5326077bb378730f7c418))

## [1.1.0](https://github.com/impaktfull/dart_impaktfull_cli/compare/v1.0.3...v1.1.0) (2026-11-30)


### Features

* upload test builds to the impaktfull appstore ([#53](https://github.com/impaktfull/dart_impaktfull_cli/issues/53)) ([91d13eb](https://github.com/impaktfull/dart_impaktfull_cli/commit/91d13eb724c6a002b606bedfd6e75c3927c9f87c))


### Bug Fixes

* find tools in the added PATH on macOS with Dart 3.14 ([#75](https://github.com/impaktfull/dart_impaktfull_cli/issues/75)) ([a70cb8f](https://github.com/impaktfull/dart_impaktfull_cli/commit/a70cb8f0152b5b8acd1854301aa8e627a3ef6b9c))

## [1.0.3](https://github.com/impaktfull/dart_impaktfull_cli/compare/v1.0.2...v1.0.3) (2026-10-27)


### Bug Fixes

* skip the 1Password desktop app in service account mode ([#72](https://github.com/impaktfull/dart_impaktfull_cli/issues/72)) ([a3942f4](https://github.com/impaktfull/dart_impaktfull_cli/commit/a3942f48de5abab461d14b7fbdfea4ba18446015))

## [1.0.2](https://github.com/impaktfull/dart_impaktfull_cli/compare/v1.0.1...v1.0.2) (2026-10-23)


### Bug Fixes

* fail the TestFlight upload when altool reports an error ([#70](https://github.com/impaktfull/dart_impaktfull_cli/issues/70)) ([d19de79](https://github.com/impaktfull/dart_impaktfull_cli/commit/d19de7908fb2a987c5caf6735cf5e6ec110c63d3))

## [1.0.1](https://github.com/impaktfull/dart_impaktfull_cli/compare/v1.0.0...v1.0.1) (2026-10-16)


### Bug Fixes

* resolve beside a package still held on archive 3 ([#68](https://github.com/impaktfull/dart_impaktfull_cli/issues/68)) ([298bb22](https://github.com/impaktfull/dart_impaktfull_cli/commit/298bb22cb81626f5ad3ba92a9fc8778f0face9e9))

## [1.0.0](https://github.com/impaktfull/dart_impaktfull_cli/compare/v0.31.2...v1.0.0) (2026-09-23)


### ⚠ BREAKING CHANGES

* require Dart 3.9 or newer, with googleapis, googleapis_auth and lints updated ([#59](https://github.com/impaktfull/dart_impaktfull_cli/issues/59))

### Features

* fvm projects fall back to the flutter and dart on the PATH when fvm is not installed, and report whether that version matches the one fvm pins ([4f6880a](https://github.com/impaktfull/dart_impaktfull_cli/commit/4f6880a2793e7c7975749a38d2960808a462bc03))
* require Dart 3.9 or newer, with googleapis, googleapis_auth and lints updated ([#59](https://github.com/impaktfull/dart_impaktfull_cli/issues/59)) ([2c4b451](https://github.com/impaktfull/dart_impaktfull_cli/commit/2c4b4512a7f72b8a5ecc95b8e13583e285a9c53d))


### Bug Fixes

* `flutter build` is called with `--obfuscate` instead of `obfuscate` ([68eb6ac](https://github.com/impaktfull/dart_impaktfull_cli/commit/68eb6ac8f0b13ad12b914661543d23af3ea9dbad))
* `test_coverage` fails with a clear error when flutter or dart is not installed ([68eb6ac](https://github.com/impaktfull/dart_impaktfull_cli/commit/68eb6ac8f0b13ad12b914661543d23af3ea9dbad))
* aapt2 and bundletool are detected under their real command names ([4f6880a](https://github.com/impaktfull/dart_impaktfull_cli/commit/4f6880a2793e7c7975749a38d2960808a462bc03))
* output of subprocesses is no longer randomly lost, which made installed tools like flutter show up as not installed ([68eb6ac](https://github.com/impaktfull/dart_impaktfull_cli/commit/68eb6ac8f0b13ad12b914661543d23af3ea9dbad))
* Play Store uploads read the package name and version from the .aab itself, so bundletool and aapt2 are no longer needed ([4f6880a](https://github.com/impaktfull/dart_impaktfull_cli/commit/4f6880a2793e7c7975749a38d2960808a462bc03))
* the cli starts on Windows and finds flutter, fvm and other tools there ([68eb6ac](https://github.com/impaktfull/dart_impaktfull_cli/commit/68eb6ac8f0b13ad12b914661543d23af3ea9dbad))

## 0.31.2

### Added

- Added proper documentation for the cli using docs.page

### Fixed

- Fixed intermittent `"flutter (Flutter) are not installed"` error on Linux CI: `ImpaktfullCli.init()` now calls `ProcessRunner.updatePath(pathsToAdd: [])` at startup, which snapshots `Platform.environment['PATH']` into the process runner so every subprocess gets PATH injected explicitly. Previously `_path` stayed null on Linux and subprocess PATH propagation via `includeParentEnvironment: true` was non-deterministic on GitHub-hosted runners.

## 0.31.1

### Fixed

- Fixed Android build output file name to use the correct file extension based on build type (`.apk` for APK builds, `.aab` for AAB builds) instead of always using `.apk`

## 0.31.0

### Added

- Added support for building Flutter Android apps (with and without flavor) where the APK is built to `build/app/outputs/flutter-apk/app-{flavor-}release.apk` and `build/app/outputs/apk/{flavor}/release/app-{flavor}-release.apk`

## 0.30.2

### Fixed

- `GitPlugin.isGitProject` now returns true by default. Implementation should still be done fully. But for now we always consider it a git project.

## 0.30.1

### Fixed

- Error when cleaning 1password stored files

## 0.30.0

### Added

- Cleanup stored files after `ImpaktfullCli.run`

### Fixed

- typo's
- Do not mask 1password error output. It is not useful to mask it, because it contains the error message.

## 0.29.0

### Removed

- `apple certificate` commands
- implementation to install certificates into the keychain (because it was not working correctly)

### Fixed

- `unlockKeyChain` now actually unlocks your keychain

## 0.28.1

### Fix

- Mask output of 1password commands

## 0.28.0

### Added

- .zshrc-ci file in `.impaktfull/impaktfull_cli` when running `ci_cd setup`
- Added support for getting the github build nr from the environment variables (GITHUB_RUN_NUMBER)

## 0.27.2

### Fix (Breaking)

- `runMultiplCommands` was renamed to `runMultipleCommands`

## 0.27.1

### Fix

- File extension was not detected correctly

## 0.27.0

### Added

- Added support for uploading app testing versions to Impaktfull Dashboard

## 0.26.4

### Fix

- Improve error handling for testflight upload

## 0.26.3

### Fix

- Fix bug where the fvm project was not detected correctly

## 0.26.2

### Fix

- [ci_cd]: Fix bug where the sudo password was asked again after 5 minutes

## 0.26.1

### Fix

- [ci_cd]: Fix bug where the java home was waiting on sudo password while already given at the start of the cli.
- [ci_cd]: Fix bug where the xcode select was not set correctly

## 0.26.0

### Added

- [ci_cd]: Added support for installing sentry-cli
- [ci_cd]: Added support for installing lcov
- [ci_cd]: Added support for installing java
- [ci_cd]: Added support for installing rosetta (macOS silicon only)
- [ci_cd]: Configure JAVA_HOME & ANDROID_HOME
- [ci_cd]: Configure the Flutter JDK dir in the flutter config
- Better error handling for the testflight upload if the contract is not valid anymore

## 0.25.1

### Fix

- Improve error hanlding on testflight upload when contract is not valid anymore

## 0.25.0

### Added

- Added support for installing provisioning profiles
- New command `apple provisioning_profile install` uses `Directory.current` to find the provisioning profile and install them

### Breaking changes

- `apple_certificate install` is now `apple certificate install`
- `apple_certificate remove` is now `apple certificate remove`

## 0.24.7

### Fix

- Fix bug where the cli tools were not checked correctly

## 0.24.6

### Fix

- macos ci/cd setup command now installs:
  - homebrew
  - chrome
  - fvm
  - updates PATH in .zshrc
  - Shows info on github actions runner config

## 0.24.5

### Fix

- Fix impaktfull_cli permissions after installation

## 0.24.4

### Fix

- Reload zsh configuration after install

## 0.24.3

### Updated

- Improve web install script

## 0.24.2

### Fix

- Github pages build with macos-latest
- Fix fvm bug

## 0.24.1

### Fix

- Changelog

## 0.24.0

### Added

- Added open source report new release command
- Added dependabot support

### Fix

- Better detection of fvm projects
- Github actions

## 0.23.1 - 0.23.2

### Fix

- Fix private const constructors in lcov file

## 0.23.0

### Added

- Added ci/cd report status command (to slack by default)

## 0.22.0

### Added

- Added slack support to send messages to a specific slack channel

## 0.21.1

### Fix

- Fix ignored files in test coverage report

## 0.21.0

### Added

- Make it posible to override the lcov file changes were made because of the `ignorePatterns` (--overrideLcovFile or --no-overrideLcovFile)

### Fix

- Cleanup tests

## 0.20.1

### Fix

- Fix ignored files in test coverage report

## 0.20.0

### Added

- Make it posible to enable/disable running tests before generating test coverage report (--runTests or --no-runTests)
- Make it posible to enable/disable converting to lcov format (--convertToLcov or --no-convertToLcov)

## 0.19.0

### Added

- Add support for ignore patterns in test coverage report
  Default:
  - `.*.g.dart`
  - `.*.navigator.dart`
  - `.*.injectable.config.dart`

## 0.18.1

### Fix

- Fix 1000% instead of 100% if there are no lines in the test coverage report

## 0.18.0

### Added

- Run tests and convert to lcov.info for Flutter and Dart projects

## 0.17.1

### Fix

- Error when checking if a cli tool is installed

## 0.17.0

### Added

- Linux support

## 0.16.0

### Added

- Test coverage report support for Flutter and Dart (based on lcov.info files)

## 0.15.3

### Fix

- License update to 2025

## 0.15.2

### Fix

- fvm new config support (if fvm_config.json is not present)

## 0.15.1

### Fix

- Issue where flavor was still used even if it was null (flutter build)

## 0.15.0

### Added

- Choose if you want to commit the version bump or not (even if it is a git repo)

## 0.14.2

### Fix

- README.md

## 0.14.1

### Fix

- Typo's in the `create_keychain` command

## 0.14.0

### Feat

- Android create keychain command (cli & plugin)

## 0.13.8

### Fix

- Logger context for onepassword

## 0.13.7

### Fix

- Verbose logger listener converted to a broadcast stream

## 0.13.6

### Fix

- Verbose logger listener steam already listened to

## 0.13.5

### Fix

- Verbose logger listener (when 2 times startListening is called)

## 0.13.4

### Update

- Updated license

## 0.13.3

### Update

- Updated reamde

## 0.13.2

### Update

- Updated changelog format

## 0.13.1

### Update

- Updated reamde
- Updated changelog format

## 0.13.0

### Feat

- Improved logging to easily follow allong
- Enable/disable verbose logging during run.
- Print logs to file on error to (impaktfull_cli.log)
- Playstore release to `internal` track by default
- Playstore release to `draft` release status by default

## 0.12.0

### Feat

- Export code_builder

## 0.11.6 - 0.11.8

### Update

- License BSD-3-Clause license

## 0.11.6 - 0.11.7

### Fix

- Improve CI/CD pipeline

## 0.11.5

### Fix

- CI/CD plugin where the buildnr field was not used
- verbose logging instead of debug loggin for the version bump

## 0.11.4

### Fix

- Formatting of the release_config.json file

## 0.11.3

### Fix

- Bug where the release_config.json did not contain the correct version and failed because it was expected

## 0.11.2

### Fix

- Bug where the git status method would return a list with 1 item if nothing was detected

## 0.11.1

### Fix

- Bug where the git status method would return the wrong value if nothing was detected

## 0.11.0

### Feat

- Add the option to add a `flavor` to the versionbump command
- Add the option to add a `suffix`to the versionbump command

## 0.10.13

### Feat

- Add the option to check if git is clean
- Add the option to versionbump using `release_config.json` file
- Add the option to check if a clitool is installed

## 0.10.12

### Fix

- Cleanup keychain plugin after force quit

## 0.10.7 - 0.10.11

### Fix

- Setting default keychain to newly created on in ci/cd plugin

## 0.10.6

### Fix

- Keychain should be accessible to all from ci/cd plugin

## 0.10.5

### Fix

- First check if new keychain already exists before creating a new one

## 0.10.4

### Fix

- Delete build/ios/ipa folder before iOS build

## 0.10.3

### Fix

- Keychain creation on macOS

## 0.10.2

### Fix

- Renamed `valultName` to `opValueName` on `startBuildWithCertificateAndPasswordFromOnePassword` on the `CiCdPlugin`

## 0.10.1

### Fix

- Export `valultName` for `startBuildWithCertificateAndPasswordFromOnePassword` on the `CiCdPlugin`

## 0.10.0

### Feat

- Added `rawServiceAccount` to `startBuildWithCertificateAndPasswordFromOnePassword` on the `CiCdPlugin`

## 0.9.1

### Fix

- Bug when downloading files using `OnePasswordPlugin`

## 0.9.0

### Feat

- Export enable logging

## 0.8.0

### Feat

- Pass service accounts to override the default service account in the `OnePasswordPlugin`

## 0.7.1

### Fix

- Typo in `getServiceAccountCredentials`

## 0.7.0

### Feat

- Added `getServiceAccountCredentials` to `OnePasswordPlugin` to get google service account credentials from 1password.

## 0.6.1

### Fix

- Typo with `getTestFlightCredentials` in `OnePasswordPlugin`

## 0.6.0

### Feat

- Better config for testflight upload

## 0.5.1 - 0.5.3

### Fix

- Bug where testflight upload would succeed when the app was invalid because of a lower,same version number

## 0.5.0

### Feat

- `PlaystoreUploadConfig` will default to `android/playstore_credentials.json`

## 0.4.0

### Feat

- Export `joinPath` which is just an alternative for `join` from `path` package.

## 0.3.3

### Docs

- `PlayStoreUploadConfig` extra documentation
- `TestflightUploadConfig` extra documentation

## 0.3.2

### Fix

- `PlayStoreUploadConfig` required fields if needed
- `TestflightUploadConfig` required fields if needed

## 0.3.1

### Fix

- Export `PlayStoreUploadConfig`
- Export `TestflightUploadConfig`

## 0.3.0

### Feat

- (ci/cd): Upload to playstore with ci/cd plugin
- (ci/cd): Upload to appstore with ci/cd plugin

## 0.2.3 -> 0.2.20

### Features

- (ci): Automatic publish to pub.dev from github actions (some trial and error happened)

## 0.2.2

### Features

- (ci): Added ci to publish to pub.dev

## 0.2.1

### Features

- (AppCenter): Export default distribution group.
- (cli): Added support to extend the cli with custom plugins.

## 0.2.0

### Rafactor

- Rafactor to a setup where it is clear which plugins are available to use.

## 0.1.1

### Fixes:

- Export all required files.

## 0.1.0

### Refactor

- The plugins should be more flexible now. `ImpaktfullCli()` should be used as a starting point.
  These methods should make it more clear how to use the plugins:
  - runWithPlugin<T>()
  - runWithCli()
  - getPlugin()

## 0.0.4

### Fixes

- cleanup dependency injection with default implementations.

## 0.0.3

### Fixes

- Removed xml dependency.

## 0.0.2

### Fixes

- Typo in `EmptyCommandConfig`
- meta version set to 1.1.0

## 0.0.1

### Features

- Unstable initial version.
- Support for:
  - build flutter app
  - upload ipa to appcenter
  - upload apk to appcenter
  - upload api to testflight
  - upload apk to playstore
  - upload aab to playstore
  - create keychain
  - read from 1password with service account
