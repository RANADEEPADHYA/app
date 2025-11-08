import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'dart:math';
import 'package:intl/intl.dart';
import 'package:mental_app/appScreens/profile_screen.dart';
import 'package:mental_app/appScreens/progress_screen.dart';
import 'package:mental_app/appScreens/search_screen.dart';
import 'package:mental_app/appScreens/setting_screen.dart';
import 'package:mental_app/widget/custom_scaffold_home.dart';
import 'category_details_screen.dart';
import 'category_screen.dart';
import 'consultants_profile_screen.dart';
import 'consultants_screen.dart';
import 'exercise_screen.dart';
import 'mood_screen.dart';
import 'mood_tracker_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String dailyQuote;
  final ScrollController _featureScrollController = ScrollController();

  // List of quotes to rotate daily
  List<String> quotes = [
    "Your health is your wealth. – Mahatma Gandhi",
    "The best way to get started is to quit talking and begin doing. – Walt Disney",
    "Believe you can and you're halfway there. – Theodore Roosevelt",
    "Happiness depends upon ourselves. – Aristotle",
    "Do what you can, with what you have, where you are. – Theodore Roosevelt",
    "Turn your wounds into wisdom. – Oprah Winfrey",
    "Act as if what you do makes a difference. It does. – William James",
    "Keep your face always toward the sunshine. – Walt Whitman",
    "Success is not final, failure is not fatal: it is the courage to continue that counts. – Winston Churchill",
    "The future depends on what you do today. – Mahatma Gandhi",
    "In the middle of every difficulty lies opportunity. – Albert Einstein",
    "Don’t watch the clock; do what it does. Keep going. – Sam Levenson",
    "You miss 100% of the shots you don’t take. – Wayne Gretzky",
    "Everything you can imagine is real. – Pablo Picasso",
    "Dream big and dare to fail. – Norman Vaughan",
    "It always seems impossible until it’s done. – Nelson Mandela",
    "Quality is not an act, it is a habit. – Aristotle",
    "Start where you are. Use what you have. Do what you can. – Arthur Ashe",
    "The secret of getting ahead is getting started. – Mark Twain",
    "Doubt kills more dreams than failure ever will. – Suzy Kassem",
    "Don’t let yesterday take up too much of today. – Will Rogers",
    "If you want to fly, give up everything that weighs you down. – Buddha",
    "Failure is simply the opportunity to begin again, this time more intelligently. – Henry Ford",
    "Great things never come from comfort zones. – Unknown",
    "Push yourself, because no one else is going to do it for you. – Unknown",
    "The harder you work for something, the greater you’ll feel when you achieve it. – Unknown",
    "Small steps every day lead to big results. – Unknown",
    "If you get tired, learn to rest, not to quit. – Banksy",
    "Discipline is the bridge between goals and accomplishment. – Jim Rohn",
    "You are never too old to set another goal or to dream a new dream. – C.S. Lewis",
    "The only limit to our realization of tomorrow is our doubts of today. – Franklin D. Roosevelt",
  ];

  @override
  void initState() {
    _featureScrollController.dispose();
    super.initState();
    dailyQuote = _getQuoteForToday();
  }

  // Generate a consistent quote per day
  String _getQuoteForToday() {
    final now = DateTime.now();
    final day = now.day;
    final month = now.month;
    final seed = day + (month * 31); // unique seed per day/month
    final random = Random(seed);
    return quotes[random.nextInt(quotes.length)];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldHome(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Lottie.asset(
                'assets/lottie/Zen Blue Lotus Flower.json',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40.0),
                    topRight: Radius.circular(40.0),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 30),
                      _buildGreetingCard(),
                      const SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          "Features",
                          style: const TextStyle(
                            fontSize: 35.0,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildFeatureSection(context),
                      const SizedBox(height: 20),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //  Greeting Card with Daily Quote
  Widget _buildGreetingCard() {
    // 🕒 Keep time updated every second
    return StreamBuilder<DateTime>(
      stream: Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now()),
      builder: (context, snapshot) {
        final now = snapshot.data ?? DateTime.now();
        final formattedDate = DateFormat('EEEE, dd MMMM yyyy').format(now);
        final formattedTime = DateFormat('hh:mm a').format(now); // e.g., 08:45 PM

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue.shade900,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date + Time Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, color: Colors.white, size: 24),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            formattedDate,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700
                            ),
                          ),
                          Text(
                            formattedTime,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Icon(Icons.notifications_active, color: Colors.white),
                ],
              ),

              const SizedBox(height: 16),

              // Profile Row
              Row(
                children: const [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/images/avatar.png'),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Hi, Martina",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Status Row
              Row(
                children: const [
                  Icon(Icons.favorite, color: Colors.pinkAccent, size: 25),
                  SizedBox(width: 4),
                  Text("100%", style: TextStyle(color: Colors.white, fontSize: 18)),
                  SizedBox(width: 16),
                  Icon(Icons.emoji_emotions, color: Colors.yellowAccent, size: 25),
                  SizedBox(width: 4),
                  Text("Happy", style: TextStyle(color: Colors.white, fontSize: 18)),
                  SizedBox(width: 16),
                  Icon(Icons.local_fire_department, color: Colors.orangeAccent, size: 25),
                  SizedBox(width: 4),
                  Text("Pro", style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
              const SizedBox(height: 16),

              // Quote Box
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Quote for today",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dailyQuote,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  //  Features section
  Widget _buildFeatureSection(BuildContext context) {
    final features = [
      // Daily & Emotional
      {"icon": Icons.emoji_emotions, "title": "Mood", "color": Colors.orangeAccent.shade400},
      {"icon": Icons.favorite, "title": "Mood Tracker", "color": Colors.pinkAccent.shade400},

      // Wellness & Activities
      {"icon": Icons.fitness_center, "title": "Exercises", "color": Colors.blueAccent.shade400},

      // Learning & Exploration
      {"icon": Icons.menu_book, "title": "Categories", "color": Colors.deepOrange.shade400},
      {"icon": Icons.category, "title": "Category Detail", "color": Colors.deepPurple.shade400},

      // Support & People
      {"icon": Icons.person_search, "title": "Consultants", "color": Colors.teal.shade400},
      {"icon": Icons.person, "title": "Consultant Profile", "color": Colors.green.shade400},

      // Progress & Insights
      {"icon": Icons.bar_chart, "title": "Progress", "color": Colors.indigoAccent.shade400},
      {"icon": Icons.search, "title": "Search", "color": Colors.cyan.shade400},

      // App Utilities
      {"icon": Icons.notifications_active, "title": "Notifications", "color": Colors.redAccent.shade400},
      {"icon": Icons.settings, "title": "Settings", "color": Colors.amber.shade700},
      {"icon": Icons.account_circle, "title": "Profile", "color": Colors.deepPurpleAccent.shade400},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Scrollbar(
        thumbVisibility: true,
        radius: const Radius.circular(10),
        controller: _featureScrollController,
        child: SingleChildScrollView(
          controller: _featureScrollController,
          scrollDirection: Axis.vertical,
          child: Column(
            children: List.generate(
              (features.length / 2).ceil(),
                  (i) {
                final first = features[i * 2];
                final second = (i * 2 + 1 < features.length)
                    ? features[i * 2 + 1]
                    : null;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: _featureCard(
                          first["icon"] as IconData,
                          first["title"] as String,
                          first["color"] as Color,
                        ),
                      ),
                      const SizedBox(width: 16),
                      if (second != null)
                        Expanded(
                          child: _featureCard(
                            second["icon"] as IconData,
                            second["title"] as String,
                            second["color"] as Color,
                          ),
                        )
                      else
                        const Spacer(), // in case of odd number
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  //  Feature Card Widget
  Widget _featureCard(IconData icon, String title, Color color) {
    return GestureDetector(
      onTap: () {
        // Navigation logic based on feature title
        switch (title) {
          case 'Mood':
            Get.to(() => const MoodScreen()); // example
            break;
          case 'Mood Tracker':
            Get.to(() => const MoodTrackerScreen());
            break;
          case 'Exercises':
            Get.to(() => const ExerciseScreen());
            break;
          case 'Categories':
            Get.to(() => const CategoryScreen());
            break;
          case 'Category Detail':
            Get.to(() => const CategoryDetailsScreen());
            break;
          case 'Consultants':
            Get.to(() => const ConsultantsScreen());
            break;
          case 'Consultant Profile':
            Get.to(() => const ConsultantsProfileScreen());
            break;
          case 'Progress':
            Get.to(() => const ProgressScreen());
            break;
          case 'Search':
            Get.to(() => const SearchScreen());
            break;
          case 'Notifications':
            Get.to(() => const NotificationScreen());
            break;
          case 'Settings':
            Get.to(() => const SettingScreen());
            break;
          case 'Profile':
            Get.to(() => const ProfileScreen());
            break;
          default:
            Get.snackbar("Coming Soon", "This feature is not yet available.");
        }
      },
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color, width: 3),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}