import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction.dart';
import '../models/transaction_type.dart';
import '../theme/app_theme.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction, this.onTap, this.showDate = true});

  final Transaction transaction;
  final VoidCallback? onTap;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isExpense = transaction.transactionType == TransactionType.expense;
    final isSaving = transaction.transactionType == TransactionType.saving;
    final amountColor = isSaving ? colorScheme.primary : (isExpense ? colorScheme.expense : colorScheme.income);
    final sign = isExpense ? '-' : '+';

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: amountColor.withValues(alpha: 0.12),
        child: Icon(
          isSaving ? Icons.savings_outlined : (isExpense ? Icons.arrow_downward : Icons.arrow_upward),
          color: amountColor,
          size: 20,
        ),
      ),
      title: Text(transaction.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Row(
        children: [
          if (showDate)
            Text(DateFormat('d MMM yyyy', Localizations.localeOf(context).toString()).format(transaction.transactionDate)),
          if (transaction.labels.isNotEmpty) ...[
            if (showDate) const SizedBox(width: 8),
            Expanded(
              child: Wrap(
                spacing: 4,
                children: transaction.labels.take(2).map((label) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(
                      color: label.color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(label.name, style: TextStyle(fontSize: 11, color: label.color)),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
      trailing: Text(
        '$sign${transaction.currency?.format(transaction.amount) ?? transaction.amount.toStringAsFixed(2)}',
        style: TextStyle(color: amountColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}
