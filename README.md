# Sauna Tracker

A Garmin Connect IQ watch app that records sauna sessions as a regular Garmin
activity. Tracks **elapsed time, heart rate, calories and temperature**,
alternates between **sauna** and **relax** phases, and saves each session
to **Garmin Connect**. No GPS / location is used.

> [!WARNING]
> **A sauna's heat can exceed the watch's rated operating range.** Check the
> maximum operating temperature in your watch's specifications before taking
> it into a sauna. Sustained heat above that limit risks damaging the device,
> and no app can protect it. Use at your own risk.

> **Temperature note:** the value comes from the watch's built-in thermometer.
> Worn on the wrist it reads close to body temperature, not true sauna air
> temperature. An external Garmin *tempe* sensor gives an accurate ambient
> reading.

## Install

Open **Garmin Connect Mobile** on your phone, browse the Connect IQ Store,
search for **Sauna Tracker**, and tap *Install*. The app syncs to your watch
on the next sync and appears in the activity list.

## On-watch controls (Fenix / Epix)

| Button                | Action                                                  |
|-----------------------|---------------------------------------------------------|
| START (top-right)     | Start; press again to pause + open the finish menu      |
| BACK (bottom-right)   | Switch sauna ⇄ relax while running; resume from pause; exits when idle |
| MENU (long-press UP)  | Open the finish menu while recording, or the Settings menu when idle |

A session starts in the **sauna** phase; each BACK press ends the current
phase and starts the other one (recorded as a new lap). The finish menu
offers **Resume / Save / Discard**. Saving writes the activity to your
watch's history, which syncs to Garmin Connect.

## Single dashboard

Everything is shown on one screen, no paging:

```
        SAUNA          phase / status (orange = sauna, blue = relax)
        3:01           time in the current phase (big)
      total 12:34      total elapsed time
  HR 132      78°C     heart rate | temperature
  84 kcal     S2 R1    calories   | sauna/relax counts
       14:35           time of day
```

On **Instinct** watches the current phase is drawn as an icon inside the
sub-display lens — a play triangle for READY, a flame for SAUNA, a Z
shape for RELAX, and two vertical bars for PAUSED — instead of the
SAUNA / RELAX label, and the phase timer sits to the left of the lens.
Everything else is the same.

## Settings

Long-press **MENU** (the long-press of the UP button on Fenix / Epix)
when no session is recording to open the **Settings** menu:

- **Vibration** — turn haptic feedback on or off (persisted across sessions;
  also respects the watch's system vibration setting).
- **Touch** *(touch-screen watches only)* — enable or disable touch controls
  on the main dashboard (**Off** by default so water drops or skin brushes
  cannot pause a session; persisted across sessions).
- **About** — shows the app version and a QR code linking to the source
  repository.

## Watch sounds in the sauna

Sauna Tracker itself never plays audio tones (it only uses vibration, which
you can turn off in **Settings → Vibration**). Any beeps you hear come from
the watch firmware (button key tones, activity start/lap tones, or phone
notifications). Garmin Connect IQ does not provide an API for apps to mute
watch sounds or enable Do Not Disturb automatically — to keep the sauna quiet,
turn on **Do Not Disturb** from your watch's Controls menu (or disable key /
alert tones in watch settings) before starting a session.

## More

- [Changelog](CHANGELOG.md)
- [Development guide](DEVELOPING.md) — building from source, sideloading, releasing
- Licensed under the [MIT License](LICENSE)
