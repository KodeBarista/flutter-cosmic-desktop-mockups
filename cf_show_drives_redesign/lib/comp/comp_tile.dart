import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class CompTile extends StatelessWidget {
  const CompTile({
    super.key,
    this.leading,
    this.trailing,
    this.onTap,
    this.dynamicSize = false,
    this.padding,
  });

  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool dynamicSize;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(borderRadius: kBorderRadius),
          height: dynamicSize ? null : 50,
          padding:
              padding ?? EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (leading != null) Expanded(child: leading!),
              SizedBox(width: 4),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
