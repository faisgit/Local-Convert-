import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:convertix/core/routes/route_name.dart';
import 'package:convertix/presentation/widgets/bouncy_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Document';

  // Defines the category configurations including names, icons, and theme gradients/glows.
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Document',
      'icon': Icons.description_outlined,
      'color': const Color(0xFF137333), // Mint dark text
      'bgColor': const Color(0xFFE6F4EA), // Soft Mint
    },
    {
      'name': 'Image',
      'icon': Icons.image_outlined,
      'color': const Color(0xFF6B21A8), // Lavender dark text
      'bgColor': const Color(0xFFF3E8FF), // Soft Lavender
    },
    {
      'name': 'Audio',
      'icon': Icons.audiotrack_outlined,
      'color': const Color(0xFFB45309), // Peach dark text
      'bgColor': const Color(0xFFFEF3C7), // Soft Peach
    },
    {
      'name': 'Video',
      'icon': Icons.videocam_outlined,
      'color': const Color(0xFF9F1239), // Rose dark text
      'bgColor': const Color(0xFFFFE4E6), // Soft Rose
    },
  ];

  Color _getCategoryColor(String name) {
    return const Color(0xFF2563EB); // Consistent modern blue
  }

  Color _getCategoryBgColor(String name) {
    return const Color(0xFFEFF6FF); // Consistent light blue
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Define colors matching the Minimalist & Soft Pastel aesthetic
    final scaffoldBg = isDark
        ? const Color(0xFF0F111A)
        : const Color(0xFFF9F9FB);
    final cardBg = isDark ? const Color(0xFF161925) : Colors.white;
    final primaryTextColor = isDark ? Colors.white : const Color(0xFF1C1C1E);
    final secondaryTextColor = isDark
        ? const Color(0xFF8E8E93)
        : const Color(0xFF8E8E93);
    final borderCol = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : const Color(0xFFE5E5EA);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Convertix',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: primaryTextColor,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Minimalist Category Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _categories.map((category) {
                  final isSelected = _selectedCategory == category['name'];
                  final catColor = _getCategoryColor(
                    category['name'] as String,
                  );
                  final catBg = _getCategoryBgColor(category['name'] as String);

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: BouncyButton(
                        onTap: () {
                          setState(() {
                            _selectedCategory = category['name'];
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          height: 72,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isDark ? catColor.withOpacity(0.15) : catBg)
                                : cardBg,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? (isDark
                                        ? catColor.withOpacity(0.4)
                                        : catColor.withOpacity(0.2))
                                  : borderCol,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category['icon'] as IconData,
                                color: isSelected
                                    ? catColor
                                    : secondaryTextColor,
                                size: 22,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                category['name'] as String,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? catColor
                                      : secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),

              // Title and Section Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Quick Convert',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: primaryTextColor,
                    ),
                  ),
                  Text(
                    _selectedCategory,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _getCategoryColor(_selectedCategory),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Minimalist Tool Cards Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.12,
                children: _getToolsForCategory(
                  _selectedCategory,
                  isDark,
                  cardBg,
                  primaryTextColor,
                  secondaryTextColor,
                  borderCol,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _getToolsForCategory(
    String category,
    bool isDark,
    Color cardBg,
    Color primaryTextColor,
    Color secondaryTextColor,
    Color borderCol,
  ) {
    final List<Map<String, dynamic>> tools;
    final activeColor = _getCategoryColor(category);
    final activeBg = _getCategoryBgColor(category);

    if (category == 'Document') {
      tools = [
        {
          'title': 'PDF to JPG',
          'subtitle': 'First page',
          'icon': Icons.picture_as_pdf_outlined,
        },
        {
          'title': 'Images to PDF',
          'subtitle': 'Convert pictures',
          'icon': Icons.image_outlined,
        },
        {
          'title': 'Files to ZIP',
          'subtitle': 'Compress files',
          'icon': Icons.archive_outlined,
        },
        {
          'title': 'TXT to PDF',
          'subtitle': 'Text to PDF',
          'icon': Icons.description_outlined,
        },
        {
          'title': 'Merge PDF',
          'subtitle': 'Combine files',
          'icon': Icons.difference_outlined,
        },
        {
          'title': 'Split PDF',
          'subtitle': 'Extract pages',
          'icon': Icons.content_cut_outlined,
        },
      ];
    } else if (category == 'Image') {
      tools = [
        {
          'title': 'PNG to JPG',
          'subtitle': 'Convert format',
          'icon': Icons.image_outlined,
        },
        {
          'title': 'Compress',
          'subtitle': 'Reduce size',
          'icon': Icons.compress_outlined,
        },
        {
          'title': 'Crop Studio',
          'subtitle': 'Aspect ratios',
          'icon': Icons.crop_outlined,
        },
        {
          'title': 'Resize',
          'subtitle': 'Dimensions',
          'icon': Icons.aspect_ratio_outlined,
        },
      ];
    } else if (category == 'Audio') {
      tools = [
        {
          'title': 'MP3 to WAV',
          'subtitle': 'Lossless audio',
          'icon': Icons.audiotrack_outlined,
        },
        {
          'title': 'Trim Audio',
          'subtitle': 'Cut audio clip',
          'icon': Icons.cut_outlined,
        },
        {
          'title': 'Audio to MP3',
          'subtitle': 'High compatibility',
          'icon': Icons.music_note_outlined,
        },
        {
          'title': 'Compress',
          'subtitle': 'Reduce bitrate',
          'icon': Icons.volume_down_outlined,
        },
      ];
    } else {
      tools = [
        {
          'title': 'MP4 to MKV',
          'subtitle': 'Convert video format',
          'icon': Icons.movie_outlined,
        },
        {
          'title': 'Extract Audio',
          'subtitle': 'Video to MP3',
          'icon': Icons.volume_up_outlined,
        },
        {
          'title': 'Trim Video',
          'subtitle': 'Cut segments',
          'icon': Icons.video_library_outlined,
        },
        {
          'title': 'Compress',
          'subtitle': 'Reduce file size',
          'icon': Icons.video_file_outlined,
        },
      ];
    }

    return tools.map((tool) {
      final bool isEnabled = tool['title'] == 'Files to ZIP' ||
          tool['title'] == 'PDF to JPG' ||
          tool['title'] == 'Images to PDF';

      Widget cardContent = Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isEnabled ? cardBg : cardBg.withOpacity(0.6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isEnabled ? borderCol : borderCol.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? activeColor.withOpacity(isEnabled ? 0.12 : 0.05)
                        : activeBg.withOpacity(isEnabled ? 1.0 : 0.5),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    tool['icon'] as IconData,
                    color: isEnabled ? activeColor : activeColor.withOpacity(0.4),
                    size: 24,
                  ),
                ),
                Icon(
                  isEnabled ? Icons.arrow_forward_rounded : Icons.lock_outline,
                  size: 18,
                  color: isEnabled
                      ? secondaryTextColor.withOpacity(0.5)
                      : secondaryTextColor.withOpacity(0.3),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tool['title'] as String,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isEnabled ? primaryTextColor : primaryTextColor.withOpacity(0.4),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  isEnabled ? (tool['subtitle'] as String) : 'Coming Soon',
                  style: TextStyle(
                    fontSize: 11,
                    color: isEnabled ? secondaryTextColor : secondaryTextColor.withOpacity(0.4),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

      if (!isEnabled) {
        return IgnorePointer(
          child: Opacity(
            opacity: 0.5,
            child: cardContent,
          ),
        );
      }

      return BouncyButton(
        onTap: () async {
          if (tool['title'] == 'Files to ZIP') {
            context.pushNamed(RouteName.zipConverter);
            return;
          }

          if (tool['title'] == 'PDF to JPG') {
            context.pushNamed(RouteName.pdfToJpg);
            return;
          }
          if (tool['title'] == 'Images to PDF') {
            context.pushNamed(RouteName.imagesToPdf);
            return;
          }
        },
        child: cardContent,
      );
    }).toList();
  }
}
