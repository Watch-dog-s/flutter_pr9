import '../models/allergen.dart';
import '../models/sort_option.dart';

class FilterState {
  final Set<Allergen> excludedAllergens;
  final SortOption sortOption;

  const FilterState({
    this.excludedAllergens = const {},
    this.sortOption = SortOption.none,
  });

  FilterState copyWith({
    Set<Allergen>? excludedAllergens,
    SortOption? sortOption,
  }) {
    return FilterState(
      excludedAllergens: excludedAllergens ?? this.excludedAllergens,
      sortOption: sortOption ?? this.sortOption,
    );
  }
}
