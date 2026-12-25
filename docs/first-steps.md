# First steps once the GitHub repo exists

This code was written on a PC without a Mac. **It has never been compiled, and no test of the app has ever run.** Delete this page in the pull request that finishes the last step.

1. Push `main`. Expect the first `ios-ci` run to be red: there are no pictures yet, and the first real compile may find mistakes.
2. Make a branch and fix what the compiler says, in this order: `rules`, `lint`, release build, unit tests, screen tests.
3. Look at these first; they are the likeliest to need a change:
   - `FiveWorkplaceTests` imports `WPDesign` but does not link it, because the app already holds it. If the linker complains, link it to the test target.
   - The scheme lists `WPDesignTests` from `Packages/WPDesign`. If Xcode skips it, add it again in the scheme editor.
   - `WPDecisionDeck`: swiping against the page's own scrolling, Arabic direction, and its two VoiceOver actions.
   - `WPBubble`: VoiceOver reads the message as one element and still reaches "Try again".
   - `WPRing`: the arc starts at the top and runs the other way in Arabic.
4. Run `record-pictures` on that branch. Look at every picture: nothing cut, nothing overlapping, Arabic mirrored. Commit the pictures and the `Package.resolved` that came with them.
5. Merge when `ios-gate` and `secret-scan` are green.
6. Open a draft pull request with one bad sample per check, keep the links to the red runs for issue 167, and close it without merging:
   - `rules`: a marker word in a comment; a typed colour in `OpeningView`; a text without Arabic.
   - `lint`: a badly indented line; a force unwrap.
   - `test`: a type error; a wrong expected value; a part with another colour (picture); a control without a name (VoiceOver).
   - `secret-scan`: a made-up key in the shape of a real one, never a real key.
7. Post the proof on issues 167 and 168, then start 169.

Not testable on GitHub's machines today: how the app looks on iOS 17 and 18 themselves. Their simulators are gone from the runner, so only the older bar look is pictured, on iOS 26.
