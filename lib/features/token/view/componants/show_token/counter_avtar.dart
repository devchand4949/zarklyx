import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/token/model/token_model.dart';


class CounterAvtar extends StatelessWidget {
  final String text;
  const CounterAvtar({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.myTealCyan,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}


class StackAvatar extends StatelessWidget {
  final List<Assignment> assignments;
  const StackAvatar({super.key, required this.assignments});

  @override
  Widget build(BuildContext context) {
    final total = assignments.length;
    final visibleCount = total <= 3 ? total : 2;
    final remaining = total - visibleCount;

    return SizedBox(
      height: 30, // REQUIRED
      width: (visibleCount + (remaining > 0 ? 1 : 0)) * 22.0 + 30,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (int i = 0; i < visibleCount; i++)
            Positioned(
              left: i * 22.0,
              child: CounterAvtar(
                text: getInitial(assignments[i].employee.user.firstName),
              ),
            ),
          if (remaining > 0)
            Positioned(
              left: visibleCount * 22.0,
              child: CounterAvtar(text: '+$remaining'),
            ),
        ],
      ),
    );
  }
}

String getInitial(String? name) {
  if (name == null || name.isEmpty) return '';
  return name[0].toUpperCase();
}