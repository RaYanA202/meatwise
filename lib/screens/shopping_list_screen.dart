import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/shopping_item.dart';
import '../providers/shell_provider.dart';
import '../providers/shopping_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_navigator.dart';
import '../utils/app_snackbar.dart';
import '../widgets/common.dart';
import '../widgets/empty_state.dart';

/// 06 · Daftar Belanja (kosong saat aplikasi pertama kali dibuka).
class ShoppingListScreen extends StatelessWidget {
  const ShoppingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shopping = context.watch<ShoppingProvider>();

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: shopping.isEmpty
                ? const ScreenHeader(
                    title: 'Daftar Belanja',
                    pill: CountPill('0 Item'),
                  )
                : _FilledHeader(shopping: shopping),
          ),
          Expanded(
            child: shopping.isLoading
                ? const Center(child: CircularProgressIndicator())
                : shopping.isEmpty
                ? EmptyState(
                    icon: LucideIcons.shoppingBag,
                    title: 'Daftar Belanja Masih Kosong',
                    message:
                        'Pilih menu resep terlebih dahulu, lalu tekan '
                        '+ Masukkan ke Daftar Belanja untuk menyimpan bahan.',
                    actionLabel: 'Jelajahi Resep',
                    onAction: () =>
                        context.read<ShellProvider>().goTo(ShellTab.home),
                    secondaryLabel: '+ Tambah Item Manual',
                    onSecondary: () => _addManual(context),
                  )
                : _ShoppingGroups(shopping: shopping),
          ),
        ],
      ),
    );
  }
}

class _FilledHeader extends StatelessWidget {
  const _FilledHeader({required this.shopping});

  final ShoppingProvider shopping;

  Future<void> _confirmClear(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bersihkan Daftar Belanja?'),
        content: Text(
          'Semua ${shopping.totalCount} item akan dihapus permanen dari '
          'perangkat ini.',
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
            ),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accentCrimson,
              foregroundColor: AppColors.textPrimary,
              textStyle: AppTextStyles.label,
            ),
            child: const Text('Hapus Semua'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<ShoppingProvider>().clearAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = shopping.totalCount;
    final checked = shopping.checkedCount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScreenHeader(
          title: 'Daftar Belanja',
          trailing: TextButton(
            onPressed: () => _confirmClear(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.accentCrimson,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Text('Bersihkan'),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            CountPill('$checked/$total Dibeli', tone: PillTone.cream),
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: total == 0 ? 0 : checked / total),
                  duration: const Duration(milliseconds: 250),
                  builder: (context, value, _) =>
                      LinearProgressIndicator(value: value, minHeight: 4),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ShoppingGroups extends StatelessWidget {
  const _ShoppingGroups({required this.shopping});

  final ShoppingProvider shopping;

  @override
  Widget build(BuildContext context) {
    final groups = shopping.groups;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      children: [
        for (final group in groups) ...[
          _GroupCard(group: group),
          const SizedBox(height: 14),
        ],
        _AddManualButton(onPressed: () => _addManual(context)),
      ],
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({required this.group});

  final ShoppingGroup group;

  Future<void> _delete(BuildContext context, ShoppingItem item) async {
    final shopping = context.read<ShoppingProvider>();
    final messenger = ScaffoldMessenger.of(context);
    await shopping.delete(item);
    AppSnackBar.show(
      messenger,
      message: '"${item.itemText}" dihapus.',
      actionLabel: 'Urungkan',
      onAction: () => shopping.restore(item),
    );
  }

  Future<void> _edit(BuildContext context, ShoppingItem item) async {
    final shopping = context.read<ShoppingProvider>();
    final text = await showItemTextDialog(
      context,
      title: 'Edit Item Belanja',
      confirmLabel: 'Simpan',
      initialText: item.itemText,
    );
    if (text != null && text != item.itemText) {
      await shopping.updateText(item, text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8, bottom: 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    group.headerLabel,
                    style: AppTextStyles.caption.copyWith(letterSpacing: 0.8),
                  ),
                ),
                Text(
                  '${group.checkedCount}/${group.items.length}',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          for (var i = 0; i < group.items.length; i++) ...[
            _ItemRow(
              key: ValueKey(group.items[i].id),
              item: group.items[i],
              onToggle: () =>
                  context.read<ShoppingProvider>().toggle(group.items[i]),
              onEdit: () => _edit(context, group.items[i]),
              onDelete: () => _delete(context, group.items[i]),
            ),
            if (i < group.items.length - 1)
              const Padding(
                padding: EdgeInsets.only(left: 36, right: 8),
                child: Divider(),
              ),
          ],
          if (!group.isManual) ...[
            const SizedBox(height: 12),
            _BackToRecipePill(
              title: group.recipeTitle ?? 'Resep',
              onTap: () => AppNavigator.openRecipe(context, group.recipeId!),
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final ShoppingItem item;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final checked = item.isChecked;
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  _RoundCheckbox(checked: checked),
                  const SizedBox(width: 14),
                  Expanded(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: AppTextStyles.body.copyWith(
                        color: checked
                            ? AppColors.textSecondary
                            : AppColors.textPrimary,
                        decoration: checked
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationColor: AppColors.textSecondary,
                      ),
                      child: Text(item.itemText),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Edit item',
          visualDensity: VisualDensity.compact,
          onPressed: onEdit,
          icon: const Icon(
            LucideIcons.pencil,
            size: 17,
            color: AppColors.textSecondary,
          ),
        ),
        IconButton(
          tooltip: 'Hapus item',
          visualDensity: VisualDensity.compact,
          onPressed: onDelete,
          icon: const Icon(
            LucideIcons.trash2,
            size: 17,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _RoundCheckbox extends StatelessWidget {
  const _RoundCheckbox({required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: checked,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: checked ? AppColors.accentCrimson : Colors.transparent,
          border: Border.all(
            color: checked ? AppColors.accentCrimson : AppColors.textSecondary,
            width: 1.5,
          ),
        ),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 160),
          opacity: checked ? 1 : 0,
          child: const Icon(
            LucideIcons.check,
            size: 14,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _BackToRecipePill extends StatelessWidget {
  const _BackToRecipePill({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceElevated,
      shape: const StadiumBorder(
        side: BorderSide(color: AppColors.borderSubtle),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 14, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                LucideIcons.chevronLeft,
                size: 16,
                color: AppColors.accentCream,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Kembali ke resep $title',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.accentCream,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddManualButton extends StatelessWidget {
  const _AddManualButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(LucideIcons.plus, size: 18),
      label: const Text('Tambah Item Manual'),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textSecondary,
        minimumSize: const Size.fromHeight(50),
        side: const BorderSide(color: AppColors.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: AppTextStyles.label,
      ),
    );
  }
}

Future<void> _addManual(BuildContext context) async {
  final shopping = context.read<ShoppingProvider>();
  final text = await showItemTextDialog(
    context,
    title: 'Tambah Item Manual',
    confirmLabel: 'Tambah',
  );
  if (text != null) await shopping.addManual(text);
}

/// Dialog input teks item belanja (dipakai untuk Tambah & Edit).
Future<String?> showItemTextDialog(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  String initialText = '',
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _ItemTextDialog(
      title: title,
      confirmLabel: confirmLabel,
      initialText: initialText,
    ),
  );
}

class _ItemTextDialog extends StatefulWidget {
  const _ItemTextDialog({
    required this.title,
    required this.confirmLabel,
    required this.initialText,
  });

  final String title;
  final String confirmLabel;
  final String initialText;

  @override
  State<_ItemTextDialog> createState() => _ItemTextDialogState();
}

class _ItemTextDialogState extends State<_ItemTextDialog> {
  late final _controller = TextEditingController(text: widget.initialText);
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(_controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          maxLength: 120,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submit(),
          style: AppTextStyles.body,
          decoration: const InputDecoration(
            hintText: 'Contoh: 500 g bawang merah',
            counterText: '',
          ),
          validator: (value) => (value == null || value.trim().isEmpty)
              ? 'Teks item tidak boleh kosong.'
              : null,
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _submit,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accentCream,
            foregroundColor: AppColors.textOnCream,
            textStyle: AppTextStyles.label,
          ),
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
