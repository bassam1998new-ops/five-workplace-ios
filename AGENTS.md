# Rules for the iPhone app of The Five Workplace

The rules are in the web repo, `the-five-workplace`, which has the same owner as this one: its `AGENTS.md`, its Definition of Ready and Done (`docs/DEFINITION-OF-READY-AND-DONE.md`) and its phone plan (`docs/phone-apps.md`). Read them before any work. They hold here too, except for what this page says differently.

## What differs here

- **Issues** stay in the-five-workplace. A pull request title names the story and the issue with its repo, for example `WP-144: Add the ring (<owner>/the-five-workplace#168)`.
- **Design**: the owner's iPhone prototype, **frozen**: [prototype/ios](https://github.com/bassam1998new-ops/the-five-workplace/tree/main/prototype/ios) in the plan repo, with [every screen and state and its picture](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/prototype/ios/SCREENS.md). [What each part does and why](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/prototype/ios/BUILD-NOTES.md). Pull the plan repo before each screen and again before you compare: its `main` is always the current design. Never copy the prototype or its pictures into this repo.
- **Hard rule**: build and wire it exactly the same: layout, parts, words, every state, movement, and every action with its real work behind it. No redesign. Only the design agent that the owner names in chat changes the design ([the lock](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/AGENTS.md#hard-rule-the-design-is-locked)); everyone else builds it. What each feature must do: [product map](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/docs/product/README.md) ([the full rule](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/AGENTS.md#hard-rule-build-the-prototype-as-it-is)).
- **Design system**: the colours by day and night, letters, rules on every screen and where the ready parts are: [design-system.md](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/docs/design-system.md). Read it before your first screen. The prototype shows every part at `ios/index.html#parts`.
- **Layers**: `WPDesign` knows no other package. `WPShell` and the tab packages know only `WPDesign`. A tab never imports another tab. The app target puts them together.
- **Named values**: a page never types a colour, size or text style; it uses `WPColor`, `WPSpace`, `WPSize`, `WPCorner`, `wpText` and `WPMotion`. A part may keep its own measurements.
- **System first**: lists, sheets, menus, switches, swipes and springs are the phone's own. Build one only when the phone has none that fits.
- **iOS 17 is the lowest version.** Liquid Glass goes through `wpBarBackground`, which falls back by itself.
- **Every part** has samples in `WPDesign/Gallery` for each state. The parts screen, the picture tests and the VoiceOver checks all read them.
- **Text**: English and Arabic together, in the package's `Localizable.xcstrings`, read with `bundle: .module`. Text from people is `Text(verbatim:)`.
- **No signing** key, certificate, profile or team id in this repo.

**Skills.** The step lists for daily work are in the plan's repo: [start a story](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/.claude/skills/start-story/SKILL.md), [compare a screen with its design](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/.claude/skills/compare-screen/SKILL.md), [land a pull request](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/.claude/skills/land-pull-request/SKILL.md).

## Closing your work

- **Small work stays quick.** A fix needs green checks. A story needs its "Proof of done", with the merge in this repo and a green `ios-ci` run on `main`.
- **A big part (`wp:type-epic`) or a risky task (`needs-recording`) also needs a video of it working on a simulator against the beta and a second agent who tries it again.** A big part also needs the owner's yes. GitHub reopens the issue when one is missing and says which.
- **You are never stuck.** Cannot do a step, for example no free Mac? Write it under `Not possible` with the reason, ask the owner, and take the next story. Never fake a proof. [How to do it, step by step](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/docs/DEFINITION-OF-READY-AND-DONE.md#recorded-proof-a-big-part-or-a-risky-task).

## Checks

| Check | What fails it | Run it yourself |
| --- | --- | --- |
| `rules` | Unfinished work, comments that do not say why, values typed in a page, missing Arabic or English, a tab that uses another tab, a lint rule switched off without a reason (`// swiftlint:disable:next rule - why`) | `python3 checks/test_rules.py && python3 checks/rules.py` |
| `rules` | A block copied within the app's code ([jscpd](.jscpd.json)) | `python3 checks/copied_code.py` |
| `rules` | A soft brand colour differs from [the one all apps share](https://github.com/bassam1998new-ops/the-five-workplace/blob/main/docs/phone-apps.md#one-set-of-brand-colours) | `python3 checks/test_shared_colours.py && python3 checks/shared_colours.py` |
| `lint` | SwiftFormat, SwiftLint (strict) | `swiftformat --lint .` and `swiftlint lint --strict` |
| `test` | The release build, unit tests, picture tests, screen tests | see [README.md](README.md) |
| `secret-scan` | gitleaks finds a secret | |
| `ios-gate` | Any of `rules`, `lint`, `test` is not green | |

A picture test that fails is a change to look at, not a file to replace. Record new pictures only for a change you meant.

## Dependencies

| Package | Version | Why |
| --- | --- | --- |
| [swift-snapshot-testing](https://github.com/pointfreeco/swift-snapshot-testing) | 1.19.7, exact | Picture tests, named in story WP-144. Only the test target has it; the app ships nothing from outside. |
