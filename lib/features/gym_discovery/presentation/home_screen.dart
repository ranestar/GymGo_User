import 'package:flutter/material.dart';
import 'dart:math';
import 'gym_detail_page.dart';
import 'discover_screen.dart';
import '../../subscriptions/presentation/pass_purchase_screen.dart';
import 'profile_screen.dart'; // പ്രൊഫൈൽ പേജ് ഇമ്പോർട്ട് ചെയ്തിരിക്കുന്നു

class HomeScreen extends StatefulWidget {
  final String? userName;
  const HomeScreen({super.key, this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String currentHeaderImage;
  bool isDarkMode = true;
  String currentSelectedLocation = 'Mumbai H.W.';

  // പ്രൊഫൈൽ ഡാറ്റ സ്റ്റേറ്റുകൾ
  late String currentUserName;
  String currentUserProfileImage =
      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=200&auto=format&fit=crop';

  final List<String> gymHeaderImages = [
    'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1000&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=1000&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=1000&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1571902943202-507ec2618e8f?q=80&w=1000&auto=format&fit=crop',
  ];

  @override
  void initState() {
    super.initState();
    currentUserName = widget.userName ?? 'Rahul S.';
    final random = Random();
    currentHeaderImage =
        gymHeaderImages[random.nextInt(gymHeaderImages.length)];
  }

  // ലൊക്കേഷൻ മാറ്റുന്നതിനുള്ള ഡയലോഗ്
  void _showLocationPickerModal() {
    final TextEditingController locationController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
          title: Text(
            'Select Your Location',
            style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black87,
                fontSize: 16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    currentSelectedLocation = 'Andheri West, Mumbai';
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Current location fetched successfully!')),
                  );
                },
                icon: const Icon(Icons.my_location, size: 16),
                label: const Text('Use Current Location'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDarkMode ? Colors.white : Colors.black,
                  minimumSize: const Size(double.infinity, 40),
                ),
              ),
              const SizedBox(height: 16),
              const Text('OR SEARCH AREA',
                  style: TextStyle(color: Colors.grey, fontSize: 11)),
              const SizedBox(height: 8),
              TextField(
                controller: locationController,
                style:
                    TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  hintText: 'e.g. Bandra, Powai, Andheri',
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: isDarkMode ? Colors.black : Colors.grey[200],
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDarkMode ? Colors.white : Colors.black,
                    foregroundColor: isDarkMode ? Colors.black : Colors.white,
                  ),
                  onPressed: () {
                    if (locationController.text.isNotEmpty) {
                      setState(() {
                        currentSelectedLocation = locationController.text;
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Apply Location'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // AI വർക്ക്ഔട്ട് പ്ലാൻ & ട്രെയിനിംഗ് അസിസ്റ്റന്റ് ഡയലോഗ്
  void _showWorkoutAssistantModal() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
          title: Text(
            'AI Workout & Training Assistant',
            style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Future AI integration will provide customized hybrid workout routines, recovery schedules, and fitness tracking right here to match your travel and work lifestyle.',
            style: TextStyle(
                color: isDarkMode ? Colors.white70 : Colors.black54,
                fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got it',
                  style: TextStyle(color: Colors.blueAccent)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final topPadding = mediaQuery.padding.top;

    final bgColor =
        isDarkMode ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
    final cardColor =
        isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F5F5);
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final subTextColor = isDarkMode ? Colors.white70 : Colors.black54;
    final containerBorderColor = isDarkMode ? Colors.white12 : Colors.black12;

    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: mediaQuery.size.height * 0.32,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      currentHeaderImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.7),
                            Colors.black.withValues(alpha: 0.4),
                            bgColor,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: topPadding + 10,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                // ടോപ്പ് ലെഫ്റ്റ് പ്രൊഫൈൽ ഫോട്ടോ (ഇതിൽ തൊട്ടാൽ പ്രൊഫൈൽ പേജിലേക്ക് പോകും)
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProfileScreen(
                                          initialName: currentUserName,
                                          initialGender: 'Male',
                                          initialAge: '25',
                                          initialHeight: '175',
                                          initialWeight: '70',
                                          initialBloodGroup: 'O+',
                                          isDarkMode: isDarkMode,
                                          onProfileUpdated:
                                              (newName, newImage) {
                                            setState(() {
                                              currentUserName = newName;
                                              currentUserProfileImage =
                                                  newImage;
                                            });
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  child: CircleAvatar(
                                    radius: 22,
                                    backgroundImage:
                                        NetworkImage(currentUserProfileImage),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      currentUserName,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: _showLocationPickerModal,
                                      child: Row(
                                        children: [
                                          const Icon(Icons.location_on,
                                              color: Colors.greenAccent,
                                              size: 12),
                                          const SizedBox(width: 2),
                                          Text(
                                            'Ready to train? | $currentSelectedLocation',
                                            style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 11,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                          const SizedBox(width: 2),
                                          const Icon(Icons.arrow_drop_down,
                                              color: Colors.white70, size: 14),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            // നോട്ടിഫിക്കേഷനും തീം മാറ്റാനുള്ള ബട്ടണുകളും
                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(right: 6),
                                  decoration: const BoxDecoration(
                                    color: Colors.black45,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.notifications_none,
                                        color: Colors.white, size: 20),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content:
                                                Text('No new notifications')),
                                      );
                                    },
                                  ),
                                ),
                                Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.black45,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      isDarkMode
                                          ? Icons.wb_sunny
                                          : Icons.nightlight_round,
                                      color: Colors.amber,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        isDarkMode = !isDarkMode;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),
                        Text(
                          'Hello ${currentUserName.split(' ')[0]}!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PassPurchaseScreen(isDarkMode: isDarkMode),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: containerBorderColor),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('My Credits',
                                  style: TextStyle(
                                      color: subTextColor, fontSize: 12)),
                              const SizedBox(height: 4),
                              Text('280',
                                  style: TextStyle(
                                      color: textColor,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold)),
                              const Text('Never Expires (Unlimited)',
                                  style: TextStyle(
                                      color: Colors.greenAccent, fontSize: 11)),
                            ],
                          ),
                          Container(
                              height: 40,
                              width: 1,
                              color: containerBorderColor),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Subscription Plan',
                                  style: TextStyle(
                                      color: subTextColor, fontSize: 12)),
                              const SizedBox(height: 4),
                              Text('Monthly Pass',
                                  style: TextStyle(
                                      color: textColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Icon(Icons.arrow_forward_ios,
                              color: subTextColor, size: 16),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Gyms in $currentSelectedLocation',
                          style: TextStyle(
                              color: textColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      TextButton(
                        onPressed: _showLocationPickerModal,
                        child: const Text('Change',
                            style: TextStyle(color: Colors.blueAccent)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 210,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildGymCard(
                          context: context,
                          name: 'Urban Fitness ($currentSelectedLocation)',
                          price: '₹120/Visit',
                          details: 'AC, Shower, Premium Equipment',
                          rating: '4.5',
                          mapImageUrl:
                              'https://tile.openstreetmap.org/15/23382/14795.png',
                          gymImageUrl:
                              'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300&auto=format&fit=crop',
                          cardColor: cardColor,
                          textColor: textColor,
                          subTextColor: subTextColor,
                        ),
                        const SizedBox(width: 12),
                        _buildGymCard(
                          context: context,
                          name: 'FitLife Gym ($currentSelectedLocation)',
                          price: '₹150/Visit',
                          details: 'AC, Cardio Zone, CrossFit',
                          rating: '4.3',
                          mapImageUrl:
                              'https://tile.openstreetmap.org/15/23382/14796.png',
                          gymImageUrl:
                              'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=300&auto=format&fit=crop',
                          cardColor: cardColor,
                          textColor: textColor,
                          subTextColor: subTextColor,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: containerBorderColor),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.location_on_outlined, color: subTextColor),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  'Your Hybrid Network ($currentSelectedLocation)',
                                  style: TextStyle(
                                      color: textColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13)),
                              Text('Partner gyms available in this region',
                                  style: TextStyle(
                                      color: subTextColor, fontSize: 11)),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios,
                            color: subTextColor, size: 14),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: containerBorderColor),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.check_circle,
                                      color: Colors.greenAccent, size: 14),
                                  SizedBox(width: 4),
                                  Text('Secure & Verified',
                                      style: TextStyle(
                                          color: Colors.greenAccent,
                                          fontSize: 11)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      isDarkMode ? Colors.white : Colors.black,
                                  foregroundColor:
                                      isDarkMode ? Colors.black : Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                                child: const Text('Check-In',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.network(
                            'https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=HybridGymCheckIn',
                            height: 50,
                            width: 50,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: bgColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: isDarkMode ? Colors.white : Colors.black,
        unselectedItemColor: subTextColor,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            // Discover ടാബ്
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DiscoverScreen(isDarkMode: isDarkMode),
              ),
            );
          } else if (index == 2) {
            // Workout Plan (AI Assistant) - ഏറ്റവും നടുവിൽ
            _showWorkoutAssistantModal();
          } else if (index == 3) {
            // Passes ടാബ്
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    PassPurchaseScreen(isDarkMode: isDarkMode),
              ),
            );
          } else if (index == 4) {
            // Profile - ഏറ്റവും വലതുവശത്ത് (പ്രൊഫൈൽ പേജിലേക്ക് പോകും)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(
                  initialName: currentUserName,
                  initialGender: 'Male',
                  initialAge: '25',
                  initialHeight: '175',
                  initialWeight: '70',
                  initialBloodGroup: 'O+',
                  isDarkMode: isDarkMode,
                  onProfileUpdated: (newName, newImage) {
                    setState(() {
                      currentUserName = newName;
                      currentUserProfileImage = newImage;
                    });
                  },
                ),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Discover'),
          BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center), label: 'Workout Plan'),
          BottomNavigationBarItem(
              icon: Icon(Icons.confirmation_number), label: 'Passes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildGymCard({
    required BuildContext context,
    required String name,
    required String price,
    required String details,
    required String rating,
    required String mapImageUrl,
    required String gymImageUrl,
    required Color cardColor,
    required Color textColor,
    required Color subTextColor,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GymDetailPage(
              gymName: name,
              gymPrice: price,
              gymDetails: details,
              gymRating: rating,
              gymImageUrl: gymImageUrl,
              isDarkMode: isDarkMode,
            ),
          ),
        );
      },
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: subTextColor.withValues(alpha: 0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 90,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.network(mapImageUrl, fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(gymImageUrl,
                          height: 40, width: 40, fit: BoxFit.cover),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$price | $details',
                    style: TextStyle(color: subTextColor, fontSize: 10),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 12),
                      const SizedBox(width: 4),
                      Text(rating,
                          style: TextStyle(color: textColor, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
