class TextPreviewFormatter {
  static String normalize(String text) {
    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }
} 