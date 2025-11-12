import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  final Function(Locale) onLocaleChange;

  const HomeScreen({Key? key, required this.onLocaleChange}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final PageController _pageController = PageController();
  final _formKey = GlobalKey<FormState>();

  late AnimationController _animationController;
  bool _showAppBar = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String _paymentMethod = 'cash';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _scrollController.addListener(() {
      if (_scrollController.offset > 100 && !_showAppBar) {
        setState(() => _showAppBar = true);
      } else if (_scrollController.offset <= 100 && _showAppBar) {
        setState(() => _showAppBar = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pageController.dispose();
    _animationController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _scrollToSection(double offset) {
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: Stack(
          children: [
            CustomScrollView(
              controller: _scrollController,
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 80,
                  floating: true,
                  pinned: true,
                  backgroundColor: _showAppBar
                      ? Colors.white
                      : Colors.transparent,
                  elevation: _showAppBar ? 4 : 0,
                  title: Row(
                    children: [
                      Icon(
                        FontAwesomeIcons.heartPulse,
                        color: const Color(0xFF00B4D8),
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'VIREYA',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: _showAppBar
                              ? const Color(0xFF0077B6)
                              : Colors.white,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    if (!isMobile) ..._buildNavButtons(localizations, isArabic),
                    IconButton(
                      icon: Icon(
                        isArabic ? Icons.language : Icons.language,
                        color: _showAppBar ? const Color(0xFF0077B6) : Colors.white,
                      ),
                      onPressed: () {
                        widget.onLocaleChange(
                          Locale(isArabic ? 'en' : 'ar'),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                ),

                // Hero Section
                SliverToBoxAdapter(child: _buildHeroSection(localizations, isArabic, isMobile)),

                // About Section
                SliverToBoxAdapter(child: _buildAboutSection(localizations, isArabic, isMobile)),

                // Product Section
                SliverToBoxAdapter(child: _buildProductSection(localizations, isArabic, isMobile)),

                // Features Section
                SliverToBoxAdapter(child: _buildFeaturesSection(localizations, isArabic, isMobile)),

                // App Section
                SliverToBoxAdapter(child: _buildAppSection(localizations, isArabic, isMobile)),

                // Testimonials Section
                SliverToBoxAdapter(child: _buildTestimonialsSection(localizations, isArabic, isMobile)),

                // Order Section
                SliverToBoxAdapter(child: _buildOrderSection(localizations, isArabic, isMobile)),

                // Contact Section
                SliverToBoxAdapter(child: _buildContactSection(localizations, isArabic, isMobile)),

                // Footer
                SliverToBoxAdapter(child: _buildFooter(localizations, isArabic)),
              ],
            ),

            // Floating Action Button
            Positioned(
              bottom: 20,
              left: isArabic ? null : 20,
              right: isArabic ? 20 : null,
              child: FloatingActionButton.extended(
                onPressed: () => _launchURL('https://wa.me/+201277604540'),
                backgroundColor: const Color(0xFF25D366),
                icon: const FaIcon(FontAwesomeIcons.whatsapp),
                label: Text(
                  localizations.translate('whatsapp'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildNavButtons(AppLocalizations localizations, bool isArabic) {
    return [
      TextButton(
        onPressed: () => _scrollToSection(0),
        child: Text(localizations.translate('home')),
      ),
      TextButton(
        onPressed: () => _scrollToSection(700),
        child: Text(localizations.translate('about')),
      ),
      TextButton(
        onPressed: () => _scrollToSection(1400),
        child: Text(localizations.translate('product')),
      ),
      TextButton(
        onPressed: () => _scrollToSection(2800),
        child: Text(localizations.translate('order')),
      ),
    ];
  }

  Widget _buildHeroSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    return Container(
      height: 700,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            const Color(0xFF0077B6),
            const Color(0xFF00B4D8),
            const Color(0xFF90E0EF),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Animated Background Circles
          Positioned(
            top: -100,
            right: isArabic ? null : -100,
            left: isArabic ? -100 : null,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: isArabic ? null : -50,
            right: isArabic ? -50 : null,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FadeTransition(
                    opacity: _animationController,
                    child: Icon(
                      FontAwesomeIcons.heartPulse,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FadeTransition(
                    opacity: _animationController,
                    child: Text(
                      localizations.translate('heroTitle'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 36 : 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FadeTransition(
                    opacity: _animationController,
                    child: Text(
                      localizations.translate('heroSubtitle'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 16 : 20,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => _scrollToSection(2800),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF0077B6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          localizations.translate('getStarted'),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      OutlinedButton(
                        onPressed: () => _scrollToSection(700),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white, width: 2),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          localizations.translate('learnMore'),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      color: Colors.grey[50],
      child: Column(
        children: [
          Text(
            localizations.translate('aboutTitle'),
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: 80,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFF00B4D8),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            localizations.translate('aboutDescription'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 16 : 20,
              color: Colors.grey[700],
              height: 1.8,
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            height: 300,
            child: PageView(
              controller: _pageController,
              children: [
                _buildDeviceImage('assets/images/1.png'),
                _buildDeviceImage('assets/images/2.png'),
                _buildDeviceImage('assets/images/3.png'),
                _buildDeviceImage('assets/images/4.png'),
              ],


            ),
          ),
          const SizedBox(height: 24),
          SmoothPageIndicator(
            controller: _pageController,
            count: 4,
            effect: WormEffect(
              activeDotColor: const Color(0xFF00B4D8),
              dotColor: Colors.grey[300]!,
              dotHeight: 12,
              dotWidth: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceImage(String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(
                Icons.image,
                size: 100,
                color: Colors.grey,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        children: [
          Text(
            localizations.translate('productName'),
            style: TextStyle(
              fontSize: isMobile ? 28 : 38,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            localizations.translate('productTitle'),
            style: TextStyle(
              fontSize: isMobile ? 18 : 24,
              color: const Color(0xFF00B4D8),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            localizations.translate('productDescription'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              color: Colors.grey[700],
              height: 1.8,
            ),
          ),
          const SizedBox(height: 48),
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF00B4D8).withOpacity(0.1),
                  const Color(0xFF90E0EF).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF00B4D8).withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  FontAwesomeIcons.tag,
                  color: const Color(0xFF0077B6),
                  size: 40,
                ),
                const SizedBox(height: 16),
                Text(
                  localizations.translate('price'),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  localizations.translate('priceAmount'),
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0077B6),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  localizations.translate('priceIncludes'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    final features = [
      {'icon': FontAwesomeIcons.syringe, 'key': 'feature1'},
      {'icon': FontAwesomeIcons.chartLine, 'key': 'feature2'},
      {'icon': FontAwesomeIcons.bell, 'key': 'feature3'},
      {'icon': FontAwesomeIcons.brain, 'key': 'feature4'},
      {'icon': FontAwesomeIcons.circleMinus, 'key': 'feature5'},
      {'icon': FontAwesomeIcons.fileLines, 'key': 'feature6'},
      {'icon': FontAwesomeIcons.userCheck, 'key': 'feature7'},
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      color: Colors.grey[50],
      child: Column(
        children: [
          Text(
            localizations.translate('features'),
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 48),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 2,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: isMobile ? 3 : 4,
            ),
            itemCount: features.length,
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00B4D8).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: FaIcon(
                        features[index]['icon'] as IconData,
                        color: const Color(0xFF0077B6),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        localizations.translate(features[index]['key'] as String),
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAppSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    final appFeatures = [
      {'icon': FontAwesomeIcons.chartArea, 'key': 'appFeature1'},
      {'icon': FontAwesomeIcons.bellConcierge, 'key': 'appFeature2'},
      {'icon': FontAwesomeIcons.userDoctor, 'key': 'appFeature3'},
      {'icon': FontAwesomeIcons.heartCircleBolt, 'key': 'appFeature4'},
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        children: [
          Text(
            localizations.translate('appTitle'),
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 48),
          ...appFeatures.map((feature) {
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF00B4D8).withOpacity(0.05),
                    const Color(0xFF90E0EF).withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF00B4D8).withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  FaIcon(
                    feature['icon'] as IconData,
                    color: const Color(0xFF0077B6),
                    size: 24,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      localizations.translate(feature['key'] as String),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildTestimonialsSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      color: Colors.grey[50],
      child: Column(
        children: [
          Text(
            localizations.translate('testimonials'),
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 48),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isMobile ? 1 : 2,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: isMobile ? 1.5 : 1.8,
            children: [
              _buildTestimonialCard(
                localizations.translate('testimonial1'),
                localizations.translate('testimonial1Name'),
              ),
              _buildTestimonialCard(
                localizations.translate('testimonial2'),
                localizations.translate('testimonial2Name'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialCard(String text, String name) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FaIcon(
            FontAwesomeIcons.quoteRight,
            color: Color(0xFF00B4D8),
            size: 32,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                height: 1.8,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF00B4D8).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const FaIcon(
                  FontAwesomeIcons.user,
                  color: Color(0xFF0077B6),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0077B6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF00B4D8).withOpacity(0.05),
            const Color(0xFF90E0EF).withOpacity(0.05),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            localizations.translate('orderTitle'),
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0077B6),
            ),
          ),
          const SizedBox(height: 48),
          Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(
                    controller: _nameController,
                    label: localizations.translate('fullName'),
                    icon: FontAwesomeIcons.user,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _phoneController,
                    label: localizations.translate('phone'),
                    icon: FontAwesomeIcons.phone,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _cityController,
                    label: localizations.translate('city'),
                    icon: FontAwesomeIcons.locationDot,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _addressController,
                    label: localizations.translate('address'),
                    icon: FontAwesomeIcons.mapLocationDot,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations.translate('paymentMethod'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        RadioListTile<String>(
                          title: Text(localizations.translate('cash')),
                          value: 'cash',
                          groupValue: _paymentMethod,
                          onChanged: (value) {
                            setState(() => _paymentMethod = value!);
                          },
                          activeColor: const Color(0xFF00B4D8),
                        ),
                        RadioListTile<String>(
                          title: Text(localizations.translate('transfer')),
                          value: 'transfer',
                          groupValue: _paymentMethod,
                          onChanged: (value) {
                            setState(() => _paymentMethod = value!);
                          },
                          activeColor: const Color(0xFF00B4D8),
                        ),
                        RadioListTile<String>(
                          title: Text(localizations.translate('vodafone')),
                          value: 'vodafone',
                          groupValue: _paymentMethod,
                          onChanged: (value) {
                            setState(() => _paymentMethod = value!);
                          },
                          activeColor: const Color(0xFF00B4D8),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _notesController,
                    label: localizations.translate('notes'),
                    icon: FontAwesomeIcons.noteSticky,
                    maxLines: 3,
                    required: false,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                localizations.translate('orderSuccess'),
                              ),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                          _formKey.currentState!.reset();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00B4D8),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        localizations.translate('submit'),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: required
          ? (value) {
        if (value == null || value.isEmpty) {
          return AppLocalizations.of(context)
              .translate('fullName')
              .contains(label)
              ? 'يرجى إدخال الاسم'
              : 'Required field';
        }
        return null;
      }
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: FaIcon(icon, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00B4D8), width: 2),
        ),
      ),
    );
  }

  Widget _buildContactSection(AppLocalizations localizations, bool isArabic, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      color: const Color(0xFF0077B6),
      child: Column(
        children: [
          Text(
            localizations.translate('contactTitle'),
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 32,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: [
              _buildContactCard(
                icon: FontAwesomeIcons.whatsapp,
                title: localizations.translate('whatsapp'),
                content: '+20 01277604540',
                onTap: () => _launchURL('https://wa.me/+201277604540'),
              ),
              _buildContactCard(
                icon: FontAwesomeIcons.envelope,
                title: localizations.translate('email'),
                content: 'Vireyacompany10@gmail.com',
                onTap: () => _launchURL('mailto:Vireyacompany10@gmail.com'),
              ),
              _buildContactCard(
                icon: FontAwesomeIcons.instagram,
                title: 'Instagram',
                content: '@vireya19',
                onTap: () => _launchURL('https://www.instagram.com/vireya19'),
              ),
              _buildContactCard(
                icon: FontAwesomeIcons.facebook,
                title: 'Facebook',
                content: 'VIREYA',
                onTap: () => _launchURL('https://www.facebook.com/share/19spNDkUnN/'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String content,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            FaIcon(
              icon,
              size: 40,
              color: const Color(0xFF00B4D8),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              content,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(AppLocalizations localizations, bool isArabic) {
    return Container(
      padding: const EdgeInsets.all(40),
      color: const Color(0xFF023E8A),
      child: Column(
        children: [
          Text(
            localizations.translate('policies'),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          ...[
            'privacy',
            'shipping',
            'warranty',
            'support',
            'delivery',
            'return',
          ].map((key) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FaIcon(
                    FontAwesomeIcons.circleCheck,
                    color: Color(0xFF90E0EF),
                    size: 16,
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      localizations.translate(key),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          const SizedBox(height: 32),
          const Divider(color: Colors.white24),
          const SizedBox(height: 16),
          Text(
            localizations.translate('rights'),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}