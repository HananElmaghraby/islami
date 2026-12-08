import 'package:flutter/material.dart';
import '../../thems/app_color.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  final List<Map<String, String>> radioData = const [
    {
      'title': 'Radio Ibrahim Al-Akdar',
      'image': 'assets/images/radio/radio1.png',
    },
    {
      'title': 'Radio Al-Qaria Yassen',
      'image': 'assets/images/radio/radio1.png',
    },
    {
      'title': 'Radio Ahmed Al-trabulsi',
      'image': 'assets/images/radio/radio1.png',
    },
    {
      'title': 'Radio Addokali Mohammad Alalim',
      'image': 'assets/images/radio/radio1.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.textPrimary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      child: const Text(
                        'Radio',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      child: const Text(
                        'Reciters',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // List of Radios
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: radioData.length,
                itemBuilder: (context, index) {
                  final item = radioData[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.textPrimary,
                    ),
                    child: Stack(
                      children: [
                        // Bottom image only
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(20),
                            ),
                            child: Image.asset(
                              item['image']!,
                              fit: BoxFit.fitWidth,
                              width: double.infinity,
                              height: 50,
                              alignment: Alignment.bottomCenter,
                            ),
                          ),
                        ),

                        // Foreground content
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Title centered at top
                              Text(
                                item['title']!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const Spacer(),

                              // Icons in a row
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.play_circle,
                                    color: Colors.black,
                                    size: 32,
                                  ),
                                  SizedBox(width: 16),
                                  Icon(
                                    Icons.volume_off,
                                    color: Colors.black,
                                    size: 24,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
