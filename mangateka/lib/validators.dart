
const int minYear = 1814;

int get maxYear => DateTime.now().year + 5;

String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) {
    return 'Unesite naslov';
  }
  if (title.length < 2) {
    return 'Naslov mora imati barem 2 znaka';
  }
  if (title.length > 100) {
    return 'Naslov smije imati najviše 100 znakova';
  }
  return null;
}

String? validateYear(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) {
    return 'Unesite godinu';
  }
  final year = int.tryParse(text);
  if (year == null) {
    return 'Godina mora biti cijeli broj';
  }
  if (year < minYear || year > maxYear) {
    return 'Godina mora biti između $minYear i $maxYear';
  }
  return null;
}
