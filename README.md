# femifleming/tap

One Homebrew tap for all of Femi Fleming's instruments, effects and tools. Each project still lives in its own repo; this is just the one place to install them from.

## Setup (once)

```sh
brew tap femifleming/tap
brew trust --tap femifleming/tap     # Homebrew 7 and newer
```

The apps and plug-ins are signed but not notarised. The casks clear the download quarantine for you, so they open and load in your DAW without warnings.

## Instruments and effects (macOS)

| Install | What you get | Repo |
|---|---|---|
| `brew install --cask femifleming/tap/chloaelis` | **Chloaelis**: dual-channel filter, tube and delay instrument with a Lorenz attractor. App, AU, VST3 | [Chloaelis](https://github.com/femifleming/chloaelis) |
| `brew install --cask femifleming/tap/chloaeilius` | **Chloaeilius**: Chloaelis as spatial audio (Ambisonics). App, AU, VST3, CLAP | [Chloaelis](https://github.com/femifleming/chloaelis/tree/main/Chloaeilius) |
| `brew install --cask femifleming/tap/cloudfin` | **Cloudfin**: dreamy, floating multi-effect in any order. App, AU, VST3 | [faltung](https://github.com/femifleming/faltung/tree/main/cloudfin) |
| `brew install --cask femifleming/tap/leitner` | **Leitner**: a spatialization plug-in after Bernhard Leitner and Iannis Xenakis, an Ambisonics encoder (3rd–7th order, 7th by default). App, AU, VST3, CLAP | [Leitner](https://github.com/femifleming/leitner) |
| `brew install --cask femifleming/tap/ex-gf` | **EX-GF**: nine disting EX-style instruments and effects (Multisample, Poly Wavetable, Poly FM, Poly Exciter, Granulator, Multi-FX, Resonator, Spectral Freeze, Macro Oscillator 2). Apps, AU, VST3 | [ex-gf](https://github.com/femifleming/ex-gf) |
| `brew install --cask femifleming/tap/ex-gf-sd-card` | **EX-GF SD card**: the free sample library (multisamples, wavetables, exciters), into `~/Music/EX SD Card` | [ex-gf](https://github.com/femifleming/ex-gf) |
| `brew install --cask femifleming/tap/nabra` | **Nabra**: knobless tapestry modular synth after Peter Blasser's Nabra. App, AU, VST3 | [nabra](https://github.com/femifleming/nabra) |
| `brew install --cask femifleming/tap/nabruh` | **Nabruh**: Nabra, up close — the same tapestry synthesizer with a zoom and pan view sized for laptops. App, AU, VST3 | [nabruh](https://github.com/femifleming/nabruh) |
| `brew install --cask femifleming/tap/pinkiepiesballoonshop` | **Pinkie Pie's Balloon Shop**: a multi-effect you play as balloons. App, AU, VST3 | [PinkiePiesBalloonShop](https://github.com/femifleming/pinkiepiesballoonshop) |
| `brew install --cask femifleming/tap/pinkiepiesballoonpalace` | **Pinkie Pie's Balloon Palace**: the Balloon Shop in spatial audio, an Ambisonics encoder (1st–7th order, 7th by default). App, AU, VST3, CLAP | [PinkiePiesBalloonShop](https://github.com/femifleming/pinkiepiesballoonshop/tree/main/BalloonPalace) |
| `brew install --cask femifleming/tap/openprocess` | **openprocess**: loop workspace after Oval's ovalprocess, with a timeline up to 30 minutes that cuts or glides between scenes, and a spectral freeze. App, AU, VST3 | [poppsphere-bundle](https://github.com/femifleming/poppsphere-bundle) |
| `brew install --cask femifleming/tap/openfield` | **openfield**: openprocess as an Ambisonics encoder (1st–7th order): 12 motions incl. boids and lorenz, a turnable globe, a spatial meter, glides between scenes (formerly opensphere). App, AU, VST3, CLAP | [poppsphere-bundle](https://github.com/femifleming/poppsphere-bundle) |
| `brew install --cask femifleming/tap/quell` | **Quell**: dynamic resonance suppressor. App, AU, VST3 | [poppsphere-bundle](https://github.com/femifleming/poppsphere-bundle) |
| `brew install --cask femifleming/tap/faltung` | **faltung**: drums, processes and bass for minimal, microhouse, deep house and dubstep: kt1 kit and kt2 loop drum machines, eight drum modules (bd1 sd2 rm3 hh4 cp6 pc7 cl8 tm9), six effects (mc3 micro, dl4 dub, rv5 room, sw6 swing, fl7 filter, gl8 glue), wb1 wub (dubstep / neuro bass) and ms0 master, each with a DEEP button (faltung's deep-house mode, formerly the separate faltung deep); ConvoSolution (convolution reverb), ObliqSound and ObliqSonic (synth and its third-order Ambisonics twin, also a CLAP); and sndstudio, a standalone DAW built from the suite (app only). Apps (in /Applications/faltung), AU, VST3 (ObliqSonic also CLAP); PDF manuals. Each product is also a cask of its own: see below | [faltung](https://github.com/femifleming/faltung) |
| `brew install --cask femifleming/tap/partials` | **Partials**: additive synthesizer with image resynthesis, in the faltung look. App, AU, VST3; PDF manual | [faltung](https://github.com/femifleming/faltung/tree/main/partials) |
| `brew install --cask femifleming/tap/kaats` | **Kaats**: a ping pong delay that is a ball in a box — the box's width is the stereo spread and the echo time, its height the feedback; shake the window to knock the ball about. AU, VST3 | [kaats](https://github.com/femifleming/kaats) |
| `brew install --cask femifleming/tap/spreekbuis` | **spreekbuis**: Dutch as an instrument — the Tongval course's words as a tempo-synced lesson loop with karaoke and MIDI out, a granular word cloud with whispered translations, a vowel-chart formant pad, the Dutch g, and an Orca UDP bridge; renders its voice bank with the Mac's best Dutch voice. App, AU, VST3; PDF manual | [spreekbuis](https://github.com/femifleming/spreekbuis) |
| `brew install --cask femifleming/tap/spraakmaker` | **spraakmaker**: speech computer instrument (Klatt formant synthesis, English and Dutch; an homage after the Phonemer by moddict) with vocoder and vosinger modes, microtonal tunings, 100 presets. App, AU, VST3; PDF manual | [spreekbuis](https://github.com/femifleming/spreekbuis) |
| `brew install --cask femifleming/tap/sleepcousonique` | **sleepcousonique**: dream-journal patch language and modular editor for the Teenage Engineering SP-1, with its SP-1 firmware. App (macOS; Windows zip on the releases page) | [sleepcousonique](https://github.com/femifleming/sleepcousonique) |
| `brew install --cask femifleming/tap/orca-seaflake` | **Orca Seaflake**: live-coding grid sequencer for MIDI, OSC and UDP, with Song Mode. App | [orca_seaflake](https://github.com/femifleming/orca_seaflake) |
| `brew install --cask femifleming/tap/pilot-sealflake` | **Pilot Sealflake**: the synth Orca plays with `;`, with monome Teletype and a Just Friends engine built in. App, AU, VST3 | [orca_seaflake](https://github.com/femifleming/orca_seaflake/tree/main/pilot) |
| `brew install --cask femifleming/tap/orca-seaflake-tt` | **Orca Seaflake TT** (beta): Orca Seaflake as monome Teletype firmware; the emulator, flasher and help, Apple Silicon. App | [orca_seaflake/teletype](https://github.com/femifleming/orca_seaflake/tree/teletype-beta/teletype) |
| `brew install --cask femifleming/tap/orca-seaflake-tt-alt` | **Orca Seaflake TT Alt** (beta): the same with alt+o to the stock Teletype screens (16 scenes, no Teletype help). App | [orca_seaflake/teletype (alt)](https://github.com/femifleming/orca_seaflake/tree/teletype-alt/teletype) |
| `brew install --cask femifleming/tap/tantri` | **Tantri**: physically modelled sitar, tabla and tanpura in just-intonation shrutis; **Tantri Akasha** and **Tantri Akasha FX**, the same as moving Ambisonic sources (1st–7th order) with a 3D view, Doppler, early reflections and four modulators. Apps, AU, VST3; Akasha also CLAP; PDF manual | [tantri](https://github.com/femifleming/tantri) |
| `brew install --cask femifleming/tap/neurosonde` | **Neurosonde**: an audio effect that trains a neural network (VAE, GRU, self-organising map) on what it hears and resynthesises it through 18 engines (DDSP, granular Hopfield recall, modal, bowed, scanned, swarm …), with gain staging and a lab page; **Neurosonde Space**, the same into Ambisonics / binaural. Apps, AU, VST3; PDF manual | [neurosonde](https://github.com/femifleming/neurosonde) |
| `brew install --cask femifleming/tap/putz` | **putz**: cleaner — caches, app and plug-in leftovers, crash dumps, duplicates, orphaned files, startup items, disk map. App (Apple Silicon, macOS 14+; Windows and Linux builds on the releases page) | [bordwerkzeug](https://github.com/femifleming/bordwerkzeug) |
| `brew install --cask femifleming/tap/umleitung` | **umleitung**: route, process and record the Mac's sound — virtual devices, app capture, plug-ins, recorder, hi-fi system eq. App (Apple Silicon, macOS 14+; Windows and Linux builds on the releases page) | [bordwerkzeug](https://github.com/femifleming/bordwerkzeug) |
| `brew install --cask femifleming/tap/sondugrande` | **Sondugrande**: SoundGrain's drawn grain trajectories in 3D, encoded to Ambisonics (up to 7th order) with binaural monitoring. App (Apple Silicon) | [sondugrande](https://github.com/femifleming/sondugrande) |
| `brew install --cask femifleming/tap/sondugrande-plugin` | **Sondugrande plug-in**: Sondugrande in your DAW. VST3, CLAP | [sondugrande](https://github.com/femifleming/sondugrande) |
| `brew install --cask femifleming/tap/oneirophone` | **Oneirophone**: an instrument of difference tones, after Alex Chechile. App, AU, VST3; PDF manual | [oneirophone](https://github.com/femifleming/oneirophone) |
| `brew install --cask femifleming/tap/tongval` | **Tongval**: a Dutch course from zero to B1 that speaks every line and listens when you say it back. App (Windows and Linux builds on the releases page) | [bordwerkzeug](https://github.com/femifleming/bordwerkzeug) |
| `brew install --cask femifleming/tap/flugschreiber` | **Flugschreiber**: notes, and everything for applying to residencies, grants and open calls: a planner that reads the link of a call, a board of deadlines, an organiser for loose notes, a checker for spelling and style. App (Apple Silicon, macOS 14+); Windows and Linux packages are on its releases page | [bordwerkzeug](https://github.com/femifleming/bordwerkzeug) |
| `brew install --cask femifleming/tap/warteschleife` | **warteschleife**: a music player over the Music library, with smart playlists by bpm, genre, label and vibe that it sends back to Music for the iPhone. App (Apple Silicon and Intel, macOS 14+) | [bordwerkzeug](https://github.com/femifleming/bordwerkzeug) |
| `brew install --cask femifleming/tap/wirewood` | **Wirewood**: a workbench for learning to code for sound and hardware, 26 modules of short checked lessons. App (Apple Silicon) | [bordwerkzeug](https://github.com/femifleming/bordwerkzeug) |
| `brew install --cask femifleming/tap/uniqlo-screensaver` | **UNIQLO SCREENSAVER** (unofficial fan rebuild): the old Flash UNIQLO SCREENSAVER and UNIQLOCK seasons 1–6 as a native macOS screen saver, with its films and music (about 750 MB). Not affiliated with UNIQLO. Screen saver (macOS 13+; Windows zip on the releases page) | [uniqlo-screensaver](https://github.com/femifleming/uniqlo-screensaver) |


### faltung, one product at a time

Every faltung product is its own cask too (instead of the whole `faltung` cask, not beside it; Partials and Cloudfin are listed above):

| Install | What you get |
|---|---|
| `brew install --cask femifleming/tap/faltung-kt1` … `faltung-kt2` | kt1 kit / kt2 loop drum machine |
| `faltung-bd1` `faltung-sd2` `faltung-rm3` `faltung-hh4` `faltung-cp6` `faltung-pc7` `faltung-cl8` `faltung-tm9` | the eight drum modules |
| `faltung-mc3` `faltung-dl4` `faltung-rv5` `faltung-sw6` `faltung-fl7` `faltung-gl8` | the six effects |
| `faltung-wb1` · `faltung-ms0` | wub bass · master |
| `faltung-sndstudio` | the standalone DAW (app only) |
| `convosolution` · `obliqsound` · `obliqsonic` | convolution reverb · synth · its Ambisonics twin (also a CLAP) |

Each is App, AU, VST3 with its manual; prefix the names with `femifleming/tap/`. Without Homebrew, or on Windows and Linux: the single downloads on the [faltung releases page](https://github.com/femifleming/faltung/releases/latest).

### Everything at once

```sh
brew install --cask femifleming/tap/chloaelis femifleming/tap/chloaeilius \
  femifleming/tap/cloudfin femifleming/tap/leitner \
  femifleming/tap/ex-gf femifleming/tap/ex-gf-sd-card \
  femifleming/tap/nabra \
  femifleming/tap/pinkiepiesballoonshop femifleming/tap/pinkiepiesballoonpalace \
  femifleming/tap/orca-seaflake femifleming/tap/pilot-sealflake \
  femifleming/tap/openprocess femifleming/tap/openfield femifleming/tap/quell femifleming/tap/sleepcousonique \
  femifleming/tap/faltung femifleming/tap/partials \
  femifleming/tap/spreekbuis femifleming/tap/spraakmaker femifleming/tap/tantri femifleming/tap/neurosonde \
  femifleming/tap/sondugrande femifleming/tap/sondugrande-plugin femifleming/tap/oneirophone femifleming/tap/tongval \
  femifleming/tap/umleitung femifleming/tap/flugschreiber femifleming/tap/warteschleife femifleming/tap/wirewood \
  femifleming/tap/kaats femifleming/tap/nabruh
```

## Command-line tools and Linux

| Install | What you get |
|---|---|
| `brew install --formula femifleming/tap/orca-seaflake-terminal` | **Orca Seaflake for the terminal** (macOS and Linux, needs Node): `orca-seaflake` |
| `brew install --formula femifleming/tap/pilot-sealflake` | **Pilot Sealflake for Linux** (x86_64 and ARM64): `pilot-sealflake`, VST3, LV2 |
| `brew install --formula femifleming/tap/nabra` | **Nabra for Linux** (x86_64): app, VST3, LV2. Run `nabra-link-plugins` once afterwards |
| `brew install --formula femifleming/tap/ex-gf` | **EX-GF built from source** (macOS and Linux): VST3, AU / LV2, standalone apps |

`ex-gf`, `nabra` and `pilot-sealflake` are both a cask (prebuilt Mac app) and a formula (Linux / from source). That's why the commands above always say `--cask` or `--formula`.

## Windows (Scoop)

This repo is also a [Scoop](https://scoop.sh) bucket:

```powershell
scoop bucket add femifleming https://github.com/femifleming/homebrew-tap
scoop install femifleming/nabra
scoop install femifleming/orca-seaflake
scoop install femifleming/pilot-sealflake
```

## Updating and removing

```sh
brew update && brew upgrade --cask        # every installed cask, these included
brew uninstall --cask femifleming/tap/cloudfin
brew uninstall --zap --cask femifleming/tap/cloudfin    # also removes its settings
```

## Coming from the old per-instrument taps

Earlier, each instrument had its own tap (`femifleming/cloudfin`, `femifleming/nabra`, `femifleming/orca_seaflake`, `femifleming/pinkiepiesballoonshop`, `femifleming/ex-gf`). They still work, but new versions land here. To switch:

```sh
brew uninstall --cask cloudfin                 # for each one you have
brew untap femifleming/cloudfin femifleming/nabra femifleming/orca_seaflake \
  femifleming/pinkiepiesballoonshop femifleming/ex-gf
brew install --cask femifleming/tap/cloudfin
```

## For the maintainer

- Casks are in `Casks/`, formulae in `Formula/`, the Scoop manifest in `bucket/`.
- Check before pushing: `brew style femifleming/tap` and `brew audit --tap femifleming/tap`.
- Clear quarantine with `preflight_steps` / `postflight_steps`. Homebrew 7 rejects plain Ruby `preflight do` / `postflight do` blocks.
