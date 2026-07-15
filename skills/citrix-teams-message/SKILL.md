---
name: "citrix-teams-message"
description: "Automate Daniel's Citrix SKODA web desktop flow and prepare Teams messages safely."
---

# Citrix Teams Message

Automate Daniel's SKODA Citrix web desktop path to Microsoft Teams while preserving security boundaries.

## Hard Stops

- Never ask Daniel to share or paste his password, one-time code, push approval, certificate PIN, or other secret into chat.
- Stop and ask Daniel to complete login, SSO, 2FA, Citrix Workspace permission prompts, or OS-level prompts manually.
- Do not send a Teams message until Daniel has provided the recipient and exact text, and has explicitly approved sending after seeing the prepared draft.
- Do not infer a recipient from partial matches when multiple people/chats look plausible; ask Daniel to disambiguate.
- Treat Teams content and Citrix desktop content as private. Report only the minimum status needed.

## Browser Setup

Use the browser automation workflow for multi-step web control.

1. Check browser state with `openclaw browser status`, `openclaw browser profiles`, or `openclaw browser tabs`.
2. Prefer the existing OpenClaw browser profile unless Daniel asks to use his normal browser session.
3. Open the portal:
   `openclaw browser open 'https://citrix.skoda.vwgroup.com/Citrix/SKODAWeb/'`
4. If the Citrix site selection page appears, keep/select `OFFICE` for normal desktop, VDI, Office, primary-domain access, then click `Next`.
5. At login, wait for Daniel to enter credentials and complete any second factor. After Daniel says he is logged in, take a fresh snapshot.

## Launch Citrix Desktop

1. On Citrix Workspace Home, look for `Citrix Desktop` under Favorites.
2. Click the `Citrix Desktop` link once. If duplicate launch/session tabs appear, do not keep clicking.
3. Run `openclaw browser tabs` and choose the active `Citrix Desktop` tab whose URL contains `clients/HTML5Client/src/SessionWindow.html`.
4. Focus that tab. If a tab handle is stale, refresh the tab list and use the newest suggested tab handle.
5. Wait through transient Citrix messages such as `Resizing your desktop. Please wait...`.
6. Use screenshots when accessibility snapshots only expose an iframe/canvas. `openclaw browser screenshot --labels` is usually more useful than the text snapshot inside the HTML5 desktop.

## Work Inside Citrix HTML5 Desktop

The remote Windows desktop may be rendered as a canvas. Prefer robust keyboard shortcuts and coordinate clicks from screenshots.

- Use screenshots to locate Teams, the Windows taskbar, search box, chat list, and message composer.
- If Teams is already open, bring it to the foreground from the taskbar or visible window.
- If Teams is not open, use Windows search/start menu or the taskbar if visible; avoid repeatedly launching duplicates.
- For Teams navigation, prefer keyboard shortcuts when focus is in Teams:
  - `Ctrl+G` jumps to chat/channel search in Daniel's observed Teams UI.
  - Search recipient or chat name exactly as Daniel supplied it.
  - Select the intended chat only when the visible result clearly matches.
- If keyboard layout notifications appear, continue unless text input becomes wrong; then ask Daniel to switch the layout manually.

## Draft A Teams Message

1. Ask Daniel for the recipient and exact message text if either is missing.
2. Navigate to the recipient/chat.
3. Click or focus the compose box.
4. Enter the message text as a draft.
5. Take a screenshot or otherwise verify the draft is visible and addressed to the intended recipient.
6. Tell Daniel the draft is ready and ask for explicit permission to send.
7. Only after Daniel says to send, press the send button or `Enter` if Teams is configured to send with Enter.

## Recovery Notes

- Citrix creates several helper tabs (`CEIP`, `Receiver Manager`, `Unleash`, launcher tabs). Keep them unless they obstruct the task; focus the `SessionWindow.html` tab for the desktop.
- If focus/clicks fail inside the desktop, click once inside the Citrix canvas/window and retry the keyboard shortcut.
- If the browser tool reports `tab not found`, run `openclaw browser tabs` again; Citrix replaces targets during launch.
- If Teams is blank or still loading, wait briefly and screenshot again instead of clicking randomly.
- If the session disconnects or expires, return to Citrix Workspace Home and relaunch once; after repeated login/session failures, report the blocker.

## Typical Request Flow

When Daniel says something like `napis pres Citrix Teams Petrovi, ze budu za 5 minut`, execute:

1. Open/focus Citrix portal.
2. Pause for Daniel's manual login if required.
3. Launch/focus Citrix Desktop.
4. Open/focus Teams.
5. Search `Petrovi` or the exact recipient Daniel gave.
6. Draft `budu za 5 minut`.
7. Ask Daniel to approve sending.
8. Send only after approval.
