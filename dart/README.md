# Word Opposites API - Dart/Flutter Client

Word Opposites looks up the opposites of any English word across all of its meanings, from Open English WordNet. Pass a word to receive an array of contrasting and opposing words, the word's main meaning first, plus the same opposites grouped by part of speech.

[![pub package](https://img.shields.io/pub/v/apiverve_wordopposite.svg)](https://pub.dev/packages/apiverve_wordopposite)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Word Opposites API](https://apiverve.com/marketplace/wordopposite?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_wordopposite: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_wordopposite/apiverve_wordopposite.dart';

void main() async {
  final client = WordoppositeClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'word': 'hot'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "word": "hot",
    "opposites": [
      "cold",
      "cool",
      "chilly",
      "freezing",
      "frigid"
    ],
    "senses": [
      {
        "partOfSpeech": "adjective",
        "opposites": [
          "cold",
          "cool",
          "chilly",
          "freezing",
          "frigid"
        ]
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Word Opposites API](https://apiverve.com/marketplace/wordopposite?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/wordopposite](https://docs.apiverve.com/ref/wordopposite?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
