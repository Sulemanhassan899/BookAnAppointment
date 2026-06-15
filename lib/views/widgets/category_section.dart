import 'package:flutter/material.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class CategoriesSection extends StatefulWidget {
  final Function(int index) onCategoryChanged;

  const CategoriesSection({
    super.key,
    required this.onCategoryChanged,
  });

  @override
  State<CategoriesSection> createState() => _CategoriesSectionState();
}

class _CategoriesSectionState extends State<CategoriesSection> {
  int selectedIndex = 1;

  final List<Map<String, dynamic>> categories = [
    {"title": "Clinics", "icon": Icons.add_box},
    {"title": "Salons", "icon": Icons.cut},
    {"title": "Therapy", "icon": Icons.psychology},
    {"title": "Dental", "icon": Icons.medical_services},
    {"title": "Veterinary", "icon": Icons.pets},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          text: "Categories",
          size: 18,
          weight: FontWeight.w700,
        ),
        const SizedBox(height: 12),

        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final item = categories[index];
              final isSelected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });

                  widget.onCategoryChanged(index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(right: 12),
                  width: 80,
                  decoration: BoxDecoration(
                    color: isSelected ? kPrimaryColor : kWhite,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? kPrimaryColor : kBorderColor,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: kPrimaryColor.withOpacity(0.15),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ]
                        : [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item["icon"],
                        color: isSelected ? kWhite : kPrimaryColor,
                        size: 26,
                      ),
                      const SizedBox(height: 6),
                      TextWidget(
                        text: item["title"],
                        size: 12,
                        color: isSelected ? kWhite : kBlack,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}