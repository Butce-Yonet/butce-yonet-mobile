import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/user_label.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/app_localizations.dart';
import '../../labels/application/labels_providers.dart';

const _labelColorPalette = [
  '#7366FF', '#EF4444', '#F97316', '#F59E0B', '#EAB308',
  '#84CC16', '#22C55E', '#10B981', '#14B8A6', '#06B6D4',
  '#0EA5E9', '#3B82F6', '#6366F1', '#8B5CF6', '#A855F7',
  '#EC4899',
];

class LabelsScreen extends ConsumerWidget {
  const LabelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labelsState = ref.watch(labelsControllerProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.labelsTitle)),
      body: AsyncValueView(
        value: labelsState,
        onRetry: () => ref.read(labelsControllerProvider.notifier).refresh(),
        data: (labels) {
          if (labels.isEmpty) {
            return EmptyView(message: l10n.labelsEmpty, icon: Icons.label_outline);
          }
          return RefreshIndicator(
            onRefresh: () => ref.read(labelsControllerProvider.notifier).refresh(),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: labels.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final label = labels[index];
                return ListTile(
                  leading: CircleAvatar(backgroundColor: label.color, radius: 12),
                  title: Text(label.name),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) {
                      if (action == 'edit') _openForm(context, ref, label: label);
                      if (action == 'delete') _confirmDelete(context, ref, label);
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(value: 'edit', child: Text(l10n.commonEdit)),
                      PopupMenuItem(value: 'delete', child: Text(l10n.commonDelete)),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, UserLabel label) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.labelsDeleteTitle),
        content: Text(l10n.labelsDeleteConfirm(label.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(labelsControllerProvider.notifier).delete(label.id);
            },
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
  }

  void _openForm(BuildContext context, WidgetRef ref, {UserLabel? label}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _LabelFormSheet(label: label),
    );
  }
}

class _LabelFormSheet extends ConsumerStatefulWidget {
  const _LabelFormSheet({this.label});

  final UserLabel? label;

  @override
  ConsumerState<_LabelFormSheet> createState() => _LabelFormSheetState();
}

class _LabelFormSheetState extends ConsumerState<_LabelFormSheet> {
  late final _nameController = TextEditingController(text: widget.label?.name ?? '');
  late String _selectedColor = widget.label?.colorCode ?? _labelColorPalette.first;
  bool _saving = false;

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    setState(() => _saving = true);
    try {
      final controller = ref.read(labelsControllerProvider.notifier);
      if (widget.label == null) {
        await controller.create(name: name, colorCode: _selectedColor);
      } else {
        await controller.updateLabel(id: widget.label!.id, name: name, colorCode: _selectedColor);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.label == null ? l10n.labelsFormNewTitle : l10n.labelsFormEditTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(labelText: l10n.labelsFormNameLabel),
            autofocus: true,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _labelColorPalette.map((hex) {
              final color = Color(int.parse('FF${hex.substring(1)}', radix: 16));
              final selected = hex == _selectedColor;
              return GestureDetector(
                onTap: () => setState(() => _selectedColor = hex),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: selected ? Border.all(color: Theme.of(context).colorScheme.onSurface, width: 2) : null,
                  ),
                  child: selected ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : Text(l10n.commonSave),
          ),
        ],
      ),
    );
  }
}
