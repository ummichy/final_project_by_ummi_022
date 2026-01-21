import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'edit_food_page.dart';

class FoodPostsPage extends StatefulWidget {
  const FoodPostsPage({super.key});

  @override
  State<FoodPostsPage> createState() => _FoodPostsPageState();
}

class _FoodPostsPageState extends State<FoodPostsPage> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> foodPosts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchFoodPosts();
  }

  Future<void> fetchFoodPosts() async {
    setState(() => isLoading = true);

    try {
      final response = await supabase
          .from('food_posts')
          .select()
          .order('created_at', ascending: false);

      foodPosts = List<Map<String, dynamic>>.from(response);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }

    setState(() => isLoading = false);
  }

  Future<void> deleteFood(String id) async {
    try {
      await supabase.from('food_posts').delete().eq('id', id);
      fetchFoodPosts();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Delete failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = supabase.auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Food Posts")),
      body: RefreshIndicator(
        onRefresh: fetchFoodPosts,
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : foodPosts.isEmpty
                ? const Center(child: Text("No Food Posts"))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: foodPosts.length,
                    itemBuilder: (context, index) {
                      final post = foodPosts[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(post['food_name'] ?? '',
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 6),
                              Text("Quantity: ${post['quantity']}"),
                              const SizedBox(height: 6),
                              Text("Location: ${post['location']}"),
                              const SizedBox(height: 6),
                              Text(post['description'] ?? ''),
                              const SizedBox(height: 6),
                              if (post['user_id'] == user?.id)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit,
                                          color: Colors.green),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  EditFoodPage(food: post)),
                                        ).then((_) => fetchFoodPosts());
                                      },
                                    ),
                                    IconButton(
                                      icon:
                                          const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => deleteFood(post['id']),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
