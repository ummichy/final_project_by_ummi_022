import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EditFoodPage extends StatefulWidget {
  final Map<String, dynamic> food;
  const EditFoodPage({super.key, required this.food});

  @override
  State<EditFoodPage> createState() => _EditFoodPageState();
}

class _EditFoodPageState extends State<EditFoodPage> {
  final supabase = Supabase.instance.client;

  late TextEditingController titleController;
  late TextEditingController quantityController;
  late TextEditingController locationController;
  late TextEditingController descriptionController;

  bool isLoading = false;

  final List<Color> buttonGradient = const [
    Color(0xFFFF8A65),
    Color(0xFFEF6C00),
  ];

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.food['food_name'] ?? '');
    quantityController =
        TextEditingController(text: widget.food['quantity']?.toString() ?? '');
    locationController =
        TextEditingController(text: widget.food['location'] ?? '');
    descriptionController =
        TextEditingController(text: widget.food['description'] ?? '');
  }

  Future<void> updateFood() async {
    setState(() => isLoading = true);
    try {
      await supabase.from('food_posts').update({
        'food_name': titleController.text.trim(),
        'quantity': quantityController.text.trim(),
        'location': locationController.text.trim(),
        'description': descriptionController.text.trim(),
      }).eq('id', widget.food['id']);

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error updating food: $e")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                color: Colors.black87, size: 18),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 22,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Edit Food Details",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Update food information carefully before saving.",
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 24),

                  _input(titleController, "Food Name", Icons.fastfood),
                  const SizedBox(height: 16),
                  _input(quantityController, "Quantity",
                      Icons.format_list_numbered),
                  const SizedBox(height: 16),
                  _input(locationController, "Location",
                      Icons.location_on_outlined),
                  const SizedBox(height: 16),
                  _input(descriptionController, "Description",
                      Icons.description_outlined,
                      maxLines: 4),
                  const SizedBox(height: 28),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: Opacity(
                      opacity: isLoading ? 0.7 : 1,
                      child: Material(
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: isLoading ? null : updateFood,
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient:
                                  LinearGradient(colors: buttonGradient),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: buttonGradient.last.withOpacity(0.45),
                                  blurRadius: 14,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Center(
                              child: isLoading
                                  ? const SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      "Update Food",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _input(TextEditingController controller, String label, IconData icon,
      {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey[700]),
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              BorderSide(color: buttonGradient.last, width: 2),
        ),
      ),
    );
  }
}
