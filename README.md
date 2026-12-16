# simaptic-pack-bof-yaxser

Yaxser BOF modules (CobaltStrike-BOF)

This Empire module pack is maintained by hand: its modules were never part of
Empire core. See [CONTRIBUTING.md](CONTRIBUTING.md).

- The module list is in [`pack/README.md`](pack/README.md).
- The pack is installed through Empire's module marketplace and the plugin
  registry, not by cloning this repository. See [docs/INSTALLING.md](docs/INSTALLING.md).
- The modules are for authorized security testing, red-team engagements and
  research only. See [docs/SECURITY.md](docs/SECURITY.md).

Documentation: [docs/INSTALLING.md](docs/INSTALLING.md),
[docs/SECURITY.md](docs/SECURITY.md), [CONTRIBUTING.md](CONTRIBUTING.md).

## Sources and licenses

Every vendored source under `src/<tool>/` is pinned to an upstream commit in
[`UPSTREAM.yaml`](UPSTREAM.yaml). CI rebuilds each module's `.o` from that
pinned source. The upstream repository ships no LICENSE, so each
`src/<tool>/NOTICE` records the author and upstream URL + commit.

<!-- sources:start -->
| Source | Upstream | Commit | License |
|---|---|---|---|
| `src/dcom_shellwindows` | [Yaxser/CobaltStrike-BOF](https://github.com/Yaxser/CobaltStrike-BOF) | [`8a2b2f0`](https://github.com/Yaxser/CobaltStrike-BOF/tree/8a2b2f02d245d99306a2e15de9d520ef143883ff) | none |
| `src/wmi_event_subscription` | [Yaxser/CobaltStrike-BOF](https://github.com/Yaxser/CobaltStrike-BOF) | [`8a2b2f0`](https://github.com/Yaxser/CobaltStrike-BOF/tree/8a2b2f02d245d99306a2e15de9d520ef143883ff) | none |
<!-- sources:end -->
