import 'package:flutter/material.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';
import 'package:nga/core/theme/app_text_styles.dart';

/// Reusable controlled `- quantity +` stepper.
/// State is owned by the parent/ViewModel and updated via [onChanged].
class QuantityStepper extends StatelessWidget {
  final int quantity;
  final int minQuantity;
  final int? maxQuantity;
  final ValueChanged<int>? onChanged;
  final Key? decreaseKey;
  final Key? increaseKey;

  const QuantityStepper({
    super.key,
    required this.quantity,
    this.minQuantity = 0,
    this.maxQuantity,
    this.onChanged,
    this.decreaseKey,
    this.increaseKey,
  });

  @override
  Widget build(BuildContext context) {
    final canDecrease = onChanged != null && quantity > minQuantity;
    final canIncrease =
        onChanged != null && (maxQuantity == null || quantity < maxQuantity!);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StepperButton(
          key: decreaseKey,
          icon: Icons.remove,
          semanticLabel: AppStrings.decreaseQuantity,
          onPressed: canDecrease ? () => onChanged!(quantity - 1) : null,
        ),
        Text('$quantity', style: AppTextStyles.quantity),
        _StepperButton(
          key: increaseKey,
          icon: Icons.add,
          semanticLabel: AppStrings.increaseQuantity,
          onPressed: canIncrease ? () => onChanged!(quantity + 1) : null,
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  const _StepperButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null;
    return Semantics(
      button: true,
      enabled: !isDisabled,
      label: semanticLabel,
      child: Material(
        color: AppColors.background,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            height: AppSizes.stepperButtonSize,
            width: AppSizes.stepperButtonSize,
            child: Icon(
              icon,
              size: AppSizes.stepperIconSize,
              color:
                  isDisabled ? AppColors.disabledIcon : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
