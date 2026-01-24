import 'package:flutter/material.dart';
import 'package:therayu_user/utils/colors.dart';

class MobileInputField extends StatefulWidget {
  TextEditingController phoneController;
  MobileInputField({super.key, required this.phoneController});

  @override
  State<MobileInputField> createState() => _MobileInputFieldState();
}

class _MobileInputFieldState extends State<MobileInputField> {
  String _selectedCountryCode = '+91';
  List<String> phoneOptions = ['+91'];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(inactiveColor)),
      ),
      child: Row(
        children: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCountryCode,
              isDense: true,
              icon: const Icon(
                Icons.keyboard_arrow_down_outlined,
                color: Colors.black,
              ),
              items: phoneOptions.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Row(
                    children: [
                      const Text('🇮🇳', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        value,
                        style: const TextStyle(color: Color(primaryColor)),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCountryCode = newValue!;
                });
              },
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a phone number.';
                }
                // Regular expression for a basic phone number format (digits, optional '+')
                // This can be further refined for specific country formats.
                if (!RegExp(r'^\+?[0-9]{10,15}$').hasMatch(value)) {
                  return 'Please enter a valid phone number.';
                }
                return null; // Input is valid
              },
              controller: widget.phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.all(0),
                hintText: 'Enter mobile number',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  height: 21 / 16, //height = Figma Line Height / Font Size
                  letterSpacing: -0.32,
                  fontWeight: FontWeight.w400,
                  color: Color(inactiveColor),
                ),
                border: InputBorder.none,
              ),
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                height: 21 / 16, //height = Figma Line Height / Font Size
                letterSpacing: -0.32,
                fontWeight: FontWeight.w400,
                color: Color(primaryColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
