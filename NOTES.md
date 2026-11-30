
## Stretch 4 – Code generation
`ReviewGen` (lib/models/review_gen.dart) is the same model as my hand-written `Review`, generated with json_serializable. The generated `review_gen.g.dart` is almost identical to mine: `(json['rating'] as num).toInt()`, `json['comment'] as String`, `DateTime.parse(json['date'] as String)`. It also gives `toJson()` for free.
- **Pros:** no typos in keys or casts, toJson included, saves a lot of time on big models with many fields.
- **Cons:** 3 extra packages, a build step I must re-run after every change (`build_runner`), a generated file in the repo, and custom cases (renamed keys, defaults) need annotations like `@JsonKey`.
- Writing them by hand first meant I understand what the generator does, so I can read and debug its output.
