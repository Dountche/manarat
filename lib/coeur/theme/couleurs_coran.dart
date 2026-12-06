import 'package:material_ui/material_ui.dart';

class CouleursCoran extends ThemeExtension<CouleursCoran> {
  const CouleursCoran({
    required this.fondPageMushaf,
    required this.encrePageMushaf,
  });

  final Color fondPageMushaf;
  final Color encrePageMushaf;

  static const clair = CouleursCoran(
    fondPageMushaf: Color(0xFFFAF2DF),
    encrePageMushaf: Color(0xFF2E241A),
  );

  static const sombre = CouleursCoran(
    fondPageMushaf: Color(0xFF12302F),
    encrePageMushaf: Color(0xFFF4EBDD),
  );

  static const lecture = CouleursCoran(
    fondPageMushaf: Color(0xFFFAF2DF),
    encrePageMushaf: Color(0xFF2E241A),
  );

  @override
  CouleursCoran copyWith({Color? fondPageMushaf, Color? encrePageMushaf}) =>
      CouleursCoran(
        fondPageMushaf: fondPageMushaf ?? this.fondPageMushaf,
        encrePageMushaf: encrePageMushaf ?? this.encrePageMushaf,
      );

  @override
  CouleursCoran lerp(CouleursCoran? other, double t) {
    if (other is! CouleursCoran) return this;
    return CouleursCoran(
      fondPageMushaf: Color.lerp(fondPageMushaf, other.fondPageMushaf, t)!,
      encrePageMushaf: Color.lerp(encrePageMushaf, other.encrePageMushaf, t)!,
    );
  }
}
