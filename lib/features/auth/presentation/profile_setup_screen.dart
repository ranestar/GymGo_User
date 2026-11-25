import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_theme_palette.dart';
import '../../gym_discovery/presentation/home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  // Form key for validation
  final _formKey = GlobalKey<FormState>();

  // Controllers for text fields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  // Controller to display selected Date of Birth
  final TextEditingController _dobController = TextEditingController();

  // Selected dropdown values
  String? _selectedGender;
  String? _selectedBloodGroup;

  // Stored calculated age
  int? _calculatedAge;

  // Function to show Date Picker and calculate age automatically
  Future<void> _selectDateOfBirth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        // Format date as YYYY-MM-DD
        _dobController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";

        // Calculate age dynamically from Date of Birth
        _calculatedAge = DateTime.now().year - picked.year;
        if (DateTime.now().month < picked.month ||
            (DateTime.now().month == picked.month &&
                DateTime.now().day < picked.day)) {
          _calculatedAge = _calculatedAge! - 1;
        }
      });
    }
  }

  // Save profile and navigate to HomeScreen
  void _submitProfile() {
    if (_formKey.currentState!.validate() && _calculatedAge != null) {
      // Here you can save user details to backend/local storage if needed

      // Navigate to Home Screen after successful profile completion
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else if (_calculatedAge == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select your Date of Birth")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Your Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Tell us more about yourself",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // Name Field (String validation)
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Date of Birth Picker Field (Replaces direct Age input)
                TextFormField(
                  controller: _dobController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: "Date of Birth",
                    hintText: "Tap to select date",
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.calendar_today),
                    suffixText: _calculatedAge != null
                        ? "Age: $_calculatedAge yrs"
                        : null,
                  ),
                  onTap: () => _selectDateOfBirth(context),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select your date of birth";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Gender Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedGender,
                  decoration: const InputDecoration(
                    labelText: "Gender",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.wc),
                  ),
                  items: const [
                    DropdownMenuItem(value: "Male", child: Text("Male")),
                    DropdownMenuItem(value: "Female", child: Text("Female")),
                    DropdownMenuItem(value: "Other", child: Text("Other")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? "Please select your gender" : null,
                ),
                const SizedBox(height: 20),

                // Height Field in Centimeters
                TextFormField(
                  controller: _heightController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: "Height (in cm)",
                    hintText: "e.g., 175",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.height),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your height";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Weight Field in Kilograms
                TextFormField(
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: "Weight (in kg)",
                    hintText: "e.g., 70",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your weight";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Blood Group Dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedBloodGroup,
                  decoration: const InputDecoration(
                    labelText: "Blood Group",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.bloodtype),
                  ),
                  items: const [
                    DropdownMenuItem(value: "A+", child: Text("A+")),
                    DropdownMenuItem(value: "A-", child: Text("A-")),
                    DropdownMenuItem(value: "B+", child: Text("B+")),
                    DropdownMenuItem(value: "B-", child: Text("B-")),
                    DropdownMenuItem(value: "O+", child: Text("O+")),
                    DropdownMenuItem(value: "O-", child: Text("O-")),
                    DropdownMenuItem(value: "AB+", child: Text("AB+")),
                    DropdownMenuItem(value: "AB-", child: Text("AB-")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedBloodGroup = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? "Please select your blood group" : null,
                ),
                const SizedBox(height: 30),

                // Submit Button
                ElevatedButton(
                  onPressed: _submitProfile,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    "Save & Continue",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
