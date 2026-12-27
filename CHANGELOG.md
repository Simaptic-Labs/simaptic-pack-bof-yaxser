# Changelog

All notable changes to `simaptic-pack-bof-yaxser` are documented here, in the
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format. Versions follow
[semver](https://semver.org): patch for a module fix, minor for a new module or
option, major for a removed or renamed module or a removed option.

## [Unreleased]

## [1.0.3]

### Fixed

- Every module loads on Simaptic CE. In 1.0.1, all 2 modules were skipped at
  install, because they import the old `empire` package.

## [1.0.1]

### Changed

- Depends on the `csharp-core` pack (`>=1.1.0`), which ships the RunCOFF loader
  the .NET agent runs BOF tasks through. 1.0.0 did not declare it, so installing
  it without `csharp-core` left its BOFs failing on .NET agents.

## [1.0.0]

### Added

- `bof_lateral_movement_dcom_shellwindows` — DCOM ShellWindows lateral movement BOF
  (Yaxser/CobaltStrike-BOF `DCOM Lateral Movement/`, pinned at
  `8a2b2f02d245d99306a2e15de9d520ef143883ff`). x86 and x64. Empire launcher
  payload or raw Command/Parameters; CurrentToken / Manual / CredID auth.
- `bof_persistence_wmi_event_subscription` — WMI Event Subscription fileless
  persistence BOF (Yaxser/CobaltStrike-BOF `WMI Lateral Movement/EventSub`,
  pinned at `8a2b2f02d245d99306a2e15de9d520ef143883ff`). x86 and x64. Target
  pre-wrapped to `\\<host>\ROOT\SUBSCRIPTION`; current-token or explicit creds.
