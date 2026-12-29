import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';

// 1. REUSABLE TEXT FIELD

class GiftTextField extends StatelessWidget {
  final String title;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final TextInputType keyboardType;
  final int maxLines;

  const GiftTextField({
    super.key,
    required this.title,
    required this.hint,
    required this.icon,
    required this.controller,
    required this.validator,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Row(
          children: [

            Icon(
              icon,
              color: MainColour.purple,
              size: 20,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType: keyboardType,
                maxLines: maxLines,
                validator: validator,

                decoration: InputDecoration(
                  hintText: hint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
      ],
    );
  }
}


// 2. STATUS DROPDOWN

class GiftStatusDropdown extends StatelessWidget {
  final String? selectedStatus;
  final ValueChanged<String?> onChanged;

  const GiftStatusDropdown({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          'Status*',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Row(
          children: [

            const Icon(
              Icons.circle,
              color: MainColour.purple,
              size: 18,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: selectedStatus,

                hint: const Text('Select status'),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select status';
                  }
                  return null;
                },

                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                items: const [
                  DropdownMenuItem(
                    value: 'Pending',
                    child: Text('Pending'),
                  ),
                  DropdownMenuItem(
                    value: 'Purchased',
                    child: Text('Purchased'),
                  ),
                ],

                onChanged: onChanged,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
      ],
    );
  }
}


// 3. DATE AND TIME PICKER FIELD

class GiftPickerField extends StatelessWidget {
  final String title;
  final IconData icon;
  final String hint;
  final String? value;
  final VoidCallback onTap;
  final bool enabled;

  const GiftPickerField({
    super.key,
    required this.title,
    required this.icon,
    required this.hint,
    required this.value,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Row(
          children: [

            Icon(
              icon,
              color: MainColour.purple,
              size: 20,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: InkWell(
                onTap: enabled ? onTap : null,

                child: InputDecorator(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                    suffixIcon: Icon(
                      icon,
                      color: MainColour.purple,
                    ),
                  ),

                  child: Text(
                    value ?? hint,

                    style: TextStyle(
                      fontSize: 14,
                      color: value == null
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
      ],
    );
  }
}


// 4. IMAGE PICKER WIDGET

class GiftImagePicker extends StatelessWidget {
  final Widget image;
  final VoidCallback onTap;
  final bool isLoading;
  final bool enabled;

  const GiftImagePicker({
    super.key,
    required this.image,
    required this.onTap,
    required this.isLoading,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: enabled ? onTap : null,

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
              child: isLoading
                  ? CircularProgressIndicator(
                      color: MainColour.purple,
                    )
                  : image,
            ),
          ),
        ),
      ),
    );
  }
}


// 5. SAVE BUTTON WIDGET

class GiftSaveButton extends StatelessWidget {
  final bool isLoading;
  final String title;
  final VoidCallback onPressed;
  final bool enabled;

  const GiftSaveButton({
    super.key,
    required this.isLoading,
    required this.title,
    required this.onPressed,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 45,

      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,

        style: ElevatedButton.styleFrom(
          backgroundColor: MainColour.purple,
          foregroundColor: Colors.white,
          disabledBackgroundColor: MainColour.purple,
          disabledForegroundColor: Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        child: isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}