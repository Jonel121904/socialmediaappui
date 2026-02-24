import 'package:flutter/material.dart';

// Entry point of the application
void main() {
  runApp(SocialMediaApp());
}

// Root widget of the app
class SocialMediaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Removes debug banner
      title: 'Social Media App', // App title
      theme: ThemeData(
        primarySwatch: Colors.blue, // Primary app color
      ),
      home: HomePage(), // First screen of the app
    );
  }
}

// Post model class (represents a single post)
class Post {
  final String username;     // Name of the user
  final String content;      // Text content of the post
  final String? imageUrl;    // Optional image URL
  bool isLiked;              // Like status

  Post({
    required this.username,
    required this.content,
    this.imageUrl,
    this.isLiked = false,    // Default value is not liked
  });
}

// Home page that displays list of posts
class HomePage extends StatelessWidget {

  // Sample post data
  final List<Post> posts = [
    Post(
      username: "Jonel Nazareno",
      content: "Having My first Bini card",
      imageUrl: "https://tse1.explicit.bing.net/th/id/OIP.ceF_Yp7EFzk8KgmXQVlAOgHaJ4?rs=1&pid=ImgDetMain&o=7&rm=3",
    ),
    Post(
      username: "LeBron James",
      content: "Watching a lil Tom Jerry before we head to school",
      imageUrl: "https://i.ytimg.com/vi/rnBQqJus4Yo/maxresdefault.jpg",
    ),
    Post(
      username: "Kobe Bryant",
      content: "CHAMPION.",
      imageUrl: "https://media.gettyimages.com/id/71552780/photo/kobe-bryant-of-the-los-angeles-lakers-poses-for-a-photo-after-winning-the-nba-championship-on.jpg?s=612x612&w=gi&k=20&c=wzhDW_J2LrgyQDyXyS0B8040M0vyJpkgZz_hUvNEzTI=",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SOCIAL MEDIA APP"), // App bar title
        centerTitle: true,          // Center the title
      ),

      // Scrollable list of posts
      body: ListView.builder(
        itemCount: posts.length, // Number of posts
        itemBuilder: (context, index) {
          return PostCard(post: posts[index]); // Build each post card
        },
      ),
    );
  }
}

// Widget that represents each individual post card
class PostCard extends StatefulWidget {
  final Post post; // Post data passed from HomePage

  PostCard({required this.post});

  @override
  _PostCardState createState() => _PostCardState();
}

// State class for PostCard (used for like functionality)
class _PostCardState extends State<PostCard> {

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Outer spacing
      elevation: 4, // Shadow depth
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Rounded corners
      ),
      child: Padding(
        padding: EdgeInsets.all(12), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // USER INFO SECTION
            Row(
              children: [
                CircleAvatar(
                  child: Icon(Icons.person), // Default profile icon
                ),
                SizedBox(width: 10), // Space between avatar and name
                Text(
                  widget.post.username, // Display username
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            // POST TEXT CONTENT
            Text(
              widget.post.content,
              style: TextStyle(fontSize: 15),
            ),

            SizedBox(height: 10),

            // POST IMAGE (only shown if imageUrl is not null)
            if (widget.post.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  widget.post.imageUrl!, // Load image from URL
                ),
              ),

            SizedBox(height: 10),

            Divider(), // Horizontal line separator

            // ACTION BUTTONS (Like, Comment, Share)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                // LIKE BUTTON (currently disabled)
                IconButton(
                  icon: Icon(
                    Icons.favorite_border,
                    color: Colors.grey,
                  ),
                  onPressed: null, // Disabled button
                ),

                // COMMENT ICON
                Icon(Icons.comment, color: Colors.grey),

                // SHARE ICON
                Icon(Icons.share, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}