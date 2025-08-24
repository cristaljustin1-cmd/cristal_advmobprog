import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/article_service.dart';

Future<void> showAddArticleDialog(BuildContext context, Function(Article) onArticleAdded) async {
  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final contentController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isSaving = false;
  bool isActive = true;

  await showDialog<void>(
    context: context,
    barrierDismissible: !isSaving,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setLocalState) {
          List<String> _toList(String raw) {
            return raw
                .split(RegExp(r'[\n,]'))
                .map((s) => s.trim())
                .where((s) => s.isNotEmpty)
                .toList();
          }

          Future<void> save() async {
            if (isSaving) return;
            if (!formKey.currentState!.validate()) return;

            setLocalState(() => isSaving = true);
            try {
              final payload = {
                'title': titleController.text.trim(),
                'name': authorController.text.trim(),
                'content': _toList(contentController.text),
                'isActive': isActive,
              };

              final Map res = await ArticleService().createArticle(payload);
              final created = (res['article'] ?? res);
              final newArticle = Article.fromJson(created);

              onArticleAdded(newArticle);

              if (ctx.mounted) Navigator.of(ctx).pop();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Article added ✅')),
                );
              }
            } catch (e) {
              setLocalState(() => isSaving = false);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Failed to add ❌')),
                );
              }
            }
          }

          return AlertDialog(
            title: const Text('Add Article'),
            content: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: titleController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: authorController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Author / Name',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: contentController,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: 'Content',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                      validator: (v) {
                        if (v == null) return 'At least one content item';
                        final items = v
                            .trim()
                            .split(RegExp(r'[\n,]'))
                            .where((s) => s.trim().isNotEmpty)
                            .toList();
                        return items.isEmpty
                            ? 'At least one content item'
                            : null;
                      },
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Active'),
                      value: isActive,
                      onChanged: (val) => setLocalState(() => isActive = val),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.of(ctx).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton.icon(
                onPressed: isSaving ? null : save,
                icon: isSaving
                    ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: Text(isSaving ? 'Saving...' : 'Save'),
              ),
            ],
          );
        },
      );
    },
  );
}
