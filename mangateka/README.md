# Mangateka

Mobilna aplikacija za vođenje osobnog popisa popularnih mangi. Korisnik sam dodaje naslove, označava što je pročitao, bira favorite, uređuje podatke i briše stavke. Na glavnom ekranu prikazuje se broj pročitanih naslova (npr. „Pročitano: 1 / 3”) i polje za pretraživanje po naslovu.

## Mogućnosti

- Dodavanje mange preko obrasca (gumb **+**)
- Obrazac s naslovom, godinom izlaska, statusom „U tijeku” / „Završena” (radio-gumbi), žanrom (`DropdownButton`), ocjenom (`Slider`), oznakom „Pročitano” (`Checkbox`) i „Favorit” (`Switch`)
- Provjera unosa: naslov je obavezan (2–100 znakova), godina mora biti cijeli broj između 1814 (Hokusai Manga) i tekuće godine + 5
- Označavanje pročitanih naslova kvačicom u popisu
- Pretraživanje popisa po naslovu
- Brisanje povlačenjem uz mogućnost poništavanja (**Poništi** u SnackBaru)

## Geste

| Gesta | Radnja |
| --- | --- |
| Dodir kvačice | Označava naslov kao pročitan / nepročitan |
| Dugi dodir na stavci | Otvara obrazac za uređivanje stavke |
| Dvostruki dodir na stavci | Dodaje ili uklanja naslov iz favorita |
| Povlačenje stavke ulijevo | Briše stavku (moguće poništiti) |

## Struktura projekta

```
lib/
├── main.dart                  Ulazna točka i MaterialApp
├── models/
│   └── manga.dart             Klasa Manga i enum MangaStatus
├── screens/
│   ├── screen_list.dart       Glavni ekran s popisom i stanjem (ListScreen)
│   └── screen_form.dart       Obrazac za novu stavku i uređivanje (FormScreen)
├── widgets/
│   └── manga_tile.dart        Prikaz jedne stavke (MangaTile)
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
