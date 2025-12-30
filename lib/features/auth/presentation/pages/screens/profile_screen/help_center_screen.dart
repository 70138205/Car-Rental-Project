
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
const Color primaryBlue = Color(0xFF1565C0);

class CustomStatusBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;

  const CustomStatusBar({required this.title, this.onBack, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double osStatusHeight = MediaQuery.of(context).padding.top;
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return Container(
      color: primaryBlue,
      padding: EdgeInsets.only(
        top: osStatusHeight + 5,
        left: 20,
        right: 20,
        bottom: 15,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '9:41',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
              Container(
                width: 100,
                height: 25,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.signal_cellular_4_bar,
                        color: Colors.white,
                        size: 18,
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.wifi, color: Colors.white, size: 18),
                      SizedBox(width: 4),
                      Icon(Icons.battery_full, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 26,
                ),
                onPressed: onBack,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class FAQItem {
  final String question;
  final String answer;
  final List<String> categories;

  FAQItem({
    required this.question,
    required this.answer,
    required this.categories,
  });
}

final List<FAQItem> allFAQs = [
  FAQItem(
    question: "Can I track my order's delivery status?",
    answer:
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
    categories: ['All', 'Services'],
  ),
  FAQItem(
    question: "Is there a return policy?",
    answer:
        "We offer a hassle-free return policy within 30 days of purchase for most items, provided they are unused and in original condition.",
    categories: ['All', 'General', 'Services'],
  ),
  FAQItem(
    question: "Can I save my favorite items for later?",
    answer:
        "You can use the 'Wishlist' feature to save items you love and buy them later.",
    categories: ['All', 'Account', 'General'],
  ),
  FAQItem(
    question: "Can I share products with my friends?",
    answer:
        "Yes, look for the 'Share' icon on the product page. You can share links via WhatsApp, email, or social media.",
    categories: ['All', 'General'],
  ),
  FAQItem(
    question: "How do I contact customer support?",
    answer:
        "You can contact us via the 'Contact Us' tab within the Help Center, or use the live chat feature.",
    categories: ['All', 'Services'],
  ),
  FAQItem(
    question: "What payment methods are accepted?",
    answer:
        "We accept major credit/debit cards, PayPal, and local payment methods like UPI and net banking.",
    categories: ['All', 'General'],
  ),
  FAQItem(
    question: "How to add review?",
    answer:
        "After your order is marked 'Completed', a 'Leave Review' button will appear next to the item.",
    categories: ['All', 'Services', 'Account'],
  ),
];

const List<String> categories = ['All', 'Services', 'General', 'Account'];
class ContactOption {
  final IconData icon;
  final String title;
  final String? detail;
  final bool isExpanded;

  ContactOption({
    required this.icon,
    required this.title,
    this.detail,
    this.isExpanded = false,
  });
}

final List<ContactOption> contactOptions = [
  ContactOption(icon: Icons.headset_mic_outlined, title: 'Customer Service'),
  ContactOption(
    icon: Icons.chat_outlined,
    title: 'WhatsApp',
    detail: '(480) 555-0103',
    isExpanded: true,
  ),
  ContactOption(icon: Icons.language, title: 'Website'),
  ContactOption(icon: Icons.facebook, title: 'Facebook'),
  ContactOption(icon: Icons.messenger_outline, title: 'Twitter'),
  ContactOption(icon: Icons.camera_alt_outlined, title: 'Instagram'),
];
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({Key? key}) : super(key: key);

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<FAQItem> _getFilteredFAQs() {
    if (_selectedCategory == 'All') return allFAQs;
    return allFAQs
        .where((faq) => faq.categories.contains(_selectedCategory))
        .toList();
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ✅ Custom Status Bar (Visible Blue Header)
          CustomStatusBar(
            title: 'Help Center',
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 10,
                        ),
                      ),
                    ),
                  ),
                ),
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  indicatorColor: primaryBlue,
                  labelColor: primaryBlue,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 16,
                  ),
                  tabs: const [
                    Tab(text: 'FAQ'),
                    Tab(text: 'Contact Us'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _FAQContent(
                        selectedCategory: _selectedCategory,
                        onCategorySelected: _selectCategory,
                        getFilteredFAQs: _getFilteredFAQs,
                      ),
                      _ContactUsList(options: contactOptions),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class _CategoryPill extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryPill({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primaryBlue : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _FAQContent extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final List<FAQItem> Function() getFilteredFAQs;

  const _FAQContent({
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.getFilteredFAQs,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Category Pills
        SizedBox(
          height: 50,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            children: categories.map((category) {
              return _CategoryPill(
                title: category,
                isSelected: selectedCategory == category,
                onTap: () => onCategorySelected(category),
              );
            }).toList(),
          ),
        ),

        // FAQ List
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: getFilteredFAQs().map((faq) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Card(
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey.shade300, width: 1),
                  ),
                  child: ExpansionTile(
                    initiallyExpanded:
                        faq.question == allFAQs.first.question &&
                        selectedCategory == 'All',
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 4.0,
                    ),
                    title: Text(
                      faq.question,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16.0,
                          right: 16.0,
                          bottom: 16.0,
                        ),
                        child: Text(
                          faq.answer,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _ContactUsList extends StatelessWidget {
  final List<ContactOption> options;

  const _ContactUsList({required this.options});

  IconData _getTrailingIcon(bool isExpanded) {
    return isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: options.map((option) {
        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
          child: ExpansionTile(
            leading: Icon(option.icon, color: primaryBlue),
            title: Text(
              option.title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            children: option.detail != null
                ? [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        option.detail!,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),
                  ]
                : [],
            trailing: Icon(
              _getTrailingIcon(option.isExpanded),
              color: Colors.grey,
            ),
          ),
        );
      }).toList(),
    );
  }
}
