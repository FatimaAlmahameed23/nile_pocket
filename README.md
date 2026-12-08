<p align="center">
  <h1 align="center">Nile Pocket</h1>
  <p align="center">
    A small, fully offline travel companion for Egypt, built with Flutter.<br>
    Convert money, recognise banknotes, reach help fast, and know what things should cost.
  </p>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/Works-100%25%20offline-6B4126" alt="Works offline">
</p>

---

## About

I built Nile Pocket for my own trip to Egypt. When you travel you often have no
internet, you're unsure what a banknote is worth, and you don't know if a price
is fair. Nile Pocket puts the answers in one app that works **without any
internet connection**.

Everything you save (contacts, hotel info, your own price items) stays **on
your phone only**.

## Features

- **Convert**: convert between US Dollar (USD), Jordanian Dinar (JOD) and
  Egyptian Pound (EGP). Swap currencies in one tap and see the same amount in
  every currency. You set the rates yourself, and they're saved on your phone.
- **Banknotes**: see the front and back of USD, JOD and EGP notes, with what
  each note is worth in the other two currencies.
- **SOS**
  - **Emergency**: Egypt's emergency numbers (police, ambulance, fire,
    tourist police and more). Tap to call. Calls use the mobile network, not
    the internet.
  - **My contacts**: save your tour guide, a friend in Egypt or the embassy,
    by phone, WhatsApp, Instagram, Facebook or other.
  - **My hotel**: save the hotel name, phone, address (also in Arabic for
    drivers), room number and notes. Call the hotel, open it in Maps, or tap any
    field to copy it.
- **Prices**: typical prices with a fair range for drinks, snacks, street
  food, restaurants and transport, shown in EGP and JOD. Add your own items and
  reorder the list.

## Screenshots

### Convert
<p align="center">
  <img src="screenshots/convert.png" alt="Currency converter screen" width="420">
</p>

### Banknotes
![USD, JOD and EGP banknotes](screenshots/banknotes.png)

### SOS
**Emergency numbers**
<p align="center">
  <img src="screenshots/emergency.png" alt="Egypt emergency numbers screen" width="420">
</p>

**My contacts**
![Adding a personal contact](screenshots/my_contacts.png)

**My hotel**
![Saving hotel info](screenshots/my_hotel.png)

### Prices
![Fair prices list and add item](screenshots/prices.png)

## Tech stack

- [Flutter](https://flutter.dev) and [Dart](https://dart.dev)
- [shared_preferences](https://pub.dev/packages/shared_preferences) for saving data on the device
- Feature-based folder structure (one folder per screen), kept simple for a small app
- No backend and no network calls: the app is 100% offline

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

```bash
git clone https://github.com/FatimaAlmahameed23/nile_pocket.git
cd nile_pocket
flutter pub get
flutter run
```

## Notes

- Exchange rates are **not** fetched live. Update them from the tune icon on
  the Convert screen before and during your trip.
- Prices are rough guides and change over time. Use them to spot unfair
  prices, not as exact figures.

## Author

**Fatima Almahameed**, Mobile Developer, Amman, Jordan
GitHub: [@FatimaAlmahameed23](https://github.com/FatimaAlmahameed23)

## 📥 Download

You can download the latest Android APK from the [Releases page](https://github.com/FatimaAlmahameed23/nile_pocket/releases).
