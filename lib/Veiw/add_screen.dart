import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Service/gift_service.dart';
import 'package:gift_list_app/Service/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Addscreen extends StatefulWidget {
  final GiftModel? gift;

  const Addscreen({
    super.key,
    this.gift,
  });

  @override
  State<Addscreen> createState() => _AddscreenState();
}

class _AddscreenState extends State<Addscreen> {

  final GiftService _giftService = GiftService();

  final _formKey = GlobalKey<FormState>();

  String? selectedStatus;
  String? selectedImageBase64;

  // Loading variables
  bool isPickingImage = false;
  bool isSaving = false;

  final ImagePicker picker = ImagePicker();

  final giftNameController = TextEditingController();
  final personNameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String? existingReminderTime;

  @override
  void initState() {
    super.initState();

    if (widget.gift != null) {
      final gift = widget.gift!;

      giftNameController.text = gift.name;
      personNameController.text = gift.person;
      priceController.text = gift.price.replaceFirst('₹', '');
      descriptionController.text = gift.description;

      selectedStatus = gift.status;
      selectedDate = gift.giftDate;
      existingReminderTime = gift.reminderTime;
    }
  }

  // Gallery Image Picker
  Future<void> pickImage() async {

    if (isPickingImage || isSaving) return;

    setState(() {
      isPickingImage = true;
    });

    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();

        if (!mounted) return;

        setState(() {
          selectedImageBase64 = base64Encode(bytes);
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to pick image: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isPickingImage = false;
        });
      }
    }
  }

  // Date Picker
  Future<void> selectGiftDate() async {

    if (isSaving || isPickingImage) return;

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null && mounted) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  // Time Picker
  Future<void> selectReminderTime() async {

    if (isSaving || isPickingImage) return;

    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (pickedTime != null && mounted) {
      setState(() {
        selectedTime = pickedTime;
        existingReminderTime = null;
      });
    }
  }

  // Convert Existing Reminder Time into TimeOfDay
  TimeOfDay? getReminderTime() {

    if (selectedTime != null) {
      return selectedTime;
    }

    if (existingReminderTime == null) {
      return null;
    }

    try {
      final time = existingReminderTime!.trim();

      final regex = RegExp(
        r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
        caseSensitive: false,
      );

      final match = regex.firstMatch(time);

      if (match == null) {
        return null;
      }

      int hour = int.parse(match.group(1)!);
      final minute = int.parse(match.group(2)!);
      final period = match.group(3)!.toUpperCase();

      if (period == 'PM' && hour != 12) {
        hour += 12;
      } else if (period == 'AM' && hour == 12) {
        hour = 0;
      }

      return TimeOfDay(
        hour: hour,
        minute: minute,
      );

    } catch (e) {
      return null;
    }
  }

  // Create Scheduled Date and Time
  DateTime? getScheduledDateTime() {

    if (selectedDate == null) {
      return null;
    }

    final reminderTime = getReminderTime();

    if (reminderTime == null) {
      return null;
    }

    return DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      reminderTime.hour,
      reminderTime.minute,
    );
  }

  // Save or Update Gift
  Future<void> saveGift() async {

    // Prevent repeated clicks
    if (isSaving || isPickingImage) return;

    // Validate all required fields
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {

      // Get current logged-in user ID
      final prefs = await SharedPreferences.getInstance();

      final userId = prefs.getInt('loggedInUserId');

      if (userId == null) {

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please login again"),
            backgroundColor: Colors.red,
          ),
        );

        return;
      }

      // Check gift owner when editing
      if (widget.gift != null &&
          widget.gift!.userId != userId) {
        throw Exception('You cannot edit another user gift');
      }

      // Create updated gift
      final updatedGift = GiftModel(
        image: selectedImageBase64 != null
            ? 'base64:$selectedImageBase64'
            : widget.gift?.image ?? '',

        name: giftNameController.text.trim(),

        person: personNameController.text.trim(),

        price: '₹${priceController.text.trim()}',

        status: selectedStatus!,

        giftDate: selectedDate,

        reminderTime:
            selectedTime?.format(context) ?? existingReminderTime,

        description: descriptionController.text.trim(),

        userId: userId,
      );

      int notificationId;

      // Add new gift or update existing gift
      if (widget.gift == null) {

        notificationId = await _giftService.addGift(
          updatedGift,
          userId,
        );

      } else {

        notificationId =
            await _giftService.getGiftKey(widget.gift!) ?? -1;

        if (notificationId == -1) {
          throw Exception('Gift not found');
        }

        await _giftService.updateGift(
          widget.gift!,
          updatedGift,
          userId,
        );
      }

      // Cancel old notification when editing
      if (widget.gift != null) {
        await NotificationService.cancelNotification(
          notificationId,
        );
      }

      // Get scheduled date and time
      final scheduledDateTime = getScheduledDateTime();

      // Schedule new notification
      if (scheduledDateTime != null &&
          scheduledDateTime.isAfter(DateTime.now())) {

        try {
          await NotificationService.requestExactAlarmPermission();

          await NotificationService.scheduleNotification(
            id: notificationId,
            title: 'Gift Reminder',
            body: 'Reminder for ${updatedGift.name}',
            scheduledDate: scheduledDateTime,
          );

        } catch (e) {
          debugPrint('Notification scheduling failed: $e');
        }
      }

      if (!mounted) return;

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.gift == null
                ? "Gift added successfully!"
                : "Gift updated successfully!",
          ),
        ),
      );

      // Return to previous screen
      Navigator.pop(context, updatedGift);

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Unable to save gift: $e"),
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    giftNameController.dispose();
    personNameController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    Widget giftImage;

    if (selectedImageBase64 != null) {

      giftImage = Image.memory(
        base64Decode(selectedImageBase64!),
        width: 230,
        height: 180,
        fit: BoxFit.contain,
      );

    } else if (widget.gift?.image.startsWith('base64:') == true) {

      try {
        giftImage = Image.memory(
          base64Decode(widget.gift!.image.substring(7)),
          width: 230,
          height: 180,
          fit: BoxFit.contain,
        );

      } catch (e) {
        giftImage = Icon(
          Icons.add_photo_alternate,
          color: MainColour.purple,
          size: 35,
        );
      }

    } else if (widget.gift != null &&
        widget.gift!.image.isNotEmpty) {

      giftImage = Image.asset(
        widget.gift!.image,
        width: 230,
        height: 180,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.add_photo_alternate,
            color: MainColour.purple,
            size: 35,
          );
        },
      );

    } else {

      giftImage = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            Icons.add_photo_alternate,
            color: MainColour.purple,
            size: 34,
          ),

          SizedBox(height: 5),

          Text(
            "Add Image",
            style: TextStyle(
              color: MainColour.purple,
              fontSize: 14,
            ),
          ),
        ],
      );
    }

    return Scaffold(

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: MainColour.purple,

        leading: IconButton(
          onPressed: (isSaving || isPickingImage)
              ? null
              : () {
                  Navigator.pop(context);
                },

          icon: Icon(
            Icons.arrow_back,
            size: 28,
            color: Colors.white,
          ),
        ),

        title: Text(
          widget.gift == null ? "ADD GIFT" : "EDIT GIFT",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        centerTitle: true,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
      ),

      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,

          decoration: BoxDecoration(
            gradient: AppColour.backgroundGradient,
          ),

          child: SingleChildScrollView(
            padding: EdgeInsets.all(15),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Add Image
                  Center(
                    child: InkWell(
                      onTap: (isPickingImage || isSaving)
                          ? null
                          : pickImage,

                      borderRadius: BorderRadius.circular(12),

                      child: Container(
                        width: 230,
                        height: 180,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),

                          child: Center(
                            child: isPickingImage
                                ? CircularProgressIndicator(
                                    color: MainColour.purple,
                                  )
                                : giftImage,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 12),

                  // Gift Name
                  Text(
                    "Gift Name*",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [

                      Icon(
                        Icons.card_giftcard,
                        color: MainColour.purple,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: TextFormField(
                          controller: giftNameController,

                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter gift name";
                            }
                            return null;
                          },

                          decoration: InputDecoration(
                            hintText: "Enter gift name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Person Name
                  Text(
                    "Person Name*",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [

                      Icon(
                        Icons.person,
                        color: MainColour.purple,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: TextFormField(
                          controller: personNameController,

                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter person name";
                            }
                            return null;
                          },

                          decoration: InputDecoration(
                            hintText: "Enter person name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Price
                  Text(
                    "Price (₹)*",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [

                      Icon(
                        Icons.currency_rupee,
                        color: MainColour.purple,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: TextFormField(
                          controller: priceController,
                          keyboardType: TextInputType.number,

                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter price";
                            }

                            final price = double.tryParse(
                              value.trim(),
                            );

                            if (price == null || price <= 0) {
                              return "Please enter a valid price";
                            }

                            return null;
                          },

                          decoration: InputDecoration(
                            hintText: "Enter price",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Status
                  Text(
                    "Status*",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [

                      Icon(
                        Icons.circle,
                        color: MainColour.purple,
                        size: 18,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedStatus,

                          hint: Text("Select status"),

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select status";
                            }
                            return null;
                          },

                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          items: [

                            DropdownMenuItem(
                              value: "Pending",
                              child: Text("Pending"),
                            ),

                            DropdownMenuItem(
                              value: "Purchased",
                              child: Text("Purchased"),
                            ),
                          ],

                          onChanged: (value) {
                            setState(() {
                              selectedStatus = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Gift Date
                  Text(
                    "Gift Date",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [

                      Icon(
                        Icons.calendar_month,
                        color: MainColour.purple,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: InkWell(
                          onTap: (isSaving || isPickingImage)
                              ? null
                              : selectGiftDate,

                          child: InputDecorator(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),

                              suffixIcon: Icon(
                                Icons.calendar_today,
                                color: MainColour.purple,
                              ),
                            ),

                            child: Text(
                              selectedDate == null
                                  ? "Select gift date"
                                  : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",

                              style: TextStyle(
                                fontSize: 14,
                                color: selectedDate == null
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Reminder Time
                  Text(
                    "Reminder Time",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [

                      Icon(
                        Icons.access_time,
                        color: MainColour.purple,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: InkWell(
                          onTap: (isSaving || isPickingImage)
                              ? null
                              : selectReminderTime,

                          child: InputDecorator(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),

                              suffixIcon: Icon(
                                Icons.schedule,
                                color: MainColour.purple,
                              ),
                            ),

                            child: Text(
                              selectedTime?.format(context) ??
                                  existingReminderTime ??
                                  "Select reminder time",

                              style: TextStyle(
                                fontSize: 14,
                                color: selectedTime == null &&
                                        existingReminderTime == null
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Description
                  Text(
                    "Description*",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Icon(
                        Icons.description,
                        color: MainColour.purple,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: TextFormField(
                          controller: descriptionController,
                          maxLines: 3,

                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter description";
                            }
                            return null;
                          },

                          decoration: InputDecoration(
                            hintText: "Enter description...",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 45,

                    child: ElevatedButton(

                      onPressed: isSaving || isPickingImage
                          ? null
                          : saveGift,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: MainColour.purple,
                        foregroundColor: Colors.white,

                        disabledBackgroundColor: MainColour.purple,
                        disabledForegroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),

                      child: isSaving
                          ? SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              widget.gift == null
                                  ? "Save"
                                  : "Update",

                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}