import 'package:flutter/material.dart';
import '../../domain/entities/expense_receipt.dart';

class ExpenseReceiptCard extends StatelessWidget {
  final ExpenseReceipt receipt;
  final VoidCallback onTap;

  const ExpenseReceiptCard({
    super.key,
    required this.receipt,
    required this.onTap,
  });

  static const _surfaceDark = Color(0xFF101812);
  static const _green = Color(0xFF1E7A3C);
  static const _softGreen = Color(0xFFE1F0E3);
  static const _textPrimary = Color(0xFF101812);
  static const _textSecondary = Color(0xFF6B6B66);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _surfaceDark.withOpacity(.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 54,
                  height: 54,
                  child: receipt.imageBytes == null
                      ? const ColoredBox(
                          color: _softGreen,
                          child: Icon(
                            Icons.receipt_long_outlined,
                            color: _green,
                            size: 24,
                          ),
                        )
                      : Image.memory(
                          receipt.imageBytes!,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receipt.concept,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _textPrimary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '\$${receipt.amount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _green,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          receipt.imageBytes == null
                              ? Icons.image_not_supported_outlined
                              : Icons.check_circle_outline,
                          size: 13,
                          color: _textSecondary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          receipt.imageBytes == null
                              ? 'Sin imagen disponible'
                              : 'Comprobante adjunto',
                          style: const TextStyle(
                            fontSize: 11,
                            color: _textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _softGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.chevron_right_rounded,
                  color: _green,
                  size: 21,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
