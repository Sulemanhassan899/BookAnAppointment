import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CustomAppBarSimpleGreen extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final VoidCallback? onBackTap;
  final bool showLeading; // New parameter to control leading visibility

  const CustomAppBarSimpleGreen({
    super.key,
    required this.title,
    this.actions,
    this.onBackTap,
    this.showLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [FadeEffect(duration: Duration(milliseconds: 500))],
      child: Column(
        children: [
          AppBar(
            backgroundColor: kTransperentColor,
            centerTitle: true,
            leading: showLeading
                ? InkWell(
                    onTap: onBackTap ?? () => Get.back(),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: CommonImageView(
                        imagePath: Assets.imagesBackArrowAppbar,
                        height: 20,
                      ),
                    ),
                  )
                : null,
            title: TextWidget(text: title, size: 16, weight: FontWeight.w600),
            actions: actions,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CustomAppBarSimpleBlue extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final VoidCallback? onBackTap;

  const CustomAppBarSimpleBlue({
    super.key,
    required this.title,
    this.actions,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [FadeEffect(duration: Duration(milliseconds: 500))],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppBar(
            backgroundColor: kTransperentColor,
            centerTitle: true,

            title: TextWidget(
              text: title,
              size: 16,
              color: kPrimaryColor,
              weight: FontWeight.w600,
            ),
            actions: actions,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);
}

class CustomAppBar extends StatefulWidget {
  final bool showWelcomeText;
  final bool showUserName;
  final bool showNotificationButton;
  final bool centerUserInfo;

  final Color? bgcolor;
  final String? welcomeText;
  final String? userName;
  final String? notificationIcon;

  final VoidCallback? onNotificationTap;

  const CustomAppBar({
    super.key,
    this.showWelcomeText = true,
    this.showUserName = true,
    this.showNotificationButton = true,
    this.centerUserInfo = false,
    this.welcomeText = "Welcome Back!",
    this.userName = "Christopher Henry",
    this.notificationIcon,
    this.onNotificationTap,
    this.bgcolor,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      color: widget.bgcolor ?? kTransperentColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Gap(50),

          Row(
            mainAxisAlignment: widget.centerUserInfo
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.start,
            children: [
              // Left Side (User Info)
              Column(
                crossAxisAlignment: widget.centerUserInfo
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  if (widget.showWelcomeText)
                    TextWidget(
                      text: widget.welcomeText!,
                      size: 14,
                      color: kSubText,
                      weight: FontWeight.w500,
                    ),
                  if (widget.showUserName)
                    TextWidget(
                      text: widget.userName!,
                      size: 16,
                      weight: FontWeight.w600,
                    ),
                ],
              ),

              const Spacer(),

              // Notification Button (Right Side)
              if (widget.showNotificationButton)
                Bounce(
                  onTap: widget.onNotificationTap,
                  child: CommonImageView(
                    imagePath:
                        widget.notificationIcon ??
                        Assets.imagesNotificationBlack,
                    height: 50,
                  ),
                )
              else
                const SizedBox(width: 50),
            ],
          ),
        ],
      ),
    );
  }
}
