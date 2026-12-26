# Wilkołaki – mistrz gry po polsku

Prowadzi noc na głos w grze karcianej „Wilkołaki. Pełnia księżyca”: polski lektor,
odgłosy lasu i wilków, odliczanie dyskusji, pytania dla graczy i test „kto wygrał”.
Zawiera wszystkie scenariusze z instrukcji, cztery autorskie i własny zestaw kart.

Do gry potrzebne są karty z pudełka. Projekt jest nieoficjalny i nie jest związany z wydawcą gry.

## Na ekran początkowy iPhone'a (najprościej)

Folder `docs` to aplikacja jako strona działająca bez internetu.

1. Settings → Pages → gałąź `main`, folder `/docs`.
2. Otwórz adres strony w Safari na iPhonie.
3. Udostępnij → Do ekranu początkowego.

Wyłącz tryb cichy, żeby słyszeć lektora.

## Aplikacja iOS

Wymaga iOS 17.5 lub nowszego. Lektora słychać także w trybie cichym.

- **Z Makiem:** otwórz `Wilkolaki.xcodeproj` w Xcode, wybierz swój Team w Signing & Capabilities
  i uruchom na iPhonie.
- **Bez Maca:** w zakładce Actions otwórz „Aplikacja iOS”, pobierz `Wilkolaki-ipa`
  i zainstaluj plik `.ipa` z komputera, np. programem Sideloadly.
  Z bezpłatnym kontem Apple instalacja działa 7 dni.

## Zmiany

Zmieniaj pliki w `docs`, a potem uruchom `python3 narzedzia/zbuduj.py`.
Skrypt odświeży `Wilkolaki/index.html` dla iOS i wersję offline.

## Źródła

- Głos lektora wygenerował komputer (model Supertonic 3).
- Odgłosy lasu, wiatru, wilków i sowy: [Moodist](https://github.com/remvze/moodist), nagrania na licencjach CC0 i Pixabay.
- Czcionki Grenze i Alegreya Sans: SIL Open Font License 1.1.
