import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class CompRadio extends StatelessWidget {
  const CompRadio({super.key, this.isActive = false});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: isActive
          ? BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
              border: Border.all(width: 5, color: kAccent),
            )
          : BoxDecoration(
              border: Border.all(color: Color(0xFFBBBCBC)),
              shape: BoxShape.circle,
            ),
      padding: EdgeInsets.all(isActive? 2.8: 6.5),
    );
  }
}
