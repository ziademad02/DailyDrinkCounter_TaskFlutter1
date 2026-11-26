
import 'package:material_ui/material_ui.dart';

class Containercoffee extends StatelessWidget {
  const Containercoffee({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFC8E6C9),
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Daily Hydration Goal",
                  style: TextStyle(
                    color: Color(0xFF2E7D32),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "Target 5 Cups per day",
                  style: TextStyle(
                    color: Color(0xFF607D63),
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            Icon(
              Icons.local_cafe,
              color: Color(0xFF2E7D32),
              size: 40,
            ),
          ],
        ),
      ),
    );
  }
}
