<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<!-- Rendered from this template by audio/install.sh: launchd will not expand ~,
     so the paths have to be baked in.

     `micctl guard` holds the card's input gain against apps that write it (Zoom,
     Chrome's AGC). It is event-driven -- CoreAudio change notifications plus a
     5s safety tick -- and opens no audio stream, so it never touches capture.

     KeepAlive only on a FAILED exit: the guard exits 0 when no MIC_DEVICE is
     configured, and respawning that every ten seconds would be a spin that does
     nothing. ThrottleInterval keeps a real crash loop from becoming one. -->
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.dotfiles.mic-guard</string>
    <key>ProgramArguments</key>
    <array>
        <string>{{ MICCTL }}</string>
        <string>guard</string>
    </array>
    <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
    </dict>
    <key>KeepAlive</key>
    <dict>
        <key>SuccessfulExit</key>
        <false/>
    </dict>
    <key>ThrottleInterval</key>
    <integer>10</integer>
    <key>RunAtLoad</key>
    <true/>
    <key>ProcessType</key>
    <string>Background</string>
    <key>StandardOutPath</key>
    <string>{{ LOGDIR }}/mic-guard.log</string>
    <key>StandardErrorPath</key>
    <string>{{ LOGDIR }}/mic-guard.log</string>
</dict>
</plist>
