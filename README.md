# kmpy-opentelemetry-semantic-conventions

Kotlin Multiplatform transliteration scaffold for [opentelemetry-semantic-conventions `v0.67b1`][upstream].

- **Upstream archive**: `opentelemetry_semantic_conventions-0.67b1.tar.gz`
- **SHA-256**: `5df8882bf844fb44d1a8e9be1ac71264fbb8a810e3a88bc677677f486c8e6208`
- **License**: `Apache-2.0`
- **Kotlin namespace**: `io.github.kotlinmania.opentelemetrysemconv`
- **Package source root**: `tmp/opentelemetry_semantic_conventions-0.67b1/src/opentelemetry/semconv/` (132 package `.py` modules)
- **Upstream source inventory (excl. tests/docs)**: 132 `.py`
- **Sibling `kmpy-*` dependencies**: `kmpy-opentelemetry-api`, `kmpy-typing-extensions`

## Transliteration & Verification

```sh
./scripts/regenerate-python.sh
./scripts/regenerate-python.sh --check
./gradlew test
./gradlew build
```

[upstream]: https://github.com/open-telemetry/opentelemetry-python
