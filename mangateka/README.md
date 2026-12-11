# Filmoteka

Mobilna aplikacija za vođenje osobnog popisa filmova i serija. Korisnik sam dodaje naslove, označava što je pogledao, bira favorite, uređuje podatke i briše stavke. Na glavnom ekranu prikazuje se broj pogledanih naslova (npr. „Pogledano: 1 / 3”) i polje za pretraživanje po naslovu.

## Mogućnosti

- Dodavanje filma ili serije preko obrasca (gumb **+**)
- Obrazac s naslovom, godinom, vrstom (radio-gumbi), žanrom (`DropdownButton`), ocjenom (`Slider`), oznakom „Pogledano” (`Checkbox`) i „Favorit” (`Switch`)
- Provjera unosa: naslov je obavezan (2–100 znakova), godina mora biti cijeli broj između 1888 i tekuće godine + 5
- Označavanje pogledanih naslova kvačicom u popisu
- Pretraživanje popisa po naslovu
- Brisanje povlačenjem uz mogućnost poništavanja (**Poništi** u SnackBaru)

## Geste

| Gesta | Radnja |
| --- | --- |
| Dodir kvačice | Označava naslov kao pogledan / nepogledan |
| Dugi dodir na stavci | Otvara obrazac za uređivanje stavke |
| Dvostruki dodir na stavci | Dodaje ili uklanja naslov iz favorita |
| Povlačenje stavke ulijevo | Briše stavku (moguće poništiti) |

## Struktura projekta

```
lib/
├── main.dart                  Ulazna točka i MaterialApp
├── models/
│   └── movie.dart             Klasa Movie i enum MovieType
├── screens/
│   ├── screen_list.dart       Glavni ekran s popisom i stanjem (ListScreen)
│   └── screen_form.dart       Obrazac za novu stavku i uređivanje (FormScreen)
├── widgets/
│   └── movie_tile.dart        Prikaz jedne stavke (MovieTile)
└── validators.dart            Funkcije za provjeru unosa
```

## Pokretanje

```
flutter pub get
flutter run
```

Provjera koda i testovi:

```
flutter analyze
flutter test
```
