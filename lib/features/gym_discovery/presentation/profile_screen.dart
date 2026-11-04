import 'package:flutter/material.dart';
import '../../../core/theme/app_theme_palette.dart';

class ProfileScreen extends StatefulWidget {
  final String initialName;
  final String initialGender;
  final String initialAge;
  final String initialHeight;
  final String initialWeight;
  final String initialBloodGroup;
  final bool isDarkMode;
  final Function(String, String)
      onProfileUpdated; // ഹോം സ്ക്രീൻ ഡാറ്റ സിങ്ക് ചെയ്യാൻ

  const ProfileScreen({
    super.key,
    required this.initialName,
    required this.initialGender,
    required this.initialAge,
    required this.initialHeight,
    required this.initialWeight,
    required this.initialBloodGroup,
    required this.isDarkMode,
    required this.onProfileUpdated,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _heightController;
  late TextEditingController _weightController;

  late String selectedGender;
  late String selectedBloodGroup;
  bool _pushNotificationsEnabled = true;

  // സാമ്പിൾ പ്രൊഫൈൽ ഇമേജ് (ഇത് ലോക്കൽ സ്റ്റോറേജ് അല്ലെങ്കിൽ ഗാലറി വഴി മാറ്റാവുന്നതാണ്)
  String profileImageUrl =
      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=200&auto=format&fit=crop';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _ageController = TextEditingController(text: widget.initialAge);
    _heightController = TextEditingController(text: widget.initialHeight);
    _weightController = TextEditingController(text: widget.initialWeight);
    selectedGender = widget.initialGender;
    selectedBloodGroup = widget.initialBloodGroup;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    widget.onProfileUpdated(_nameController.text.trim(), profileImageUrl);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully!')),
    );
  }

  InputDecoration _buildFieldDecoration({
    required String labelText,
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
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: borderColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(widget.isDarkMode);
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
          'User Profile & Settings',
          style: TextStyle(
              color: textColor, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------------------------------------------------
            // പ്രൊഫൈൽ പിക്ചർ സെക്ഷൻ
            // ---------------------------------------------------------
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(profileImageUrl),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // ഇവിടെ ഗാലറി തുറക്കാനുള്ള കോഡ് നൽകാം
                        setState(() {
                          // ഉദാഹരണത്തിനായി ഇമേജ് അപ്ഡേറ്റ് ചെയ്യുന്നു
                          profileImageUrl =
                              'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?q=80&w=200&auto=format&fit=crop';
                        });
                        widget.onProfileUpdated(
                            _nameController.text.trim(), profileImageUrl);
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Profile picture updated!')),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: widget.isDarkMode ? Colors.white : Colors.black,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          color: widget.isDarkMode ? Colors.black : Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ---------------------------------------------------------
            // പേഴ്സണൽ ഇൻഫർമേഷൻ എഡിറ്റിംഗ് സെക്ഷൻ
            // ---------------------------------------------------------
            Text(
              'Personal Information',
              style: TextStyle(
                  color: textColor, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _nameController,
              style: TextStyle(color: textColor),
              decoration: _buildFieldDecoration(
                labelText: 'Full Name',
                cardColor: cardColor,
                subTextColor: subTextColor,
                borderColor: borderColor,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: textColor),
                    decoration: _buildFieldDecoration(
                      labelText: 'Age',
                      cardColor: cardColor,
                      subTextColor: subTextColor,
                      borderColor: borderColor,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: textColor),
                    decoration: _buildFieldDecoration(
                      labelText: 'Height (cm)',
                      cardColor: cardColor,
                      subTextColor: subTextColor,
                      borderColor: borderColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: textColor),
                    decoration: _buildFieldDecoration(
                      labelText: 'Weight (kg)',
                      cardColor: cardColor,
                      subTextColor: subTextColor,
                      borderColor: borderColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.isDarkMode ? Colors.white : Colors.black,
                  foregroundColor: widget.isDarkMode ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: _saveProfile,
                child: const Text('Save Changes',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------------------------------------------------
            // അക്കൗണ്ട് സെറ്റിംഗ്സ് സെക്ഷൻ
            // ---------------------------------------------------------
            Text(
              'Account Settings',
              style: TextStyle(
                  color: textColor, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading:
                        Icon(Icons.notifications_outlined, color: subTextColor),
                    title: Text('Push Notifications',
                        style: TextStyle(color: textColor)),
                    trailing: Switch(
                      value: _pushNotificationsEnabled,
                      activeThumbColor:
                          widget.isDarkMode ? Colors.white : Colors.black,
                      onChanged: (val) {
                        setState(() {
                          _pushNotificationsEnabled = val;
                        });
                      },
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: Icon(Icons.lock_outline, color: subTextColor),
                    title: Text('Privacy & Security',
                        style: TextStyle(color: textColor)),
                    trailing: Icon(Icons.arrow_forward_ios,
                        color: subTextColor, size: 14),
                    onTap: () {},
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const Text('Log Out',
                        style: TextStyle(color: Colors.redAccent)),
                    onTap: () {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Logged out successfully')),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
