import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ManualGuideDialog extends StatelessWidget {
  final VoidCallback onClose;
  final VoidCallback onStartTest;
  final String language;

  const ManualGuideDialog({
    super.key,
    required this.onClose,
    required this.onStartTest,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    bool isRTL = language == 'urdu';

    // Data structure for the signs
    final List<Map<String, dynamic>> packagingSigns = [
      {'english': "DO NOT STACK", 'urdu': "اوپر نیچے نہ رکھیں (تہہ نہ لگائیں)", 'icon': FontAwesomeIcons.ban, 'color': Colors.black},
      {'english': "FRAGILE", 'urdu': "نازک سامان (ٹوٹنے والی چیز)", 'icon': FontAwesomeIcons.triangleExclamation, 'color': Colors.black},
      {'english': "THIS WAY UP", 'urdu': "یہ رخ اوپر رکھیں", 'icon': FontAwesomeIcons.arrowUp, 'color': Colors.black},
      {'english': "CLAMP HERE", 'urdu': "یہاں سے شکنجے سے پکڑیں", 'icon': FontAwesomeIcons.handPointRight, 'color': Colors.black},
      {'english': "KEEP DRY", 'urdu': "خشک رکھیں (نمی سے بچائیں)", 'icon': FontAwesomeIcons.tintSlash, 'color': Colors.black},
      {'english': "FLAMMABLE", 'urdu': "آتش گیر مادہ (آگ پکڑنے والی چیز)", 'icon': FontAwesomeIcons.fire, 'color': Colors.black},
      {'english': "STACKING LIMITATION", 'urdu': "اوپر نیچے رکھنے کی حد", 'icon': FontAwesomeIcons.layerGroup, 'color': Colors.black},
      {'english': "HANDLE WITH CARE", 'urdu': "احتیاط سے سنبھالیں", 'icon': FontAwesomeIcons.handHoldingHeart, 'color': Colors.black},
      {'english': "MAX STACK", 'urdu': "زیادہ سے زیادہ تعداد", 'icon': FontAwesomeIcons.cubes, 'color': Colors.black},
      {'english': "DO NOT USE CUTTER", 'urdu': "کٹر یا چھری کا استعمال نہ کریں", 'icon': FontAwesomeIcons.ban, 'color': const Color(0xFFE74C3C)},
      {'english': "USE THE TROLLEY", 'urdu': "ٹرالی کا استعمال کریں", 'icon': FontAwesomeIcons.dolly, 'color': Colors.black},
      {'english': "PET", 'urdu': "پی ای ٹی پلاسٹک", 'icon': FontAwesomeIcons.recycle, 'color': const Color(0xFF3498DB)},
      {'english': "HDPE", 'urdu': "ایچ ڈی پی ای پلاسٹک", 'icon': FontAwesomeIcons.box, 'color': const Color(0xFF2ECC71)},
      {'english': "PVC", 'urdu': "پی وی سی پلاسٹک", 'icon': FontAwesomeIcons.industry, 'color': const Color(0xFF9B59B6)},
      {'english': "KEEP FROM WATER", 'urdu': "پانی سے دور رکھیں", 'icon': FontAwesomeIcons.dropletSlash, 'color': const Color(0xFF2980B9)},
      {'english': "PROTECT FROM HEAT", 'urdu': "گرمی سے بچائیں", 'icon': FontAwesomeIcons.sun, 'color': const Color(0xFFE74C3C)},
      {'english': "STORE IN INDOOR", 'urdu': "اندرون خانہ رکھیں", 'icon': FontAwesomeIcons.warehouse, 'color': Colors.black},
      {'english': "USE PALLET", 'urdu': "پلیٹ استعمال کریں", 'icon': FontAwesomeIcons.pallet, 'color': Colors.black},
    ];

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Dialog(
        insetPadding: const EdgeInsets.all(15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.95,
          height: MediaQuery.of(context).size.height * 0.85,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          language == 'english' ? 'Packaging & Safety Signs Guide' : 'پیکنگ اور حفاظتی نشانات کی رہنمائی',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          language == 'english'
                              ? 'Study these signs before starting the test.'
                              : 'ٹیسٹ شروع کرنے سے پہلے ان نشانات کا مطالعہ کریں۔',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
                ],
              ),
              const Divider(),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Signs Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 2.2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: packagingSigns.length,
                        itemBuilder: (context, index) {
                          final sign = packagingSigns[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            child: Row(
                              children: [
                                FaIcon(sign['icon'], color: sign['color'], size: 24),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(sign['english'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                                      Text(sign['urdu'], style: const TextStyle(fontSize: 9), maxLines: 2, overflow: TextOverflow.ellipsis),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      // Visual Image Guide
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                              child: Image.asset(
                                'assets/manualguide.jpeg', // Make sure this is in your pubspec.yaml
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) => 
                                  const Padding(padding: EdgeInsets.all(20), child: Icon(Icons.image, size: 50, color: Colors.grey)),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(8),
                              color: Colors.grey.shade100,
                              width: double.infinity,
                              child: Text(
                                language == 'english' ? 'Visual reference for common signs' : 'عام نشانات کا بصری حوالہ',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Footer
              const Divider(),
              Column(
                children: [
                  Text(
                    language == 'english'
                        ? 'Memorize these signs. You may encounter questions about them in the test.'
                        : 'ان نشانات کو یاد کریں۔ ٹیسٹ میں آپ کو ان سے متعلق سوالات مل سکتے ہیں۔',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11, color: Colors.blueGrey),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: onStartTest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF27AE60),
                      minimumSize: const Size(double.infinity, 45),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      language == 'english' ? 'I Understand - Start Test' : 'میں سمجھ گیا - ٹیسٹ شروع کریں',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}