# TinySteps

TinySteps is a small mindfulness iPhone app built with SwiftUI. It helps you complete three simple daily steps: move your body, breathe, and notice one thing you feel grateful for.

The app is intentionally quiet and lightweight. It has no account system, no network calls, no ads, and no in-app purchases. Progress is stored locally on the device.

## Features

- Three fixed daily steps
- Tap a step to mark it complete for today
- Rename each step with the edit button
- Daily streak tracking
- A different encouraging message each day
- Calm, mindfulness-inspired background and layout
- Local persistence with `UserDefaults`

## Run

Open `TinySteps.xcodeproj` in Xcode, choose an iPhone simulator, and press Run.

## Why I Made This

This is my first swift app built for fun with agent-assisted coding. I wanted a tiny app that feels positive, simple, and useful without becoming another complicated habit tracker.

## App Store Notes

- Set your own bundle identifier in Xcode before archiving.
- Use a free pricing tier in App Store Connect.
- The app stores habit data locally with `UserDefaults`.
