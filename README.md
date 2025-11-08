# json_data_loader

[![pub package](https://img.shields.io/pub/v/json_data_loader.svg)](https://pub.dev/packages/json_data_loader)

A lightweight and flexible JSON loader for Flutter apps.  
Load JSON from **assets** or **network** and map it directly to your Dart models.

---

## Features

- Load JSON from **local assets** or **remote APIs**
- Map JSON to **any model** via `fromJson` function
- Supports **List** or **Map** structures
- Simple, lightweight, **no caching** — always fetch fresh data
- Uses **compute** for parsing large JSON efficiently
- Fully Flutter compatible (uses `rootBundle` for assets)

---

## Installation

Add the dependency in your `pubspec.yaml`:

```yaml
dependencies:
  json_data_loader: ^1.0.0
