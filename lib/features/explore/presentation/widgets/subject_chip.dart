import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/subject_entity.dart';

/// Subject filter chip
class SubjectChip extends StatelessWidget {
  final SubjectEntity? subject; // null = "All"
  final bool isSelected;
  final VoidCallback? onTap;

  const SubjectChip({
    super.key,
    this.subject,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAll = subject == null;
    final color = isAll ? AppColors.primary : _parseColor(subject!.color);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? color : color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? color : color.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isAll && subject!.iconName.isNotEmpty) ...[
                Icon(
                  _getIconData(subject!.iconName),
                  size: 16,
                  color: isSelected ? Colors.white : color,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                isAll ? 'All' : subject!.name,
                style: TextStyle(
                  color: isSelected ? Colors.white : color,
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              if (!isAll && subject!.modelCount > 0) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withOpacity(0.2)
                        : color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${subject!.modelCount}',
                    style: TextStyle(
                      color: isSelected ? Colors.white : color,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _parseColor(String hexColor) {
    try {
      final hex = hexColor.replaceFirst('#', '');
      return Color(int.parse('FF$hex', radix: 16));
    } catch (_) {
      return AppColors.primary;
    }
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'lan':
        return Icons.lan;
      case 'memory':
        return Icons.memory;
      case 'computer':
        return Icons.computer;
      case 'developer_board':
        return Icons.developer_board;
      case 'account_tree':
        return Icons.account_tree;
      case 'storage':
        return Icons.storage;
      case 'security':
        return Icons.security;
      case 'code':
        return Icons.code;
      default:
        return Icons.category;
    }
  }
}

/// Subject filter list (horizontal scroll)
class SubjectFilterList extends StatelessWidget {
  final List<SubjectEntity> subjects;
  final String? selectedSubjectId;
  final ValueChanged<String?>? onSubjectSelected;

  const SubjectFilterList({
    super.key,
    required this.subjects,
    this.selectedSubjectId,
    this.onSubjectSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: subjects.length + 1, // +1 for "All" chip
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: SubjectChip(
                subject: null,
                isSelected: selectedSubjectId == null,
                onTap: () => onSubjectSelected?.call(null),
              ),
            );
          }

          final subject = subjects[index - 1];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: SubjectChip(
              subject: subject,
              isSelected: selectedSubjectId == subject.id,
              onTap: () => onSubjectSelected?.call(subject.id),
            ),
          );
        },
      ),
    );
  }
}
