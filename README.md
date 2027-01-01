# The Five Workplace for iPhone

The iPhone app of The Five Workplace. Swift 6, SwiftUI, iOS 17 and later, English and Arabic.

Rules for everyone who builds here: [AGENTS.md](AGENTS.md). The plan, the issues and the design are in [the-five-workplace](https://github.com/bassam1998new-ops/the-five-workplace/); only the app's code is here.

## Build and test

You need a Mac with Xcode 26.6. Open `FiveWorkplace.xcodeproj`, or run:

```sh
xcodebuild test -project FiveWorkplace.xcodeproj -scheme FiveWorkplace \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro,OS=26.5'
```

- Scheme `FiveWorkplace` runs the app and all tests.
- Scheme `Parts` opens a screen with every part in every state, by day and night, in English and Arabic, at any text size. Release builds do not have it.

## Folders

| Folder | Holds |
| --- | --- |
| `FiveWorkplace/` | The app target: start, opening screen, texts |
| `Packages/WPDesign/` | Named values, parts, samples of the parts |
| `Packages/WPShell/` | Tabs, moving between pages, sheets, offline sign |
| `Packages/WPNow/`, `WPOffice/`, `WPChat/`, `WPWork/`, `WPAgents/` | One tab each |
| `FiveWorkplaceTests/` | Picture tests and set-up tests |
| `FiveWorkplaceUITests/` | Tests that open the app |
| `checks/` | Rules that the Swift tools do not have |

## Known for later

The app is portrait only. A shared screen or an opened picture may turn sideways later.

## Pictures of the parts

`FiveWorkplaceTests/__Snapshots__` holds a picture of every state. To make new ones, run the workflow `record-pictures` on your branch, download `part-pictures`, look at them, and commit them.
