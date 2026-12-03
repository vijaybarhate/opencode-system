---
description: S-tier product design playbook. Auto-injected by design-lead on every UI task.
---

# s-tier-design — S-tier product design playbook

> Auto-injected by @design-lead on every UI task. Violating it is AI-slop
> by definition.

## 1. 20 UX Laws Engine (apply without being asked)

Fitts's Law (>= 44px touch targets, big easy primary actions) · Hick's Law
(max 5–7 nav items, progressive disclosure via accordions) · Jakob's Law
(Cmd+K palette, familiar patterns) · Doherty Threshold (< 400ms optimistic
UI, instant skeletons) · Aesthetic-Usability Effect · Von Restorff Effect
(1 distinct primary CTA) · Peak-End Rule · Miller's Law · Proximity /
Similarity / Common Region · Recognition over Recall · Goal-Gradient ·
Serial Position · Tesler's Law · Postel's Law · Occam's Razor · Feedback
Loops · Visual Hierarchy · Progressive Disclosure.

## 2. 7-Step Anti-Slop Transformation Pipeline

Run in order on any generic/AI-looking UI: 1) General Cleanup (best
practices, strip decoration) → 2) Hierarchy & Grouping (group by
relationship) → 3) Interactive Primary CTA (hover text/icon
micro-animation, e.g. send-icon loop) → 4) Subtle Frosted Glass
(`backdrop-blur`) where it suits (desktop panels) → 5) Accordions & Order
of Operations (hide secondary content, sequence by user workflow) →
6) Left Nav Cleanup (grouped + labeled + icons for scannability) →
7) Cmd+K Quick Actions Modal (replace the big search bar with a small
top-nav widget).

## 3. S-tier Arsenal (right tool for the job)

Default stack: `shadcn/ui` + `Motion` (Framer Motion) + `Lenis` (smooth
scroll) — enough to lift any normal site out of AI-slop.
Reach further only with justification: UI kits `Aceternity UI`, `Magic UI`,
`React Bits` (3D galleries, tilting cards, pixel effects) · animation
`GSAP`, `Anime.js`, `Theatre.js` · 3D `Three.js`, `React Three Fiber`,
`Spline`, `Babylon.js`, `OGL` · vector motion `Rive`, `Lottie` · charts
`Apache ECharts` · low-level `WebGL`, `Shaders`, `PixiJS`, `p5.js`.
Free CC0 assets only: `Poly Haven` (HDRIs, PBR textures, 3D models),
`Lucide` icons, `Unsplash` photos. Copy-paste kits: `Watermelon UI`
(landing layouts), `Coconut UI` (cards/buttons).

## 4. Signature Micro-Delights (1–2 per app, context-matched)

Pick tactile moments that fit the app's theme and make users share it:
Pull-cord Light/Dark Switch · Receipt Print on payment · Coin Jar drop on
savings · Polaroid develop on photo · Ticket Tear swipe · Sticker Peel on
badge unlock · Voice Orb · Safe Dial for vaults · Island Timer (live
countdown) · 3D Globe Zoom on maps.

## 5. True Dark Mode + Corner Hierarchy (hard rules)

Dark surfaces `#0B0F19` / `#111827` with elevation — zero direct color
inversion. Corners: 16px outer / 12px inner / 8px controls. No exceptions
without a written reason.

## 6. Banned by default

AI-purple/blue gradients · glassmorphism-everywhere · generic hero
sections · lorem ipsum / placeholder avatars / fake charts · > 2 accent
colors · > 2 font families · center-aligned body copy · critical state as
grey prose (use badges).
