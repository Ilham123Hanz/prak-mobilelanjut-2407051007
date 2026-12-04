import 'package:flutter/material.dart';

import 'app_icons.dart';
import 'wallpaper_painter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          return Stack(
            fit: StackFit.expand,
            children: [
              const CustomPaint(
                painter: WallpaperPainter(),
              ),

              SafeArea(
                child: Column(
                  children: [
                    _buildStatusBar(),

                    SizedBox(
                      height: height * 0.255,
                      child: _buildHeader(width),
                    ),

                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentPage = index;
                          });
                        },
                        children: [
                          _buildFirstPage(width),
                          _buildSecondPage(width),
                        ],
                      ),
                    ),

                    SizedBox(
                      height: 42,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            '=',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 12),
                          _pageDot(0),
                          const SizedBox(width: 12),
                          _pageDot(1),
                        ],
                      ),
                    ),

                    SizedBox(
                      height: height * 0.105,
                      child: _buildDock(),
                    ),

                    SizedBox(
                      height: 38,
                      child: _buildNavigationBar(),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatusBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 8,
      ),
      child: Row(
        children: [
          const Text(
            '16.02',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          const Text(
            '0,00 KB/s',
            style: TextStyle(
              color: Colors.white,
              fontSize: 9,
            ),
          ),
          const SizedBox(width: 7),
          const Icon(
            Icons.wifi,
            color: Colors.white,
            size: 18,
          ),
          const SizedBox(width: 4),
          const Text(
            '4.5G',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.signal_cellular_alt,
            color: Colors.white,
            size: 18,
          ),
          const SizedBox(width: 7),
          Container(
            width: 34,
            height: 17,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Center(
              child: Text(
                '75',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 6,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '16',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 100,
                      height: 1,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 9),
                    child: Text(
                      '02',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.075,
                        height: 1,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Min, 11 Okt',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      '24°',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(
                      Icons.cloud,
                      color: Color(0xFFE3E7F2),
                      size: 42,
                    ),
                    Icon(
                      Icons.water_drop,
                      color: Colors.white70,
                      size: 13,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFirstPage(double width) {
    return Column(
      children: [
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AppIcon(
              label: 'Mobile Legend...',
              background: const [
                Color(0xFF7DD9F2),
                Color(0xFF263E78),
              ],
              icon: Icons.sports_esports,
              iconSize: 43,
              onTap: () => _showAppMessage('Mobile Legends'),
            ),
            AppIcon(
              label: 'TikTok',
              background: const [
                Color(0xFF252331),
                Color(0xFF090910),
              ],
              customIcon: const TikTokLogo(),
              onTap: () => _showAppMessage('TikTok'),
            ),
            AppIcon(
              label: 'Instagram',
              background: const [
                Color(0xFF7929F4),
                Color(0xFFE52E87),
                Color(0xFFFFB33F),
              ],
              customIcon: const Icon(
                Icons.camera_alt_outlined,
                color: Colors.white,
                size: 48,
              ),
              onTap: () => _showAppMessage('Instagram'),
            ),
            AppIcon(
              label: 'WhatsApp',
              background: const [
                Color(0xFF65E477),
                Color(0xFF20B75B),
              ],
              customIcon: const Icon(
                Icons.phone_in_talk,
                color: Colors.white,
                size: 44,
              ),
              onTap: () => _showAppMessage('WhatsApp'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSecondPage(double width) {
    return Column(
      children: [
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AppIcon(
              label: 'Galeri',
              background: const [
                Color(0xFF448AFF),
                Color(0xFF1745A5),
              ],
              icon: Icons.photo_library,
              onTap: () => _showAppMessage('Galeri'),
            ),
            AppIcon(
              label: 'Musik',
              background: const [
                Color(0xFFE64A73),
                Color(0xFF7B1FA2),
              ],
              icon: Icons.music_note,
              onTap: () => _showAppMessage('Musik'),
            ),
            AppIcon(
              label: 'Pengaturan',
              background: const [
                Color(0xFF8995A7),
                Color(0xFF394454),
              ],
              icon: Icons.settings,
              onTap: () => _showAppMessage('Pengaturan'),
            ),
            AppIcon(
              label: 'Kalender',
              background: const [
                Color(0xFFF06262),
                Color(0xFFB71C1C),
              ],
              icon: Icons.calendar_month,
              onTap: () => _showAppMessage('Kalender'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _pageDot(int index) {
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: _currentPage == index ? 11 : 9,
        height: _currentPage == index ? 11 : 9,
        decoration: BoxDecoration(
          color: _currentPage == index
              ? Colors.white
              : Colors.white38,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _buildDock() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DockIcon(
            background: const [
              Color(0xFF7BF36B),
              Color(0xFF20B94D),
            ],
            icon: Icons.call,
            onTap: () => _showAppMessage('Telepon'),
          ),
          DockIcon(
            background: const [
              Color(0xFF62B8FF),
              Color(0xFF2467E8),
            ],
            icon: Icons.chat_bubble,
            onTap: () => _showAppMessage('Pesan'),
          ),
          DockIcon(
            background: const [
              Color(0xFFFFFFFF),
              Color(0xFFE5E5E5),
            ],
            icon: Icons.camera_alt,
            iconColor: const Color(0xFF303944),
            onTap: () => _showAppMessage('Kamera'),
          ),
          DockIcon(
            background: const [
              Color(0xFFFFFFFF),
              Color(0xFFF1F1F1),
            ],
            customIcon: const ChromeLogo(),
            onTap: () => _showAppMessage('Chrome'),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const Icon(
          Icons.menu,
          color: Colors.white,
          size: 25,
        ),
        Container(
          width: 21,
          height: 21,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white,
              width: 2.5,
            ),
            shape: BoxShape.circle,
          ),
        ),
        const Icon(
          Icons.arrow_back_ios_new,
          color: Colors.white,
          size: 22,
        ),
        const Icon(
          Icons.accessibility_new,
          color: Colors.white,
          size: 25,
        ),
      ],
    );
  }

  void _showAppMessage(String appName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Ikon $appName ditekan'),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}