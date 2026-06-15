import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/dot_indicator.dart';
import 'package:swipe_cards/swipe_cards.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';

class SwipeCardsWidget extends StatefulWidget {
  final List<String> images;
  final List<String> names;
  final List<String> jobs;
  final List<String> locations;
  final void Function(String name)? onLike;
  final void Function(String name)? onNope;
  final VoidCallback? onStackFinished;

  const SwipeCardsWidget({
    super.key,
    required this.images,
    required this.names,
    required this.jobs,
    required this.locations,
    this.onLike,
    this.onNope,
    this.onStackFinished,
  });

  @override
  State<SwipeCardsWidget> createState() => _SwipeCardsWidgetState();
}

class _SwipeCardsWidgetState extends State<SwipeCardsWidget> {
  MatchEngine? _matchEngine;
  final List<SwipeItem> _swipeItems = [];

  @override
  void initState() {
    super.initState();
    assert(
      widget.images.length == widget.names.length &&
          widget.names.length == widget.jobs.length &&
          widget.jobs.length == widget.locations.length,
      'All lists must have the same length',
    );
    _initializeSwipeItems();
  }

  void _initializeSwipeItems() {
    for (int i = 0; i < widget.names.length; i++) {
      _swipeItems.add(
        SwipeItem(
          content: ContentCard(
            name: widget.names[i],
            images: widget.images[i],
            job: widget.jobs[i],
            location: widget.locations[i],
          ),
          likeAction: () {
            if (widget.onLike != null) widget.onLike!(widget.names[i]);
          },
          nopeAction: () {
            if (widget.onNope != null) widget.onNope!(widget.names[i]);
          },
          superlikeAction: () {},
        ),
      );
    }
    _matchEngine = MatchEngine(swipeItems: _swipeItems);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SwipeCards(
        matchEngine: _matchEngine!,
        itemBuilder: (BuildContext context, int index) {
          return _swipeItems[index].content;
        },
        onStackFinished: () {
          if (widget.onStackFinished != null) {
            widget.onStackFinished!();
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("No more cards")));
          }
        },
        itemChanged: (SwipeItem item, int index) {},
        upSwipeAllowed: false,
        fillSpace: true,
      ),
    );
  }
}

class ContentCard extends StatelessWidget {
  final String name;
  final String images;
  final String job;
  final String location;

  const ContentCard({
    super.key,
    required this.name,
    required this.job,
    required this.location,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [FadeEffect(duration: Duration(milliseconds: 500))],
      child: Container(
        height: 500,
        margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: GestureDetector(
            onTap: () {},
            child: Stack(
              children: [
                Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: AssetImage(images),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 2,
                  left: 16,
                  right: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            text: "$name, 22",
                            size: 20,
                            weight: FontWeight.w800,
                            textAlign: TextAlign.center,
                            color: kPrimaryColor,
                          ),
                          TextWidget(
                            text: "100 m Away",
                            size: 12,
                            weight: FontWeight.w500,
                            textAlign: TextAlign.center,
                            color: kPrimaryColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextWidget(
                        text: job,
                        size: 14,
                        weight: FontWeight.w500,
                        textAlign: TextAlign.center,
                        color: kPrimaryColor,
                      ),
                      TextWidget(
                        text: location,
                        size: 14,
                        paddingTop: 5,
                        paddingBottom: 23,
                        weight: FontWeight.w500,
                        textAlign: TextAlign.center,
                        color: kPrimaryColor,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: List.generate(3, (index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: DotIndicator(isActive: index == 0),
                              );
                            }),
                          ),
                          SizedBox(width: 30),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: InkWell(
                    onTap: () {},
                    child: CommonImageView(
                      imagePath: Assets.imagesArrowDown,
                      height: 28,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
