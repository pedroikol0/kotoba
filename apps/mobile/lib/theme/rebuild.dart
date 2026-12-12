import 'package:flutter/widgets.dart';

/// Marks every widget of the running app for rebuild.
///
/// Colours and texts are read from globals when a widget is built, so after
/// changing the theme or the language each widget has to be built again; a
/// plain rebuild from the top would skip `const` widgets.
void rebuildEverything() {
  void visit(Element e) {
    e.markNeedsBuild();
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(visit);
}
