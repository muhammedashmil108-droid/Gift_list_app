import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Service/gift_service.dart';
import 'package:gift_list_app/Service/notification_service.dart';
import 'package:gift_list_app/widgets/add_gift_widgets.dart';

class Addscreen extends StatefulWidget {
  final GiftModel? gift;

  const Addscreen({super.key, this.gift});

  @override
  State<Addscreen> createState() => _AddscreenState();
}

class _AddscreenState extends State<Addscreen> {
  final GiftService _giftService = GiftService();

  final _formKey = GlobalKey<FormState>();

  final ImagePicker picker = ImagePicker();

  final TextEditingController giftNameController = TextEditingController();

  final TextEditingController personNameController = TextEditingController();

  final TextEditingController priceController = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  String? selectedStatus;
  String? selectedImageBase64;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String? existingReminderTime;

  bool isPickingImage = false;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    // Load existing gift details when editing
    if (widget.gift != null) {
      giftNameController.text = widget.gift!.name;
      personNameController.text = widget.gift!.person;

      priceController.text = widget.gift!.price.replaceFirst('₹', '');

      descriptionController.text = widget.gift!.description;

      selectedStatus = widget.gift!.status;
      selectedDate = widget.gift!.giftDate;
      existingReminderTime = widget.gift!.reminderTime;
    }
  }

  // ---------------- PICK IMAGE ----------------

  Future<void> pickImage() async {
    if (isPickingImage || isSaving) return;

    setState(() {
      isPickingImage = true;
    });

    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        final bytes = await image.readAsBytes();

        if (!mounted) return;

        setState(() {
          selectedImageBase64 = base64Encode(bytes);
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Unable to pick image: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isPickingImage = false;
        });
      }
    }
  }

  // ---------------- GIFT DATE ----------------

  Future<void> selectGiftDate() async {
    if (isSaving || isPickingImage) return;

    final DateTime? pickedDate = await showDatePicker(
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

  // ---------------- REMINDER TIME ----------------

  Future<void> selectReminderTime() async {
    if (isSaving || isPickingImage) return;

    final TimeOfDay? pickedTime = await showTimePicker(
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

  // ---------------- GET REMINDER TIME ----------------

  TimeOfDay? getReminderTime() {
    if (selectedTime != null) {
      return selectedTime;
    }

    if (existingReminderTime == null) {
      return null;
    }

    final RegExp regex = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
      caseSensitive: false,
    );

    final match = regex.firstMatch(existingReminderTime!);

    if (match == null) {
      return null;
    }

    int hour = int.parse(match.group(1)!);
    final int minute = int.parse(match.group(2)!);
    final String period = match.group(3)!.toUpperCase();

    if (period == 'PM' && hour != 12) {
      hour += 12;
    } else if (period == 'AM' && hour == 12) {
      hour = 0;
    }

    return TimeOfDay(hour: hour, minute: minute);
  }

  // ---------------- SCHEDULED DATE TIME ----------------

  DateTime? getScheduledDateTime() {
    final TimeOfDay? reminderTime = getReminderTime();

    if (selectedDate == null || reminderTime == null) {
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

  // ---------------- IMAGE DISPLAY ----------------

  Widget _buildGiftImage() {
    if (selectedImageBase64 != null) {
      return Image.memory(
        base64Decode(selectedImageBase64!),
        fit: BoxFit.cover,
      );
    }

    if (widget.gift?.image != null && widget.gift!.image.isNotEmpty) {
      if (widget.gift!.image.startsWith('base64:')) {
        return Image.memory(
          base64Decode(widget.gift!.image.replaceFirst('base64:', '')),
          fit: BoxFit.cover,
        );
      }

      return Image.asset(widget.gift!.image, fit: BoxFit.cover);
    }

    return const Icon(Icons.add_a_photo, size: 40, color: Colors.grey);
  }

  // ---------------- SAVE GIFT ----------------

  Future<void> saveGift() async {
    if (isSaving || isPickingImage) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('loggedInUserId');

      if (userId == null) {
        throw Exception('Please login again.');
      }

      // Check gift ownership while editing
      if (widget.gift != null && widget.gift!.userId != userId) {
        throw Exception('You cannot edit this gift.');
      }

      final GiftModel updatedGift = GiftModel(
        image: selectedImageBase64 != null
            ? 'base64:$selectedImageBase64'
            : widget.gift?.image ?? '',

        name: giftNameController.text.trim(),

        person: personNameController.text.trim(),

        price: '₹${priceController.text.trim()}',

        status: selectedStatus!,

        giftDate: selectedDate,

        reminderTime: selectedTime?.format(context) ?? existingReminderTime,

        description: descriptionController.text.trim(),

        userId: userId,
      );

      int notificationId;

      if (widget.gift == null) {
        // Add new gift
        notificationId = await _giftService.addGift(updatedGift, userId);
      } else {
        // Update existing gift
        final int? key = await _giftService.getGiftKey(widget.gift!);

        if (key == null) {
          throw Exception('Gift not found.');
        }

        await _giftService.updateGift(widget.gift!, updatedGift, userId);

        notificationId = key;

        // Cancel previous notification
        await NotificationService.cancelNotification(notificationId);
      }

      // Schedule notification
      final DateTime? scheduledDateTime = getScheduledDateTime();

      if (scheduledDateTime != null &&
          scheduledDateTime.isAfter(DateTime.now())) {
        await NotificationService.requestExactAlarmPermission();

        await NotificationService.scheduleNotification(
          id: notificationId,
          title: 'Gift Reminder',
          body: 'Reminder for ${updatedGift.name}',
          scheduledDate: scheduledDateTime,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.gift == null
                ? 'Gift added successfully!'
                : 'Gift updated successfully!',
          ),
        ),
      );

      Navigator.pop(context, updatedGift);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Unable to save gift: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  // ---------------- DISPOSE ----------------

  @override
  void dispose() {
    giftNameController.dispose();
    personNameController.dispose();
    priceController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  // ---------------- BUILD UI ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MainColour.purple,
        centerTitle: true,
        title: Text(
          widget.gift == null ? 'ADD GIFT' : 'EDIT GIFT',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
      ),

      body: Container(
        decoration: BoxDecoration(gradient: AppColour.backgroundGradient),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // IMAGE PICKER
                  Center(
                    child: GiftImagePicker(
                      image: _buildGiftImage(),
                      onTap: pickImage,
                      isLoading: isPickingImage,
                      enabled: !isSaving && !isPickingImage,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // GIFT NAME
                  GiftTextField(
                    title: 'Gift Name',
                    hint: 'Enter gift name',
                    icon: Icons.card_giftcard,
                    controller: giftNameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter gift name';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  // PERSON NAME
                  GiftTextField(
                    title: 'Person Name',
                    hint: 'Enter person name',
                    icon: Icons.person,
                    controller: personNameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter person name';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  // PRICE
                  GiftTextField(
                    title: 'Price',
                    hint: 'Enter gift price',
                    icon: Icons.currency_rupee,
                    controller: priceController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter price';
                      }

                      final double? price = double.tryParse(value.trim());

                      if (price == null || price <= 0) {
                        return 'Enter a valid price';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  // STATUS
                  GiftStatusDropdown(
                    selectedStatus: selectedStatus,
                    onChanged: (value) {
                      setState(() {
                        selectedStatus = value;
                      });
                    },
                  ),

                  const SizedBox(height: 18),

                  // GIFT DATE
                  GiftPickerField(
                    title: 'Gift Date',
                    icon: Icons.calendar_month,
                    hint: 'Select gift date',
                    value: selectedDate == null
                        ? null
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    onTap: selectGiftDate,
                    enabled: !isSaving && !isPickingImage,
                  ),

                  const SizedBox(height: 18),

                  // REMINDER TIME
                  GiftPickerField(
                    title: 'Reminder Time',
                    icon: Icons.access_time,
                    hint: 'Select reminder time',
                    value:
                        selectedTime?.format(context) ?? existingReminderTime,
                    onTap: selectReminderTime,
                    enabled: !isSaving && !isPickingImage,
                  ),

                  const SizedBox(height: 18),

                  // DESCRIPTION
                  GiftTextField(
                    title: 'Description',
                    hint: 'Enter gift description',
                    icon: Icons.description,
                    controller: descriptionController,
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter description';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // SAVE / UPDATE BUTTON
                  GiftSaveButton(
                    isLoading: isSaving,
                    title: widget.gift == null ? 'Save' : 'Update',
                    onPressed: saveGift,
                    enabled: !isSaving && !isPickingImage,
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
