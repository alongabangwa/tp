String arabeRomain(int n) {
  if (n <= 0) return "Invalide";
  const arabes = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
  const romains = [
    "M",
    "CM",
    "D",
    "CD",
    "C",
    "XC",
    "L",
    "XL",
    "X",
    "IX",
    "V",
    "IV",
    "I",
  ];

  String res = "";
  for (int i = 0; i < arabes.length; i++) {
    while (n >= arabes[i]) {
      res += romains[i];
      n -= arabes[i];
    }
  }
  return res;
}

int romainArabe(String s) {
  const table = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };
  int total = 0;
  String input = s.toUpperCase();
  for (int i = 0; i < input.length; i++) {
    int v1 = table[input[i]] ?? 0;
    if (i + 1 < input.length) {
      int v2 = table[input[i + 1]] ?? 0;
      if (v1 >= v2)
        total += v1;
      else {
        total += (v2 - v1);
        i++;
      }
    } else {
      total += v1;
    }
  }
  return total;
}
