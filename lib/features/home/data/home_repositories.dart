import '../../notebooks/data/mock_data_source.dart';
import '../domain/note_template.dart';
import '../domain/pdf_document.dart';
import '../domain/tag.dart';

abstract class TemplateRepository {
  List<NoteTemplate> getAll();
}

class MockTemplateRepository implements TemplateRepository {
  const MockTemplateRepository();

  @override
  List<NoteTemplate> getAll() => List.unmodifiable(MockDataSource.templates);
}

abstract class PdfRepository {
  List<PdfDocument> getRecentlyOpened({int limit = 3});
}

class MockPdfRepository implements PdfRepository {
  const MockPdfRepository();

  @override
  List<PdfDocument> getRecentlyOpened({int limit = 3}) {
    final sorted = [...MockDataSource.pdfs]
      ..sort((a, b) => b.lastOpened.compareTo(a.lastOpened));
    return sorted.take(limit).toList(growable: false);
  }
}

abstract class TagRepository {
  List<Tag> getAll();
}

class MockTagRepository implements TagRepository {
  const MockTagRepository();

  @override
  List<Tag> getAll() => List.unmodifiable(MockDataSource.tags);
}
