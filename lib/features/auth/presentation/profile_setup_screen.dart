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
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  String? selectedGender;
  String? selectedBloodGroup;

  static const List<String> genderOptions = ['Male', 'Female', 'Non-Binary'];
  static const List<String> bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-'
  ];

  static final RegExp _nameRegex = RegExp(r'[a-zA-Z\s]');
  static final RegExp _decimalRegex = RegExp(r'^\d*\.?\d*');

  bool isDarkMode = true;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  InputDecoration _buildInputDecoration({
    required String labelText,
    required IconData prefixIcon,
    required Color cardColor,
    required Color subTextColor,
    required Color borderColor,
  }) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: TextStyle(color: subTextColor),
      filled: true,
      fillColor: cardColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: borderColor),
      ),
      prefixIcon: Icon(prefixIcon, color: subTextColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(isDarkMode);
    final bgColor = palette.background;
    final cardColor = palette.card;
    final textColor = palette.text;
    final subTextColor = palette.subText;
    final borderColor = palette.border;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'Setup Your Profile',
          style: TextStyle(
              color: textColor, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter your details for personalized AI workout plans',
                style: TextStyle(color: subTextColor, fontSize: 14),
              ),
              const SizedBox(height: 25),

              // 1. പേര് (Full Name - അക്ഷരങ്ങൾ മാത്രം)
              TextFormField(
                controller: _nameController,
                style: TextStyle(color: textColor),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(_nameRegex),
                ],
                decoration: _buildInputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icons.person_outline,
                  cardColor: cardColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 2. ജെൻഡർ സെലക്ഷൻ (Dropdown - താഴത്തേക്ക് ലിസ്റ്റ് തുറക്കുന്നത്)
              DropdownButtonFormField<String>(
                initialValue: selectedGender,
                dropdownColor: cardColor,
                style: TextStyle(color: textColor, fontSize: 16),
                decoration: _buildInputDecoration(
                  labelText: 'Select Gender',
                  prefixIcon: Icons.wc,
                  cardColor: cardColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                ),
                items: genderOptions.map((String gender) {
                  return DropdownMenuItem<String>(
                    value: gender,
                    child: Text(gender, style: TextStyle(color: textColor)),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedGender = newValue;
                  });
                },
                validator: (value) =>
                    value == null ? 'Please select your gender' : null,
              ),
              const SizedBox(height: 20),

              // 3. വയസ്സ് (Age - നമ്പറുകൾ മാത്രം)
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: textColor),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: _buildInputDecoration(
                  labelText: 'Age (Years)',
                  prefixIcon: Icons.calendar_today,
                  cardColor: cardColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your age';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 4. ഹൈറ്റ് (Height in CM - നമ്പറുകളും ഡെസിമലും അനുവദനീയം)
              TextFormField(
                controller: _heightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: textColor),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(_decimalRegex),
                ],
                decoration: _buildInputDecoration(
                  labelText: 'Height (in cm)',
                  prefixIcon: Icons.height,
                  cardColor: cardColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your height in cm';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 5. വെയിറ്റ് (Weight in KG - നമ്പറുകളും ഡെസിമലും അനുവദനീയം)
              TextFormField(
                controller: _weightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: textColor),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(_decimalRegex),
                ],
                decoration: _buildInputDecoration(
                  labelText: 'Weight (in kg)',
                  prefixIcon: Icons.fitness_center,
                  cardColor: cardColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your weight in kg';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 6. ബ്ലഡ് ഗ്രൂപ്പ് (Blood Group Dropdown)
              DropdownButtonFormField<String>(
                initialValue: selectedBloodGroup,
                dropdownColor: cardColor,
                style: TextStyle(color: textColor, fontSize: 16),
                decoration: _buildInputDecoration(
                  labelText: 'Blood Group',
                  prefixIcon: Icons.water_drop,
                  cardColor: cardColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                ),
                items: bloodGroups.map((String bg) {
                  return DropdownMenuItem<String>(
                    value: bg,
                    child: Text(bg, style: TextStyle(color: textColor)),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedBloodGroup = newValue;
                  });
                },
                validator: (value) =>
                    value == null ? 'Please select your blood group' : null,
              ),
              const SizedBox(height: 40),

              // സേവ് & ഹോം പേജിലേക്ക് പോകുന്ന ബട്ടൺ
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDarkMode ? Colors.white : Colors.black,
                    foregroundColor: isDarkMode ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // വിജയകരമായി സബ്മിറ്റ് ചെയ്താൽ ഹോം പേജിലേക്ക് ഓട്ടോമാറ്റിക്കായി നാവിഗേറ്റ് ചെയ്യും[cite: 1]
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              HomeScreen(userName: _nameController.text.trim()),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'Save & Continue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
