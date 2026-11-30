# Flutter bill splitter (demo)

Small Flutter app, Arabic RTL UI: enter a total, pick number of people and a service %, get each person's share.

- Logic: `splitBill()` in `lib/main.dart`
- Tests: `test/widget_test.dart` (unit test for the math + widget test for the UI). Run: `flutter test`
- CI: GitHub Actions runs `flutter test`, then builds the web version and publishes it to GitHub Pages.

By Ahmed Sayed, A.S. Digital Studio.
