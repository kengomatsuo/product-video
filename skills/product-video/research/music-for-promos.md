# Music for app/website promos

Why loop-based tech-house beds such as Mixkit's "Hazy After Hours" and the cheerful-ukulele "happy corporate" packs read as stock under a product film, and what real product promos actually use instead.

## What real product promos use

### Apple

Apple's product films (iPad, MacBook Air, and the wider ad catalogue) lean on **musical minimalism in the Steve Reich sense**, not on EDM energy. The clearest documented case: Chilly Gonzales' "Never Stop" (used across multiple iPad ads) opens with a steady four-feel pulse on shakers plus layered finger-snaps, then a piano plays a 9‑note pattern that steps through only three pitches; a second piano enters against the 4/4 feel to create polyrhythmic tension; a third piano and hand-claps on 2 and 4 arrive later. Nothing "drops" — the track *accumulates*, one voice at a time. The MacBook Air spot (Mophonics) does the same trick from a single sustained piano chord that pulsates and multiplies into higher registers. ([brettworks: Apple Commercials and Musical Minimalism](https://brettworks.com/2010/11/12/apple-commercials-and-musical-minimalism/))

Apple's September 2026 keynote ("Surprise and Shine") still used full vocal/indie songs for the big reveals (Genesis Owusu's "Stampede" for iPhone 18 Pro, Dylan Thom's "SAS" for the foldable iPhone Duo, Michigander's "Taxi" for the closing product film) — but those are marketing needle-drops for the live event, not the instrumental beds under app/feature b-roll, which is the closer analogue to an app promo. ([Analytics Insight: Apple iPhone Launch 2026 songs](https://www.analyticsinsight.net/news/apple-iphone-launch-2026-songs-played-during-every-product-reveal))

### Samsung

Samsung's "Over the Horizon" is the throughline of every Galaxy Unpacked film since 2011, re-arranged each year — Korean Gugak orchestra (2024), big-band jazz (2025), and for 2026 a full orchestral arrangement ("A Soundtrack of the Earth") performed by the Royal Philharmonic Orchestra and mixed in Dolby Atmos by Jonathan Allen. The consistent trait across every arrangement: it is a **melodic theme played by real or realistic instruments**, never a loop-based EDM bed, and it scales its arrangement (jazz, orchestral, Gugak) rather than its energy level. ([Samsung Design: Over the Horizon](https://design.samsung.com/global/contents/over-the-horizon/))

### Indie app launch films (Raycast, Linear, Things 3, CleanShot X, Arc, Notion, etc.)

None of these publish composer or track credits in a way general web search surfaces (checked directly — no YouTube-description or press credit for any of Raycast, Linear, Things 3, CleanShot X, or Arc's launch films came up). This is itself informative: **premium app launch films use custom-composed or heavily-licensed beds that are deliberately not identifiable/traceable**, which is exactly why "sounds like a stock library" is the failure mode to avoid — the whole point is that it should not sound sourceable. Absent a citable credit, the traits below are drawn from the two documented cases above (Apple, Samsung) plus the stock-music industry's own account of why cheap stock reads as cheap.

### Why stock music sounds "NCS/DIY"

Per FILMPAC and GMP Music's own explanations of the stock-music market: open-submission libraries mix polished cues with rough demos at the same star rating, so low-effort, generic tracks sit next to good ones; certain genre patterns (the EDM build → drop, the "inspirational" corporate strum, the four-on-the-floor tech-house kick) get reused so often across ads that they read as cliché the moment they're recognized, and standard tracks are never tuned to the specific edit the way a commissioned score is. ([GMP Music: Stock vs production music](https://www.gmpmusic.com/resources/stock-music-vs-production-music), [FILMPAC: What is stock music?](https://filmpac.com/what-is-stock-music/))

Concretely, in Mixkit's tech-house/techno catalogue (`<library>/audio/LIBRARY.md`), the clanky drums a listener hears map to a measurable trait: **the sub-90 Hz band sits within 2–4 dB of the full-band RMS** — i.e. the kick/sub-bass is nearly as loud as the entire mix. That is the technical signature of a four-on-the-floor techno/house kick pattern, and it is what reads as "gym playlist" rather than "product film."

### Distilled traits for a calm, premium app promo bed

One reference, for a calm instrumental bed. A film's own pool is ranked against its reference films' tracks, voice included (`references/audio.md` section 1).

| Trait | What works (Apple/Samsung-style) | What reads as NCS/DIY |
|---|---|---|
| Tempo | 90–130 BPM, felt rather than driven | 128 BPM+ four-on-the-floor, aggressively metronomic |
| Instrumentation | Felt/una-corda piano, plucked synth or pizzicato, soft Rhodes, warm analog pads, real or realistic strings | Distorted/sidechained bass synth, EDM supersaws, canned "epic" brass stabs |
| Low end | Clean — sub-90 Hz sits 10 dB+ below full-band RMS | Sub-90 Hz within ~5 dB of full-band RMS — the kick dominates the mix |
| Arrangement | Sparse intro (1–2 voices), one new voice added at a time, a clear but gentle lift under the payoff moment — never a hard drop | Build → silence → drop, the EDM structure copy-pasted into a 30-second ad |
| Mix/dynamics | Moderate dynamic range, the track breathes | Everything hits 0 dB, brickwalled, no dynamics |
| Emotional register | Confident, unhurried, a little wonder | "Inspirational," "motivational," cheerful-ukulele happy-corporate |
