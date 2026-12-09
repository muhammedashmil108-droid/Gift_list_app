import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Controller/gift_controller.dart';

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
  String? selectedStatus;

  String? selectedImageBase64;

  final ImagePicker picker = ImagePicker();

  final giftNameController = TextEditingController();
  final personNameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String? existingReminderTime;

  // Load Existing Gift Details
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
    }
  }

  // Date Picker
  Future<void> selectGiftDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now().isBefore(selectedDate ?? DateTime.now())
          ? DateTime.now()
          : selectedDate!,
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

  // Save or Update Gift
  Future<void> saveGift() async {
    if (giftNameController.text.trim().isEmpty ||
        personNameController.text.trim().isEmpty ||
        priceController.text.trim().isEmpty ||
        selectedStatus == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all required fields"),
        ),
      );
      return;
    }

    try {
      final updatedGift = GiftModel(
        image: selectedImageBase64 != null
            ? 'base64:$selectedImageBase64'
            : widget.gift?.image ?? '',
        name: giftNameController.text.trim(),
        person: personNameController.text.trim(),
        price: '₹${priceController.text.trim()}',
        status: selectedStatus!,
        giftDate: selectedDate,
        reminderTime: selectedTime?.format(context) ??
            existingReminderTime,
        description: descriptionController.text.trim(),
      );

      if (widget.gift == null) {
        // Add New Gift
        await GiftController.addGift(updatedGift);
      } else {
        // Update Existing Gift
        await GiftController.updateGift(
          widget.gift!,
          updatedGift,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.gift == null
                ? "Gift added successfully!"
                : "Gift updated successfully!",
          ),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Unable to save gift: $e"),
        ),
      );
    }
  }

  // Dispose Controllers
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

    // Existing Image or Newly Selected Image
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
            size: 35,
          ),
          const SizedBox(height: 5),
          Text(
            "Add Image",
            style: TextStyle(
              color: MainColour.purple,
              fontSize: 13,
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
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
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
        shape: const RoundedRectangleBorder(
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
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Add Image
                Center(
                  child: InkWell(
                    onTap: pickImage,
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
                          child: giftImage,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Gift Name
                const Text(
                  "Gift Name",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.card_giftcard,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: giftNameController,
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

                const SizedBox(height: 12),

                // Person Name
                const Text(
                  "Person Name",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.person,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: personNameController,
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

                const SizedBox(height: 12),

                // Price
                const Text(
                  "Price (₹)",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.currency_rupee,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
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

                const SizedBox(height: 12),

                // Status
                const Text(
                  "Status",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: MainColour.purple,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: selectedStatus,
                        hint: const Text("Select status"),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        items: const [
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

                const SizedBox(height: 12),

                // Gift Date
                const Text(
                  "Gift Date",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.calendar_month,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: InkWell(
                        onTap: selectGiftDate,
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

                const SizedBox(height: 12),

                // Reminder Time
                const Text(
                  "Reminder Time",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: InkWell(
                        onTap: selectReminderTime,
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

                const SizedBox(height: 12),

                // Description
                const Text(
                  "Description",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.description,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: descriptionController,
                        maxLines: 3,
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

                const SizedBox(height: 15),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: saveGift,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MainColour.purple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      widget.gift == null ? "Save" : "Update",
                      style: const TextStyle(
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
    );
  }
}