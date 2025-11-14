enum SortOption {
  none,
  priceAsc,
  priceDesc,
}

extension SortOptionX on SortOption {
  String get label {
    switch (this) {
      case SortOption.none:
        return 'Без сортировки';
      case SortOption.priceAsc:
        return 'Цена ↑';
      case SortOption.priceDesc:
        return 'Цена ↓';
    }
  }
}
