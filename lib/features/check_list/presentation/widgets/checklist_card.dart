import 'package:flutter/material.dart';
import 'package:segadi/core/theme/app_colors.dart';
import '../../domain/entities/checklist_checkpoint_entity.dart';
import 'checklist_option.dart';

class ChecklistCard extends StatelessWidget {
  final List<ChecklistCheckpointEntity> checkpoints;

  final Function(
    String checkpointId,
    bool value,
  ) onChanged;

  const ChecklistCard({
    super.key,
    required this.checkpoints,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (checkpoints.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: const Color(0xFFE1F0E3),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.fact_check_outlined,
                size: 32,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Sin puntos de revisión',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'No existen checkpoints disponibles.',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 2,
      ),
      itemCount: checkpoints.length,
      separatorBuilder: (_, __) => const SizedBox(
        height: 11,
      ),
      itemBuilder: (_, index) {
        final checkpoint = checkpoints[index];

        return ChecklistOption(
          checkpoint: checkpoint,
          onChanged: (value) {
            onChanged(
              checkpoint.id,
              value,
            );
          },
        );
      },
    );
  }
}
