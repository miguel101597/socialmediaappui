import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Umamiverse',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const SocialHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SocialHomePage extends StatefulWidget {
  const SocialHomePage({super.key});

  @override
  State<SocialHomePage> createState() => _SocialHomePageState();
}

class _SocialHomePageState extends State<SocialHomePage> {
  final int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const FeedPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // Walang gagawin
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Likes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
      ),
    );
  }
}


class FriendStory {
  final String username;
  final String avatarUrl;

  const FriendStory({required this.username, required this.avatarUrl});
}


class FeedPage extends StatelessWidget {
  const FeedPage({super.key});


  final List<FriendStory> friendStories = const [
    FriendStory(username: 'Flavor_Kim', avatarUrl: 'https://c8.alamy.com/comp/2GWEXG2/female-chef-avatar-cook-woman-working-restaurant-services-profile-user-person-people-icon-vector-illustration-2GWEXG2.jpg'),
    FriendStory(username: 'SavorSpector', avatarUrl: 'https://thumbs.dreamstime.com/b/girl-child-eating-fast-food-cartoon-avatar-girl-eating-fast-food-avatar-418086427.jpg'),
    FriendStory(username: 'gourmetGuardian', avatarUrl: 'https://www.shutterstock.com/image-vector/man-eating-burger-avatar-modern-260nw-1729214581.jpg'),
    FriendStory(username: 'soul_chef', avatarUrl: 'https://www.shutterstock.com/image-vector/chef-avatar-white-shirt-hat-600nw-2173450017.jpg'),
    FriendStory(username: 'Food_Enthusiast', avatarUrl: 'https://i.pinimg.com/474x/9d/3f/f8/9d3ff863f3e39a780da3190859dc2cfb.jpg'),
    FriendStory(username: 'sweet_tooth', avatarUrl: 'https://img.freepik.com/free-vector/cute-chef-girl-smiling-uniform-welcoming-inviting-his-guests-cartoon-art-illustration_56104-578.jpg?semt=ais_hybrid&w=740&q=80'),
    FriendStory(username: 'flavor_FINDER', avatarUrl: 'https://avatarfiles.alphacoders.com/373/thumb-1920-373779.png'),
  ];


  Widget _buildFriendStories() {
    return Container(
      height: 110,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!, width: 1.0),
        ),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: friendStories.length,
        itemBuilder: (context, index) {
          final story = friendStories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage(story.avatarUrl),
                ),
                const SizedBox(height: 6.0),
                Text(
                  story.username,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Umamiverse',
          style: GoogleFonts.lobsterTwo(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        leading: const Icon(Icons.restaurant_menu),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () {
              // Walang gagawin
            },
          ),
        ],
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 1.0,
      ),
      body: ListView(
        children: [
          _buildFriendStories(),


          const PostCard(
            author: 'gourmetGuardian',
            avatarUrl: 'https://www.shutterstock.com/image-vector/man-eating-burger-avatar-modern-260nw-1729214581.jpg',
            postImageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?q=80&w=1981&auto=format&fit=crop',
            caption: 'Homemade pizza night! Nothing beats a classic Margherita. 🍕 #PizzaLover #Homemade',
          ),
          const PostCard(
            author: 'SavorSpector',
            avatarUrl: 'https://thumbs.dreamstime.com/b/girl-child-eating-fast-food-cartoon-avatar-girl-eating-fast-food-avatar-418086427.jpg',
            collaborators: [
              Collaborator(
                  username: 'Flavor_Kim',
                  avatarUrl: 'https://c8.alamy.com/comp/2GWEXG2/female-chef-avatar-cook-woman-working-restaurant-services-profile-user-person-people-icon-vector-illustration-2GWEXG2.jpg')
            ],
            postImageUrl: 'https://www.sidechef.com/recipe/9036e155-de64-4e3d-b097-f3845b04c3a1.jpg',
            caption: 'The ultimate dessert collaboration! This triple-decker pancake stack was divine. 🥞🍓',
          ),
          const PostCard(
            author: 'soul_chef',
            avatarUrl: 'https://www.shutterstock.com/image-vector/chef-avatar-white-shirt-hat-600nw-2173450017.jpg',
            postImageUrl: 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?q=80&w=1980&auto=format&fit=crop',
            caption: 'Starting the day right with these fluffy pancakes. Good morning! ☀️',
          ),
        ],
      ),
    );
  }
}


class Collaborator {
  final String username;
  final String avatarUrl;

  const Collaborator({required this.username, required this.avatarUrl});
}


// --- Pinalitan mula sa StatefulWidget para maging StatelessWidget ---
class PostCard extends StatelessWidget {
  final String author;
  final String avatarUrl;
  final String postImageUrl;
  final String caption;
  final List<Collaborator>? collaborators;

  const PostCard({
    super.key,
    required this.author,
    required this.avatarUrl,
    required this.postImageUrl,
    required this.caption,
    this.collaborators,
  });

  @override
  Widget build(BuildContext context) {
    final bool isCollab = collaborators != null && collaborators!.isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(avatarUrl),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isCollab)
                        Text.rich(
                          TextSpan(
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            children: [
                              TextSpan(text: author),
                              const TextSpan(text: ' and '),
                              TextSpan(text: collaborators!.first.username),
                              if (collaborators!.length > 1)
                                TextSpan(text: ' + ${collaborators!.length - 1} others'),
                            ],
                          ),
                          overflow: TextOverflow.ellipsis,
                        )
                      else
                        Text(author, style: const TextStyle(fontWeight: FontWeight.bold)),
                      if (isCollab)
                        Text(
                          'Collab Post',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {
                    // Walang gagawin
                  },
                ),
              ],
            ),
          ),

          // Inalis ang onDoubleTap sa GestureDetector
          GestureDetector(
            child: Image.network(
              postImageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 400,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 400,
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
            child: Row(
              children: [
                // Inalis ang function sa heart button
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {
                    // Walang gagawin
                  },
                ),
                IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: () {
                  // Walang gagawin
                }),
                const Spacer(),
                if (isCollab)
                  SizedBox(
                    width: (collaborators!.length * 20.0) + 24.0,
                    height: 28,
                    child: Stack(
                      children: List.generate(
                        collaborators!.length > 3 ? 3 : collaborators!.length,
                            (index) {
                          return Positioned(
                            left: index * 20.0,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundImage: NetworkImage(collaborators![index].avatarUrl),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {
                  // Walang gagawin
                }),
              ],
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '$author ', style: const TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: caption),
                ],
              ),
            ),
          ),


          Padding(
            padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
            child: InkWell(
              onTap: () {
                // Walang gagawin
              },
              child: Text(
                'View all 12 comments',
                style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const Divider(height: 1),
        ],
      ),
    );
  }
}