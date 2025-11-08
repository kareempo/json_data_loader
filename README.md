# json_data_loader

[![pub package](https://img.shields.io/pub/v/json_data_loader.svg)](https://pub.dev/packages/json_data_loader)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-Yes-blue.svg)](https://flutter.dev)
[![Build Status](https://img.shields.io/badge/build-passing-brightgreen.svg)](#)
[![Coverage](https://img.shields.io/badge/coverage-100%25-brightgreen.svg)](#)

A **lightweight and flexible JSON loader** for Flutter apps.  
Load JSON from **local assets** or **network APIs** and map it directly to your Dart models.

---

## Features

- Load JSON from **assets** (local files) or **network** (HTTP URLs)
- Map JSON to **any Dart model** via `fromJson` function
- Supports **List** and **Map** JSON structures
- **No caching** — always fetch fresh data
- Uses **compute()** to parse large JSON without blocking the UI
- Flutter compatible (uses `rootBundle` for assets)
- Easy integration in **any Flutter project**

---

## Installation

Add the dependency in your `pubspec.yaml`:

```yaml
dependencies:
  json_data_loader: ^1.0.0
```

Then run:

```bash
flutter pub get
```

---

## Quick Start / Usage

### 1️⃣ Load a list of models from a local asset

```dart
import 'package:json_data_loader/json_data_loader.dart';
import 'posts_model.dart';

final posts = await JsonDataLoader.loadList<PostsModel>(
  source: JsonSource.asset('assets/posts.json'),
  fromJson: (json) => PostsModel.fromJson(json),
);
```

### 2️⃣ Load a list of models from a network API

```dart
final posts = await JsonDataLoader.loadList<PostsModel>(
  source: JsonSource.network('https://jsonplaceholder.typicode.com/posts'),
  fromJson: (json) => PostsModel.fromJson(json),
);
```

### 3️⃣ Load a single object from JSON

```dart
final user = await JsonDataLoader.loadObject<UserModel>(
  source: JsonSource.network('https://example.com/user/1'),
  fromJson: (json) => UserModel.fromJson(json),
);
```

---

## Example Flutter Widget

```dart
class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: FutureBuilder<List<PostsModel>>(
        future: JsonDataLoader.loadList<PostsModel>(
          source: JsonSource.network(
              'https://jsonplaceholder.typicode.com/posts'),
          fromJson: (json) => PostsModel.fromJson(json),
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No data'));
          }

          final posts = snapshot.data!;
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, i) {
              final post = posts[i];
              return ListTile(
                title: Text(post.title),
                subtitle: Text(post.body),
              );
            },
          );
        },
      ),
    );
  }
}
```

---

## Model Example

```dart
class PostsModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  PostsModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostsModel.fromJson(Map<String, dynamic> json) => PostsModel(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        body: json["body"],
      );
}
```

---

## Example Folder

You can check a full working example in the [`example/`](example/) folder of this package.  
It demonstrates how to load JSON from both **assets** and **network**.

---

## Notes

- Ensure your JSON structure matches the model you are mapping.  
- Large JSON files are parsed using `compute()` to avoid UI blocking.  
- No caching: every call fetches fresh data from the source.  
- Works with both `List<dynamic>` and `Map<String, dynamic>` JSON structures.

---

## Contributing

Contributions are welcome!  
Fork the repository and submit pull requests for improvements or bug fixes.

---

## License

This project is licensed under the [MIT License](LICENSE).
