# Lab 11 – Notes

## Part 1
**Field types in product.json**
- Number: `price` (9.99), `id`, `rating`, `stock`
- List of strings: `tags` (["beauty", "mascara"]), `images`
- Nested object: `dimensions` ({width, height, depth}), `meta`
- List of objects: `reviews`

**/products/0**
- Status code: 404
- Body: `{"message":"Product with id '0' not found"}`
- peek.dart printed `404`, `null`, `Null`: it parsed the error body as if it were a product and got nulls instead of crashing. That's why the status must be checked before parsing.

## Part 2
**`json['price'] as double` when the server sends `10`?**
`jsonDecode` turns `10` into an `int`, and `as double` throws a `TypeError` ("int is not a subtype of double"). It's found at **run time**, not compile time, because the compiler can't know what the server will send. Fix: `(json['price'] as num).toDouble()`.

**Why test fromJson with a saved file instead of a live request?**
It's fast, works offline, and the data never changes, so the test only fails when my code is wrong, not when the internet is down or DummyJSON changes its data.

**Missing tags decision:** if `tags` is missing, the model uses an empty list (`?? const []`) instead of crashing. A product without tags is still a valid product.

## Part 4
**Leaving the screen during `?delay=3000` without the isClosed check?**
BlocProvider closes the Cubit when the screen is popped. When the response arrives 3 s later, `emit` is called on a closed Cubit and throws a `StateError` ("Cannot emit new states after calling close"). `if (isClosed) return;` stops that.

**Why `isA<…>()` instead of `ProductsLoaded([...])`?**
The state classes don't override `==`, so two `ProductsLoaded` objects with the same products are still different objects and would never be equal. `isA` only checks the type. To compare by value, I'd override `==` and `hashCode` (or extend `Equatable`), comparing the list with `listEquals`.

## Part 5
**T15 – cancel proof:** with `delay: 3000`, I searched "phone" and immediately "laptop". After about 3 s, only laptop results appeared. The phone search was cancelled by `restartable()`, and its late result never reached the screen.

## Checkpoint questions

**1. Trace one product from response to screen**
1. `String`: the HTTP response body, in `data/product_api.dart` (`_get`)
2. `Map<String, dynamic>`: `jsonDecode` in `_get`, the only place JSON is decoded
3. `ProductPage` → `List<Product>`: `ProductPage.fromJson` / `Product.fromJson` in `models/`
4. `ProductsLoaded` state: emitted by `ProductsCubit.load()` in `cubit/products_cubit.dart`
5. Widget: `BlocBuilder` + `switch` in `screens/products_screen.dart` builds a `ProductTile` (`widgets/product_tile.dart`)

**2. Which errors can getProducts meet, and what does the user see?**
| Error | Becomes | User sees |
|---|---|---|
| Server too slow (`TimeoutException`) | ApiException | "The server is taking too long..." + Retry |
| No internet (`http.ClientException`) | ApiException | "No internet connection..." + Retry |
| 404 / 500 status | ApiException | "We could not find..." / "Server error (500)..." + Retry |
| Body isn't JSON (`FormatException`) | ApiException | "The server sent data we could not read." + Retry |

All of them end up as the `ProductsError` state: an icon, the message and a Retry button.

**3. Cubit or Bloc?**
Cubit when actions are simple method calls that can just run: the product list (load, retry, refresh, load more) and details. Bloc when inputs are events that can overlap and need timing control: search, where a new query must cancel the old one with `restartable()`. Cubit is less code; Bloc gives you event transformers.

**4. What does restartable() do, and what about the default?**
When a new `SearchSubmitted` arrives while the previous one is still waiting, `restartable()` cancels the old handler, so its late `emit` is ignored. The default transformer is concurrent: both searches run, and whichever finishes **last** wins. If "phone" answered after "laptop", the user would see phone results under the word "laptop", or the results would flicker between the two.

**5. Why must widgets never call http.get or read a Map directly?**
1. **Testing and separation:** network and parsing logic in one class can be tested with MockClient and no device. The UI only draws states, and changing the API (e.g. to my own backend) touches one file.
2. **Rebuilds and safety:** `build` runs many times, so a request there would fire again on every rebuild. Raw Maps have no type checking, so a typo like `json['prise']` only fails at runtime in the UI. Models catch these at compile time.