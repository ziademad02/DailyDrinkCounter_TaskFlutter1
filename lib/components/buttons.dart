import 'package:material_ui/material_ui.dart';

class Buttons extends StatefulWidget {
  final String textIcon;
  final Color backgroundIcon;
  final Color foreground;
  final VoidCallback onPressed;
  final  double  paddingButtonHorizental;
  final double paddingButtonVertical;
  const Buttons({
    super.key,
    required this.textIcon,
    required this.backgroundIcon,
    required this.foreground,
    required this.onPressed, required this.paddingButtonHorizental, required this.paddingButtonVertical,
  });

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.backgroundIcon,
        foregroundColor: widget.foreground,
        padding: EdgeInsets.symmetric(horizontal: widget.paddingButtonHorizental, vertical:widget.paddingButtonVertical),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: Text(
        widget.textIcon,
        style: TextStyle(fontSize: 17, fontWeight: .bold),
      ),
    );
  }
}
