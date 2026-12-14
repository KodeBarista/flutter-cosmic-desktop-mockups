import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class CompSwitch extends StatelessWidget {
  const CompSwitch({super.key, this.value = false});

  final bool value;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        color: value ? kAccent : Color(0xFF919191),
      ),
      height: 24,
      width: 48,
      child: Row(
        mainAxisAlignment: value
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          Container(
            height: 19,
            width: 19,
            margin: EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: kBgColor,
              borderRadius: BorderRadius.circular(4.0),
            ),
          ),
        ],
      ),
    );
  }
}
