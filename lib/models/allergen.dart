enum Allergen {
  gluten,
  lactose,
  nuts,
  soy,
  seafood,
}

extension AllergenX on Allergen {
  String get label {
    switch (this) {
      case Allergen.gluten:
        return 'Глютен';
      case Allergen.lactose:
        return 'Лактоза';
      case Allergen.nuts:
        return 'Орехи';
      case Allergen.soy:
        return 'Соя';
      case Allergen.seafood:
        return 'Морепродукты';
    }
  }
}
