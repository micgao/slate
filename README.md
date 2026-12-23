# Slate

A quiet text-list launcher for iPhone. No subscription, no account, no icons.

Slate is a large home-screen widget showing a plain list of app names.
Tap a name and the app opens (via its URL scheme). Everything else lives
in the App Library. It does what Blank Spaces charges a subscription for,
minus the focus-coaching features.

## How it works

- The list lives in `Links/links.json` and is compiled into the app.
- Pushing to `main` triggers a GitHub Actions build on a macOS runner,
  which publishes an unsigned `Slate.ipa` to this repo's Releases
  (tag `build-<n>`).
- The IPA is sideloaded with [SideStore](https://sidestore.io), which
  signs it with a free personal Apple ID and auto-refreshes the
  signature over Wi-Fi before the 7-day free-provisioning expiry.

## Changing the list

Edit `Links/links.json`, commit, push. A new IPA appears in Releases
in a few minutes; install it over the old one in SideStore.

Each entry is `{ "name": "...", "url": "..." }`. The URL is the app's
URL scheme. Apps with no scheme can be opened through a Shortcut you
create in the Shortcuts app (one "Open App" action), using:
`shortcuts://run-shortcut?name=<ShortcutName>`.

## Putting it on the phone (one-time)

1. Install SideStore (follow sidestore.io — the first install needs a
   computer on the same Wi-Fi, once).
2. Download `Slate.ipa` from this repo's Releases on the phone.
3. In SideStore, tap **+** and pick the IPA; sign in with your Apple ID
   when asked (free account is fine).
4. Add the **Slate** widget (large) to the home screen.
5. Hide every other home-screen page (long-press the screen →
   tap the page dots → untick the rest). Your other apps remain in the
   App Library, one swipe past the widget page.

Free provisioning allows 3 sideloaded apps per device and refreshes
weekly; SideStore handles the refresh automatically in the background
as long as the phone joins Wi-Fi now and then.

## Not in v1

- Editing the list on the phone (v2, once the pipeline is proven).
- App locking / Screen Time features (needs an Apple entitlement;
  deliberately out of scope).
- Killing the dock. iOS does not allow it. It stays. We resent it
  together.
