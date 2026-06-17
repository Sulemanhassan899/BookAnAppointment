import 'package:appointment_booking/views/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:appointment_booking/constants/all_colors.dart';
import 'package:appointment_booking/constants/app_sizes.dart';
import 'package:appointment_booking/generated/assets.dart';
import 'package:appointment_booking/views/widgets/custom_animated_column.dart';
import 'package:appointment_booking/views/widgets/custom_appbar.dart';
import 'package:appointment_booking/views/widgets/my_button.dart';
import 'package:appointment_booking/views/widgets/text_widget.dart';
import 'package:appointment_booking/views/widgets/custom_dropdown.dart';
import 'package:appointment_booking/views/widgets/common_image_view_widget.dart';
import 'package:appointment_booking/views/screen/Service_Provider_Module/setting/widgets/setting_widgets.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final String bookingUrl = "https://book.appointment.com/dr-samuel-smith";

  late TextEditingController nameController;
  late TextEditingController clinicNameController;
  late TextEditingController clinicEmailController;
  late TextEditingController clinicPhoneController;
  late TextEditingController addressController;
  late TextEditingController cityController;
  late TextEditingController descriptionController;

  // Social Links
  late TextEditingController facebookController;
  late TextEditingController linkedinController;
  late TextEditingController instagramController;
  late TextEditingController twitterController;
  late TextEditingController websiteController;
  late TextEditingController youtubeController;

  String selectedSpecialty = "Dermatology (Skin)";

  final List<String> specialties = [
    '- Select -',
    'Cardiology (Heart)',
    'Dentistry (Oral health)',
    'Dermatology (Skin)',
    'Endocrinology (Hormones and diabetes)',
    'ENT (Ear, Nose, and Throat)',
    'Gastroenterology (Digestive system)',
    'General Physician',
    'Neurology (Brain and nerves)',
    'Obstetrics & Gynecology (Women\'s health and pregnancy)',
    'Oncology (Cancer)',
    'Ophthalmology (Eyes)',
    'Orthopedics (Bones and joints)',
    'Pediatrics (Children)',
    'Physiotherapy (Physical rehab)',
    'Psychiatry (Mental health)',
    'Radiology (Imaging like X-rays/MRIs)',
    'Urology (Urinary tract)',
  ];

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: "Samuel Smith");
    clinicNameController = TextEditingController(text: "Samuel Clinic");
    clinicEmailController = TextEditingController(
      text: "samuelclinic@gmail.com",
    );
    clinicPhoneController = TextEditingController(text: "+92 300 1234567");
    addressController = TextEditingController(
      text: "123 Healthcare Ave, Block C",
    );
    cityController = TextEditingController(text: "Karachi");
    descriptionController = TextEditingController(
      text: "A professional and modern...........",
    );

    facebookController = TextEditingController(text: "facebook.com/drsamuel");
    linkedinController = TextEditingController(
      text: "linkedin.com/in/drsamuel",
    );
    instagramController = TextEditingController(text: "instagram.com/drsamuel");
    twitterController = TextEditingController(text: "x.com/drsamuel");
    websiteController = TextEditingController(text: "drsamuelclinic.com");
    youtubeController = TextEditingController(text: "youtube.com/c/drsamuel");
  }

  @override
  void dispose() {
    nameController.dispose();
    clinicNameController.dispose();
    clinicEmailController.dispose();
    clinicPhoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    descriptionController.dispose();
    facebookController.dispose();
    linkedinController.dispose();
    instagramController.dispose();
    twitterController.dispose();
    websiteController.dispose();
    youtubeController.dispose();
    super.dispose();
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: bookingUrl));
    Get.snackbar(
      "Link Copied",
      "Booking link has been copied to your clipboard.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: kPrimaryColor,
      colorText: kWhite,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,

      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          CustomAppBarSimpleGreen(title: "Edit Profile"),
          // ─── PROFILE PICTURE ───
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipOval(
                child: CommonImageView(
                  imagePath: Assets.imagesUpload,
                  height: 100,
                  width: 100,
                ),
              ),
            ],
          ),
          const Gap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyButton(
                buttonText: "Change Profile",
                backgroundColor: kPrimaryColor,
                fontColor: kWhite,
                radius: 8,
                width: 150,
                onTap: () {},
              ),
            ],
          ),
          const Gap(20),

          // ─── BOOKING URL SECTION ───
          const SettingsSectionHeader(
            title: "Booking URL",
            subtitle:
                "Share this readable link so patients can book appointments with you directly.",
          ),
          SettingsCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextWidget(
                    text: bookingUrl,
                    size: 13,
                    color: kPrimaryColor,
                    weight: FontWeight.w600,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, color: kPrimaryColor, size: 20),
                  onPressed: _copyToClipboard,
                ),
              ],
            ),
          ),

          // ─── PERSONAL DETAILS ───
          const SettingsSectionHeader(title: "Personal Profile"),
          SettingsCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  isExpanded: true,
                  labelText: "Full Name",
                  hintText: "Enter your name",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: nameController,
                  bottom: 16,
                ),
                CustomDropDown2(
                  labelText: "Specialty",
                  hint: "Select Specialty",
                  items: specialties,
                  selectedValue: selectedSpecialty,
                  onChanged: (value) {
                    setState(() {
                      selectedSpecialty = value;
                    });
                  },
                  marginBottom: 0,
                ),
              ],
            ),
          ),

          // ─── CLINIC DETAILS ───
          const SettingsSectionHeader(
            title: "Clinic Identity",
            subtitle:
                "Name and contact details shown on your public booking page.",
          ),
          SettingsCard(
            child: Column(
              children: [
                CustomTextField(
                  isExpanded: true,
                  labelText: "Clinic Name / Title",
                  hintText: "Enter clinic name",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: clinicNameController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Clinic Email (Optional)",
                  hintText: "Enter clinic email",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: clinicEmailController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Clinic Phone (Optional)",
                  hintText: "Enter clinic phone number",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: clinicPhoneController,
                  bottom: 0,
                ),
              ],
            ),
          ),

          // ─── LOCATION & ABOUT ───
          const SettingsSectionHeader(
            title: "Location & About",
            subtitle: "Address, city, and a short description of your clinic.",
          ),
          SettingsCard(
            child: Column(
              children: [
                CustomTextField(
                  isExpanded: true,
                  labelText: "Address",
                  hintText: "Enter clinic street address",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: addressController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "City",
                  hintText: "Enter city name",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: cityController,
                  bottom: 16,
                ),
                CustomTextField(
                  isExpanded: true,
                  labelText: "Short Description",
                  hintText: "Describe your clinic's services...",
                  lableColor: kBlack,
                  txtColor: kBlack,
                  backgroundColor: kWhite,
                  controller: descriptionController,
                  maxlines: 4,
                  bottom: 0,
                ),
              ],
            ),
          ),

          // ─── SOCIAL LINKS ───
          const SettingsSectionHeader(
            title: "Public Page & Socials",
            subtitle:
                "Template layout and social media links displayed on your booking page.",
          ),
          SettingsCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  text: "SOCIAL LINKS",
                  size: 13,
                  weight: FontWeight.w700,
                  color: kSubText,
                  paddingBottom: 14,
                ),
                SocialLinkInput(
                  label: "Facebook",
                  hint: "facebook.com/yourprofile",
                  controller: facebookController,
                  prefixIcon: Assets.imagesFacebook,
                ),
                SocialLinkInput(
                  label: "LinkedIn",
                  hint: "linkedin.com/in/yourprofile",
                  controller: linkedinController,
                  prefixIcon: Assets.imagesLinkedin,
                ),
                SocialLinkInput(
                  label: "Instagram",
                  hint: "instagram.com/yourprofile",
                  controller: instagramController,
                  prefixIcon: Assets.imagesInstagram,
                ),
                SocialLinkInput(
                  label: "X / Twitter",
                  hint: "x.com/yourprofile",
                  controller: twitterController,
                  prefixIcon: Assets.imagesTwitter,
                ),
                SocialLinkInput(
                  label: "Website",
                  hint: "yourclinicwebsite.com",
                  controller: websiteController,
                  prefixIcon: Assets.imagesWebsite,
                ),
                SocialLinkInput(
                  label: "YouTube",
                  hint: "youtube.com/c/yourchannel",
                  controller: youtubeController,
                  prefixIcon: Assets.imagesYoutube,
                ),
              ],
            ),
          ),

          const Gap(10),
          MyButton(
            buttonText: "Update Profile",
            backgroundColor: kPrimaryColor,
            fontColor: kWhite,
            radius: 8,
            onTap: () {
              Get.back();
              Get.snackbar(
                "Profile Updated",
                "Your public profile has been successfully saved.",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: kWhite,
                margin: const EdgeInsets.all(16),
              );
            },
          ),
          const Gap(30),
        ],
      ),
    );
  }
}
