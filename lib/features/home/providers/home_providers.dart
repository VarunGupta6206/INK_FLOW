import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../data/home_repositories.dart';
import '../domain/note_template.dart';
import '../domain/pdf_document.dart';
import '../domain/tag.dart';

final templateRepositoryProvider = Provider<TemplateRepository>(
  (_) => getIt<TemplateRepository>(),
);

final pdfRepositoryProvider = Provider<PdfRepository>(
  (_) => getIt<PdfRepository>(),
);

final tagRepositoryProvider = Provider<TagRepository>(
  (_) => getIt<TagRepository>(),
);

final templatesProvider = Provider<List<NoteTemplate>>(
  (ref) => ref.watch(templateRepositoryProvider).getAll(),
);

final recentPdfsProvider = Provider<List<PdfDocument>>(
  (ref) => ref.watch(pdfRepositoryProvider).getRecentlyOpened(limit: 3),
);

final tagsProvider = Provider<List<Tag>>(
  (ref) => ref.watch(tagRepositoryProvider).getAll(),
);
