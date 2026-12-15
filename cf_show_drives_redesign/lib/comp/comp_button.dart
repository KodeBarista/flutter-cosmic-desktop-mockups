import 'package:material_ui/material_ui.dart';

class CompButton extends StatelessWidget {
  const CompButton({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Color(0xFF313b3f),
      ),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      child: Text(label, style: TextStyle(color: Colors.white)),
    );
  }
}
