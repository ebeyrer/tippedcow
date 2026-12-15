# Tipped Cow

[![CI](https://github.com/ebeyrer/tippedcow/actions/workflows/ci.yml/badge.svg)](https://github.com/ebeyrer/tippedcow/actions/workflows/ci.yml)

The first spike for a 5-day take-home challenge: a Flutter app that decides if a photo is "tippable", that is, if there is a cow in it. It tests the plan of running a stock object detection model on the phone.

**The finished app is [Cow Spotter](https://github.com/ebeyrer/frontier_trial).** It replaced the stock model with a custom model that I trained. This repo stays public because it shows where the project started.

## Problem

A ranch company gave me five days to build a prototype app that finds cows in photos. I had not used machine learning before. This spike checks two questions before any time goes into data and training:

1. Can a Flutter app load a TensorFlow Lite model from its assets on iOS and Android?
2. Is a general model, trained on everyday objects, good enough to answer "is there a cow?"

## What I built

- A Flutter app with a home screen and a gallery picker (`image_picker`). The selected photo shows on the home screen.
- A stock **SSD MobileNet** detection model (`assets/ssd_mobilenet.tflite`) with its 90 COCO labels, one of which is `cow`.
- The Android setup that the model needs: the APK keeps `.tflite` files uncompressed, and the minimum SDK is API 26.
- A Firebase project config. Firebase is not started in this spike.

The spike stops before inference: the model is bundled but the app does not run it on the photo yet. The next steps moved to a new repo.

## Stack

Flutter, Dart, TensorFlow Lite (`tflite_v2`, `tflite_flutter`), SSD MobileNet (COCO), `image_picker`, Firebase (config only).

## What I learned

- The plumbing is the easy part. Two plugins and a few native build settings were enough to bundle a model in a Flutter app.
- The hard part is the model. A general model has 90 classes and was not trained for this task. So, in [Cow Spotter](https://github.com/ebeyrer/frontier_trial), I collected photos, trained a custom 6-class model (cow, horse, sheep, dog, cat and squirrel) and ran it on the device with Google ML Kit.
- A spike is worth a separate repo. The real app started clean, without the dead ends.

## Run it

Requirements: Flutter and an iOS or Android device or emulator. The web build is not supported, because the TensorFlow Lite plugins are native only.

```bash
flutter pub get
flutter run
flutter test   # smoke test: the app starts on the home screen
```

Tap **+** to select a photo from the gallery.
