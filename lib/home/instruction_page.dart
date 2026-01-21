// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// import '../auth/login_page.dart';
// import '../profile/edit_profile_page.dart';
// import 'add_food_page.dart';
// import 'booking_page.dart';
// import 'all_food_page.dart'; 

// class InstructionPage extends StatefulWidget {
//   const InstructionPage({super.key});

//   @override
//   State<InstructionPage> createState() => _InstructionPageState();
// }

// class _InstructionPageState extends State<InstructionPage> {
//   final supabase = Supabase.instance.client;

//   @override
//   Widget build(BuildContext context) {
//     final user = supabase.auth.currentUser;
//     final userName = user?.userMetadata?['name'] ?? 'MealBond User';
//     final userEmail = user?.email ?? '';

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6FA),
//       extendBodyBehindAppBar: true,

//       appBar: AppBar(
//         elevation: 0,
//         toolbarHeight: 60,
//         backgroundColor: Colors.transparent,
//         titleSpacing: 16,

//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: Container(
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.18),
//               shape: BoxShape.circle,
//               border: Border.all(color: Colors.white.withOpacity(0.2)),
//             ),
//             padding: const EdgeInsets.all(5),
//             child: const Icon(Icons.arrow_back_ios_new,
//                 color: Colors.white, size: 20),
//           ),
//         ),

//         title: Row(
//           children: const [
//             Icon(Icons.restaurant_menu_rounded, color: Colors.white, size: 26),
//             SizedBox(width: 10),
//             Text(
//               "MealBond",
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 letterSpacing: 1.3,
//                 color: Colors.white,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 16),
//             child: PopupMenuButton<String>(
//               offset: const Offset(0, 50),
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16)),
//               icon: Container(
//                 padding: const EdgeInsets.all(5),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.18),
//                   shape: BoxShape.circle,
//                   border: Border.all(color: Colors.white.withOpacity(0.2)),
//                 ),
//                 child: const Icon(Icons.person, color: Colors.white, size: 22),
//               ),
//               onSelected: (value) async {
//                 if (value == 'edit') {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (_) => const EditProfilePage()));
//                 } else if (value == 'logout') {
//                   await supabase.auth.signOut();
//                   Navigator.pushAndRemoveUntil(
//                       context,
//                       MaterialPageRoute(builder: (_) => const LoginPage()),
//                       (_) => false);
//                 }
//               },
//               itemBuilder: (_) => [
//                 PopupMenuItem(
//                   enabled: false,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(userName,
//                           style: const TextStyle(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 4),
//                       Text(userEmail,
//                           style: const TextStyle(
//                               fontSize: 12, color: Colors.black54)),
//                     ],
//                   ),
//                 ),
//                 const PopupMenuDivider(),
//                 const PopupMenuItem(
//                   value: 'edit',
//                   child: Row(
//                     children: [
//                       Icon(Icons.edit, size: 18),
//                       SizedBox(width: 10),
//                       Text("Edit Profile"),
//                     ],
//                   ),
//                 ),
//                 const PopupMenuItem(
//                   value: 'logout',
//                   child: Row(
//                     children: [
//                       Icon(Icons.logout, size: 18),
//                       SizedBox(width: 10),
//                       Text("Logout"),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//         flexibleSpace: ClipRect(
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.black.withOpacity(0.7),
//                     Colors.black.withOpacity(0.3),
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),

//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               const PremiumHeader(),
//               const SizedBox(height: 24),

//               Expanded(
//                 child: LayoutBuilder(
//                   builder: (context, constraints) {
//                     bool isWide = constraints.maxWidth >= 900;
//                     if (isWide) {
//                       return Row(
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           const Expanded(
//                             child: PremiumInstructionCard(
//                               imageUrl:
//                                   "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
//                               title: "Donate Surplus Food",
//                               subtitle: "Safe, ethical & responsible sharing",
//                               description:
//                                   "• Add surplus food with exact quantity and preparation time\n"
//                                   "• Ensure proper hygiene and sealed packaging\n"
//                                   "• Mention pickup window clearly\n"
//                                   "• Avoid expired or partially consumed food\n\n"
//                                   ,
//                               buttonText: "Add Food",
//                               primaryColor: Color(0xFFEF6C00),
//                               isDonation: true,
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           const Expanded(
//                             child: PremiumInstructionCard(
//                               imageUrl:
//                                   "https://images.unsplash.com/photo-1551218808-94e220e084d2",
//                               title: "Reserve Available Meals",
//                               subtitle: "Respect donors & reduce food waste",
//                               description:
//                                   "• Browse food details carefully before booking\n"
//                                   "• Reserve only what is required\n"
//                                   "• Arrive within the pickup time\n"
//                                   "• Cancel responsibly if unable to collect\n\n"
//                                  ,
//                               buttonText: "Book Food",
//                               primaryColor: Color(0xFF2E7D32),
//                               isDonation: false,
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           Expanded(
//                             child: PremiumInstructionCard(
//                               imageUrl:
//                                   "https://images.unsplash.com/photo-1627308595229-7830a5c91f9f",
//                               title: "All Food Posts",
//                               subtitle: "Browse all available meals",
//                               description:
//                                   "• View all food posts shared by donors\n"
//                                   "• See details like quantity, location, and description\n"
//                                   "• Only donors can edit or delete their own posts\n"
//                                   "• Everyone else can view and reserve available food",
//                               buttonText: "View All Food",
//                               primaryColor: Color(0xFF1976D2),
//                               isDonation: true,
//                               onTapOverride: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => const AllFoodPage()),
//                                 );
//                               },
//                             ),
//                           ),
//                         ],
//                       );
//                     } else {
//                       return Column(
//                         children: [
//                           const Expanded(
//                             child: PremiumInstructionCard(
//                               imageUrl:
//                                   "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
//                               title: "Donate Surplus Food",
//                               subtitle: "Safe, ethical & responsible sharing",
//                               description:
//                                   "• Add surplus food with exact quantity and preparation time\n"
//                                   "• Ensure proper hygiene and sealed packaging\n"
//                                   "• Mention pickup window clearly\n"
//                                   "• Avoid expired or partially consumed food\n\n"
//                                   "Following these steps ensures safety, trust, and dignity for recipients.",
//                               buttonText: "Add Food",
//                               primaryColor: Color(0xFFEF6C00),
//                               isDonation: true,
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           const Expanded(
//                             child: PremiumInstructionCard(
//                               imageUrl:
//                                   "https://images.unsplash.com/photo-1551218808-94e220e084d2",
//                               title: "Reserve Available Meals",
//                               subtitle: "Respect donors & reduce food waste",
//                               description:
//                                   "• Browse food details carefully before booking\n"
//                                   "• Reserve only what is required\n"
//                                   "• Arrive within the pickup time\n"
//                                   "• Cancel responsibly if unable to collect\n\n",
//                               buttonText: "Book Food",
//                               primaryColor: Color(0xFF2E7D32),
//                               isDonation: false,
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           Expanded(
//                             child: PremiumInstructionCard(
//                               imageUrl:
//                                   "https://images.unsplash.com/photo-1627308595229-7830a5c91f9f",
//                               title: "All Food Posts",
//                               subtitle: "Browse all available meals",
//                               description:
//                                   "• View all food posts shared by donors\n"
//                                   "• See details like quantity, location, and description\n"
//                                   "• Only donors can edit or delete their own posts\n"
//                                   "• Everyone else can view and reserve available food",
//                               buttonText: "View All Food",
//                               primaryColor: Color(0xFF1976D2),
//                               isDonation: true,
//                               onTapOverride: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => const AllFoodPage()),
//                                 );
//                               },
//                             ),
//                           ),
//                         ],
//                       );
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class PremiumHeader extends StatelessWidget {
//   const PremiumHeader({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "How MealBond Works",
//           style: TextStyle(
//             fontSize: 32,
//             fontWeight: FontWeight.w900,
//             color: Colors.black87,
//             height: 1.2,
//             letterSpacing: 0.4,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           width: 140,
//           height: 4,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Color(0xFFEF6C00), Color(0xFF2E7D32)],
//             ),
//             borderRadius: BorderRadius.circular(3),
//           ),
//         ),
//         const SizedBox(height: 16),
//         const Text(
//           "MealBond connects donors and recipients through responsible food sharing. "
//           "Every donation and booking follows clear guidelines to ensure safety, transparency, "
//           "and respect for the community.",
//           style: TextStyle(
//             fontSize: 16,
//             color: Colors.black54,
//             height: 1.55,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class PremiumInstructionCard extends StatelessWidget {
//   final String imageUrl;
//   final String title;
//   final String subtitle;
//   final String description;
//   final String buttonText;
//   final Color primaryColor;
//   final bool isDonation;
//   final VoidCallback? onTapOverride;

//   const PremiumInstructionCard({
//     super.key,
//     required this.imageUrl,
//     required this.title,
//     required this.subtitle,
//     required this.description,
//     required this.buttonText,
//     required this.primaryColor,
//     required this.isDonation,
//     this.onTapOverride,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 0),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 20,
//             offset: const Offset(0, 14),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(24),
//               bottomLeft: Radius.circular(24),
//             ),
//             child: Image.network(
//               imageUrl,
//               width: 140,
//               height: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(title,
//                           style: const TextStyle(
//                               fontSize: 20, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 6),
//                       Text(subtitle,
//                           style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600,
//                               color: primaryColor)),
//                       const SizedBox(height: 12),
//                       Text(
//                         description,
//                         style: const TextStyle(
//                             fontSize: 14, color: Colors.black54, height: 1.55),
//                       ),
//                     ],
//                   ),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: _PremiumButton(
//                       text: buttonText,
//                       color: primaryColor,
//                       icon: isDonation
//                           ? Icons.add_circle_outline
//                           : Icons.shopping_bag_outlined,
//                       onTap: onTapOverride ??
//                           () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => isDonation
//                                     ? const AddFoodPage()
//                                     : const BookingPage(),
//                               ),
//                             );
//                           },
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PremiumButton extends StatelessWidget {
//   final String text;
//   final Color color;
//   final IconData icon;
//   final VoidCallback onTap;

//   const _PremiumButton({
//     required this.text,
//     required this.color,
//     required this.icon,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: [color, color.withOpacity(0.85)]),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.4),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(20),
//           onTap: onTap,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(icon, color: Colors.white, size: 18),
//                 const SizedBox(width: 10),
//                 Text(
//                   text,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 0.4),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../auth/login_page.dart';
import '../profile/edit_profile_page.dart';
import 'add_food_page.dart';
import 'booking_page.dart';
import 'all_food_page.dart';

class InstructionPage extends StatefulWidget {
  const InstructionPage({super.key});

  @override
  State<InstructionPage> createState() => _InstructionPageState();
}

class _InstructionPageState extends State<InstructionPage> {
  final supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    final user = supabase.auth.currentUser;
    final userName = user?.userMetadata?['name'] ?? 'MealBond User';
    final userEmail = user?.email ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          "MealBond",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.person, color: Colors.white),
            onSelected: (value) async {
              if (value == 'edit') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EditProfilePage()),
                );
              } else if (value == 'logout') {
                await supabase.auth.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (_) => false,
                );
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userName,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(userEmail,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'edit', child: Text("Edit Profile")),
              const PopupMenuItem(value: 'logout', child: Text("Logout")),
            ],
          )
        ],
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(color: Colors.black.withOpacity(0.35)),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const PremiumHeader(),
              const SizedBox(height: 24),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final bool isWide = constraints.maxWidth >= 900;
                    return isWide
                        ? Row(
                            children: [
                              const Expanded(
                                child: PremiumInstructionCard(
                                  imageUrl:
                                      "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
                                  title: "Donate Surplus Food",
                                  subtitle: "Safe & Responsible Sharing",
                                  description:
                                      "• Add correct quantity\n• Hygienic packaging\n• Clear pickup time",
                                  buttonText: "Add Food",
                                  primaryColor: Color(0xFFEF6C00),
                                  isDonation: true,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: PremiumInstructionCard(
                                  imageUrl:
                                      "https://images.unsplash.com/photo-1551218808-94e220e084d2",
                                  title: "Reserve Meals",
                                  subtitle: "Reduce Food Waste",
                                  description:
                                      "• Book only needed food\n• Respect pickup time",
                                  buttonText: "Book Food",
                                  primaryColor: Color(0xFF2E7D32),
                                  isDonation: false,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: PremiumInstructionCard(
                                  imageUrl:
                                      "https://images.unsplash.com/photo-1627308595229-7830a5c91f9f",
                                  title: "All Food Posts",
                                  subtitle: "Browse Everything",
                                  description:
                                      "• View all posts\n• Only donors can edit",
                                  buttonText: "View All",
                                  primaryColor: const Color(0xFF1976D2),
                                  isDonation: true,
                                  onTapOverride: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const AllFoodPage(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          )
                        : ListView(
                            children: [
                              const PremiumInstructionCard(
                                imageUrl:
                                    "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
                                title: "Donate Surplus Food",
                                subtitle: "Safe & Responsible Sharing",
                                description:
                                    "• Add correct quantity\n• Hygienic packaging\n• Clear pickup time",
                                buttonText: "Add Food",
                                primaryColor: Color(0xFFEF6C00),
                                isDonation: true,
                              ),
                              const SizedBox(height: 16),
                              const PremiumInstructionCard(
                                imageUrl:
                                    "https://images.unsplash.com/photo-1551218808-94e220e084d2",
                                title: "Reserve Meals",
                                subtitle: "Reduce Food Waste",
                                description:
                                    "• Book only needed food\n• Respect pickup time",
                                buttonText: "Book Food",
                                primaryColor: Color(0xFF2E7D32),
                                isDonation: false,
                              ),
                              const SizedBox(height: 16),
                              PremiumInstructionCard(
                                imageUrl:
                                    "https://images.unsplash.com/photo-1627308595229-7830a5c91f9f",
                                title: "All Food Posts",
                                subtitle: "Browse Everything",
                                description:
                                    "• View all posts\n• Only donors can edit",
                                buttonText: "View All",
                                primaryColor: const Color(0xFF1976D2),
                                isDonation: true,
                                onTapOverride: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const AllFoodPage(),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PremiumHeader extends StatelessWidget {
  const PremiumHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "How MealBond Works",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          "Responsible food sharing between donors and recipients.",
          style: TextStyle(color: Colors.black54),
        ),
      ],
    );
  }
}

class PremiumInstructionCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String description;
  final String buttonText;
  final Color primaryColor;
  final bool isDonation;
  final VoidCallback? onTapOverride;

  const PremiumInstructionCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.buttonText,
    required this.primaryColor,
    required this.isDonation,
    this.onTapOverride,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final bool isMobile = c.maxWidth < 600;
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 15, offset: Offset(0, 8)),
          ],
        ),
        child: isMobile
            ? Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(24)),
                    child: Image.network(
                      imageUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  _content(context),
                ],
              )
            : Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        bottomLeft: Radius.circular(24)),
                    child: Image.network(
                      imageUrl,
                      width: 140,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(child: _content(context)),
                ],
              ),
      );
    });
  }

  Widget _content(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(subtitle,
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: primaryColor)),
          const SizedBox(height: 10),
          Text(description,
              style: const TextStyle(color: Colors.black54, height: 1.4)),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: _PremiumButton(
              text: buttonText,
              color: primaryColor,
              icon: isDonation
                  ? Icons.add_circle_outline
                  : Icons.shopping_bag_outlined,
              onTap: onTapOverride ??
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => isDonation
                            ? const AddFoodPage()
                            : const BookingPage(),
                      ),
                    );
                  },
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumButton extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _PremiumButton({
    required this.text,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.85)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Text(text,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
