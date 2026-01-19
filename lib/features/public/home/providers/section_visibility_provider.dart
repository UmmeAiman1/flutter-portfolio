
import 'package:flutter_riverpod/legacy.dart';

// Track visibility of each section (home, about, services, work, contact)
final sectionVisibleProvider =
    StateProvider.family<bool, String>((ref, sectionId) => false);
