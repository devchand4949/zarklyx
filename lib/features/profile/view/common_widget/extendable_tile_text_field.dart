import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';
import '../../../../core/common_widgets/my_responsive.dart';

class ExpandableTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;

  const ExpandableTile({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
  });

  @override
  State<ExpandableTile> createState() => _ExpandableTileState();
}

class _ExpandableTileState extends State<ExpandableTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // HEADER
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => setState(() => _open = !_open),
            splashColor: AppColors.myTealCyan.withValues(alpha: 0.12),
            highlightColor: AppColors.myTealCyan.withValues(alpha: 0.06),
            child: SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      child: Icon(
                        widget.icon,
                        size: 18,
                        color: AppColors.myBlack,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ResponsiveText(
                        widget.title,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    AnimatedRotation(
                      turns: _open ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: CircleAvatar(
                        backgroundColor: AppColors.myWhite,
                        radius: 10,
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          size: 20,
                          color: AppColors.myBlack,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // DROPDOWN CONTENT
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: _open
              ? Column(children: widget.children)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
