# Glowroom

Glowroom is a Flutter prototype for browsing spa services. Users can select a service, view its details, and add it to a cart. The checked-in code covers browsing and cart interactions; this README does not assume a production booking or payment system.

## How it works

- Flutter screens handle service discovery, details and cart interactions.
- Cloud Firestore supplies service data through a Provider view model.
- A separate cart provider holds the selected services.

## Run locally

Install Flutter with Dart `^3.10.7` support and configure a test Firebase project with Cloud Firestore. For service listings, add test records to the `glowroom` collection matching the model in `lib/model/`.

```sh
git clone https://github.com/kanhaiyasoni2005-wq/Glowroom.git
cd Glowroom
flutter pub get
flutter run
```

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | Firebase initialization and provider setup |
| `lib/screen/` | Home, service details, cart and navigation |
| `lib/provider/` | Service and cart state |
| `lib/model/` | Service data model |

To smoke-test, open a test service, add it to the cart, and check that the selected service appears.
