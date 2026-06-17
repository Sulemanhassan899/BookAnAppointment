import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class StatusGrid extends StatelessWidget {
  final List<StatusCardModel> items;

  const StatusGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 👈 2 per row
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.6,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return _card(item);
      },
    );
  }

  Widget _card(StatusCardModel item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: item.color.withOpacity(0.3)),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // ICON ROW
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: item.color.withOpacity(
                    0.15,
                  ), // 👈 same color + opacity
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, color: item.color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),

          // VALUE
          TextWidget(text: item.value, size: 14, weight: FontWeight.bold),
        ],
      ),
    );
  }
}

class StatusCardModel {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  StatusCardModel({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}
