import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(const MyApp());
}

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Modern Social UI',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6366F1), // Modern Indigo
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF9FAFB),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
            ),
            cardTheme: CardThemeData(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: Colors.white,
            ),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF818CF8),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1E293B), // Slate 800
              surfaceTintColor: Colors.transparent,
              elevation: 0,
            ),
            cardTheme: CardThemeData(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: const Color(0xFF1E293B),
            ),
          ),
          themeMode: currentMode,
          home: const SocialMediaHome(),
        );
      },
    );
  }
}

class SocialMediaHome extends StatefulWidget {
  const SocialMediaHome({super.key});

  @override
  State<SocialMediaHome> createState() => _SocialMediaHomeState();
}

class _SocialMediaHomeState extends State<SocialMediaHome> {
  final ScrollController _scrollController = ScrollController();
  bool _isVisible = true;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
        if (_isVisible) setState(() => _isVisible = false);
      } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
        if (!_isVisible) setState(() => _isVisible = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool showAppBar = _isVisible || _isHovered;

    return Scaffold(
      body: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Side: Navigation Sidebar
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.only(top: 40, left: 24, right: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40, left: 16),
                        child: Row(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [
                                  Color(0xFF6366F1), // Indigo
                                  Color(0xFFA855F7), // Purple
                                  Color(0xFFEC4899), // Pink
                                ],
                              ).createShader(bounds),
                              child: const Icon(
                                Icons.auto_awesome,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 10),
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [
                                  Color(0xFF6366F1), // Indigo
                                  Color(0xFFA855F7), // Purple
                                  Color(0xFFEC4899), // Pink
                                ],
                              ).createShader(bounds),
                              child: const Text(
                                'COSMOS',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1.2,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildNavItem(context, Icons.home_rounded, "Home", true),
                      _buildNavItem(context, Icons.explore_rounded, "Explore", false),
                      _buildNavItem(context, Icons.notifications_rounded, "Alerts", false),
                      _buildNavItem(context, Icons.bookmark_rounded, "Saved", false),
                    ],
                  ),
                ),
              ),

              // Center: Main Feed
              Expanded(
                flex: 2,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: isDark ? Colors.white12 : Colors.grey[200]!, width: 1),
                      right: BorderSide(color: isDark ? Colors.white12 : Colors.grey[200]!, width: 1),
                    ),
                  ),
                  child: ListView(
                    controller: _scrollController,
                    padding: const EdgeInsets.only(top: 100, left: 24, right: 24),
                    children: [
                      _buildCreatePostBox(context),
                      _buildModernPost(
                        context,
                        name: 'Null User',
                        handle: '@null_user',
                        time: '2h',
                        text: 'Experience the clean and modern look of our new interface. Minimalist design with a focus on readability and smooth interactions.',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Discovery',
                        handle: '@discover',
                        time: '5h',
                        text: 'Breathtaking view of the cosmos captured by our latest orbital telescope.',
                        media: 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=800&q=80',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Cosmos',
                        handle: '@cosmos',
                        time: '12h',
                        text: 'The mesmerizing dance of a black hole.',
                        media: 'https://media.giphy.com/media/3o7TKMGpxPucCS2HBe/giphy.gif',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Observer',
                        handle: '@deep_space',
                        time: '15h',
                        text: 'The James Webb Space Telescope has revealed unprecedented details of distant galaxies, helping us understand the early universe.',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Mars Mission',
                        handle: '@perseverance',
                        time: '1d',
                        text: 'New panoramic view from the surface of the Red Planet.',
                        media: 'https://images.unsplash.com/photo-1614728894747-a83421e2b9c9?auto=format&fit=crop&w=800&q=80',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Galaxy Lab',
                        handle: '@lab_cosmos',
                        time: '2d',
                        text: 'Simulating the beautiful expansion of the universe.',
                        media: 'https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExbnZ6amR6Z3Z6Z3Z6Z3Z6Z3Z6Z3Z6Z3Z6Z3Z6Z3Z6ZSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/l41lTfuxV09EqZpgA/giphy.gif',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Astro Physics',
                        handle: '@phys_cosmos',
                        time: '3d',
                        text: 'Did you know that neutron stars are so dense that a teaspoon of their material would weigh about a billion tons?',
                      ),
                      _buildModernPost(
                        context,
                        name: 'Nebula Watch',
                        handle: '@nebula_eye',
                        time: '4d',
                        text: 'The Carina Nebula in all its glory.',
                        media: 'https://images.unsplash.com/photo-1543722530-d2c32013a1e6?auto=format&fit=crop&w=800&q=80',
                      ),
                    ],
                  ),
                ),
              ),

              // Right Side: Sidebar (Trends & Chat)
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.only(top: 100, left: 24, right: 16, bottom: 16),
                  child: Column(
                    children: [
                      _buildModernSection(
                        context,
                        title: "Trending",
                        children: [
                          _buildTrendTile(context, '#StringTheory', '45.2K posts'),
                          _buildTrendTile(context, '#Albert Einstein', '12.8K posts'),
                          _buildTrendTile(context, '#White Hole???', '8.1K posts'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: _buildModernSection(
                          context,
                          title: "Messages",
                          children: [
                            _buildMessageTile(context, 'NASA', 'Latest images received.', '10m'),
                            _buildMessageTile(context, 'SpaceX', 'Mission successful.', '1h'),
                            _buildMessageTile(context, 'Hubble', 'Galaxy data processed.', '3h'),
                          ],
                          scrollable: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          // Floating AppBar
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1060),
                child: MouseRegion(
                  onEnter: (_) => setState(() => _isHovered = true),
                  onExit: (_) => setState(() => _isHovered = false),
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 300),
                    offset: showAppBar ? Offset.zero : const Offset(0, -1.5),
                    child: Container(
                      height: 64,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E293B).withOpacity(0.9) : Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          _buildModernProfile(context, isDark),
                          const SizedBox(width: 16),
                          Expanded(child: _buildModernSearch(isDark)),
                          const SizedBox(width: 16),
                          _buildModernAction(Icons.notifications_none_rounded, isDark),
                          _buildModernAction(Icons.chat_bubble_outline_rounded, isDark),
                          _buildModernSettings(context, isDark),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label, bool isActive) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color activeColor = Theme.of(context).colorScheme.primary;
    final Color inactiveColor = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final Color color = isActive ? activeColor : inactiveColor;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? activeColor.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(width: 16),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreatePostBox(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
              child: Icon(Icons.person, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  "What's happening?",
                  style: TextStyle(color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernPost(BuildContext context, {required String name, required String handle, required String time, required String text, String? media}) {
    return InkWell(
      onTap: () => _showPostDetail(context, name, handle, time, text, media),
      child: Card(
        margin: const EdgeInsets.only(bottom: 20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPostHeader(context, name, handle, time),
              const SizedBox(height: 12),
              Text(text, style: const TextStyle(fontSize: 15, height: 1.5)),
              if (media != null) ...[
                const SizedBox(height: 12),
                _buildPostMedia(media),
              ],
              const SizedBox(height: 16),
              _buildPostInteractions(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostHeader(BuildContext context, String name, String handle, String time) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
          child: Icon(Icons.person, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text('$handle · $time', style: TextStyle(color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8), fontSize: 13)),
            ],
          ),
        ),
        Icon(Icons.more_horiz_rounded, color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8)),
      ],
    );
  }

  Widget _buildPostMedia(String media) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(media, fit: BoxFit.cover, width: double.infinity, height: 250),
    );
  }

  Widget _buildPostInteractions(BuildContext context) {
    return Row(
      children: [
        _buildInteraction(Icons.favorite_rounded, '1.2K', Colors.redAccent.withOpacity(0.1), Colors.redAccent),
        const SizedBox(width: 12),
        _buildInteraction(Icons.chat_bubble_rounded, '84', Colors.blueAccent.withOpacity(0.1), Colors.blueAccent),
        const Spacer(),
        _buildInteraction(Icons.share_rounded, '', Colors.grey.withOpacity(0.1), Colors.grey),
      ],
    );
  }

  void _showPostDetail(BuildContext context, String name, String handle, String time, String text, String? media) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Container(
          width: 800,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              // Dialog Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Text('Post', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPostHeader(context, name, handle, time),
                      const SizedBox(height: 24),
                      Text(text, style: const TextStyle(fontSize: 18, height: 1.6)),
                      if (media != null) ...[
                        const SizedBox(height: 24),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(media, fit: BoxFit.contain, width: double.infinity),
                        ),
                      ],
                      const SizedBox(height: 24),
                      const Divider(),
                      _buildPostInteractions(context),
                      const Divider(),
                      // Placeholder for Comments Section
                      const SizedBox(height: 16),
                      const Text('Comments', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 16),
                      _buildCommentPlaceholder(context, 'Discovery', 'Stunning view! Thanks for sharing.'),
                      _buildCommentPlaceholder(context, 'Cosmos', 'Absolutely mesmerizing.'),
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

  Widget _buildCommentPlaceholder(BuildContext context, String user, String comment) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
            child: const Icon(Icons.person, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(comment, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteraction(IconData icon, String label, Color bg, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          if (label.isNotEmpty) ...[
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ],
      ),
    );
  }

  Widget _buildModernSection(BuildContext context, {required String title, required List<Widget> children, bool scrollable = false}) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        if (scrollable) Expanded(child: ListView(children: children)) else ...children,
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: content,
    );
  }

  Widget _buildTrendTile(BuildContext context, String topic, String posts) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      title: Text(topic, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text(posts, style: TextStyle(color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8), fontSize: 12)),
      trailing: Icon(Icons.trending_up_rounded, size: 18, color: Theme.of(context).colorScheme.primary),
    );
  }

  Widget _buildMessageTile(BuildContext context, String name, String msg, String time) {
    return ListTile(
      leading: const CircleAvatar(radius: 16),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text(msg, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
      trailing: Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
    );
  }

  Widget _buildModernProfile(BuildContext context, bool isDark) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      hoverColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
              child: Icon(Icons.person, size: 18, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
            ),
            const SizedBox(width: 10),
            Text(
              'null',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernSearch(bool isDark) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search...',
          prefixIcon: Icon(Icons.search_rounded, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }

  Widget _buildModernAction(IconData icon, bool isDark) {
    return IconButton(
      icon: Icon(icon, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
      onPressed: () {},
    );
  }

  Widget _buildModernSettings(BuildContext context, bool isDark) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.keyboard_arrow_down_rounded, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
      onSelected: (val) {
        if (val == 'Theme') {
          themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
        } else {
          print('$val clicked');
        }
      },
      itemBuilder: (ctx) => [
        PopupMenuItem(
          value: 'Theme',
          child: Row(
            children: [
              Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded, size: 20, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
              const SizedBox(width: 12),
              Text(isDark ? 'Light Mode' : 'Dark Mode'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'Settings',
          child: Row(
            children: [
              Icon(Icons.settings_rounded, size: 20, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
              const SizedBox(width: 12),
              const Text('Settings'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'Help',
          child: Row(
            children: [
              Icon(Icons.help_outline_rounded, size: 20, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
              const SizedBox(width: 12),
              const Text('Help'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 'Logout',
          child: Row(
            children: [
              Icon(Icons.logout_rounded, size: 20, color: Colors.redAccent.withOpacity(0.8)),
              const SizedBox(width: 12),
              const Text('Log Out', style: TextStyle(color: Colors.redAccent)),
            ],
          ),
        ),
      ],
    );
  }
}
