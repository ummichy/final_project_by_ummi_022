import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'edit_food_page.dart';

class AllFoodPage extends StatefulWidget {
  const AllFoodPage({super.key});

  @override
  State<AllFoodPage> createState() => _AllFoodPageState();
}

class _AllFoodPageState extends State<AllFoodPage> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> posts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    setState(() => isLoading = true);
    final response = await supabase
        .from('food_posts')
        .select()
        .order('created_at', ascending: false);
    posts = List<Map<String, dynamic>>.from(response);
    setState(() => isLoading = false);
  }

  Future<void> deletePost(String id) async {
    await supabase.from('food_posts').delete().eq('id', id);
    fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = supabase.auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text(
          "Food Listings",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : posts.isEmpty
              ? const Center(
                  child: Text(
                    "No food posts available",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                )
              : ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    final bool isOwner =
                        post['user_id'] == currentUser?.id;
                    final bool isBooked =
                        post['is_booked'] == true ||
                            post['is_booked'] == 't';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 22),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 30,
                            offset: const Offset(0, 14),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Title + Status
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    post['food_name'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                                _statusPill(isBooked),
                              ],
                            ),

                            const SizedBox(height: 16),

                            _metaRow(
                              icon: Icons.inventory_2_outlined,
                              label: "Quantity",
                              value: post['quantity'] ?? '-',
                            ),
                            _metaRow(
                              icon: Icons.place_outlined,
                              label: "Location",
                              value: post['location'] ?? '-',
                            ),

                            if (post['description'] != null &&
                                post['description']
                                    .toString()
                                    .isNotEmpty)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 14),
                                child: Text(
                                  post['description'],
                                  style: const TextStyle(
                                    fontSize: 14.8,
                                    height: 1.6,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),

                            if (isOwner)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 20),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.end,
                                  children: [
                                    _iconAction(
                                      icon: Icons.edit_outlined,
                                      color: Colors.orange,
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                EditFoodPage(
                                                    food: post),
                                          ),
                                        ).then(
                                            (_) => fetchPosts());
                                      },
                                    ),
                                    const SizedBox(width: 14),
                                    _iconAction(
                                      icon: Icons.delete_outline,
                                      color: Colors.red,
                                      onTap: () =>
                                          deletePost(post['id']),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  Widget _statusPill(bool booked) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: booked
            ? Colors.red.withOpacity(0.12)
            : Colors.green.withOpacity(0.12),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Text(
        booked ? "BOOKED" : "AVAILABLE",
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: booked ? Colors.red : Colors.green,
        ),
      ),
    );
  }

  Widget _metaRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Text(
            "$label:",
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconAction({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}
