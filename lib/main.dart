import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const CampusLinkApp(),
    ),
  );
}

// --------------------------- App State ---------------------------
class AppState extends ChangeNotifier {
  bool _darkMode = false;
  bool get isDark => _darkMode;
  void toggleDark() {
    _darkMode = !_darkMode;
    notifyListeners();
  }
}

// --------------------------- App Root ---------------------------
class CampusLinkApp extends StatelessWidget {
  const CampusLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppState>().isDark;
    final themeColor = Colors.indigo;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusLink',
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.dark(primary: themeColor),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      ),
      home: const SplashScreen(),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}

// --------------------------- Splash Screen ---------------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacementNamed('/login');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Colors.indigo.shade100,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.link_rounded,
                  size: 80,
                  color: Colors.indigo.shade600,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "CampusLink",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.indigo.shade700,
                ),
              ),
              const SizedBox(height: 12),
              const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}

// --------------------------- Login Screen ---------------------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _loading = false);
      Navigator.of(context).pushReplacementNamed('/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.link_rounded,
                      size: 64,
                      color: Colors.indigo.shade700,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Welcome to CampusLink",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: "Email",
                        prefixIcon: Icon(Icons.email),
                      ),
                      validator: (v) => v == null || !v.contains('@')
                          ? 'Enter valid email'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.lock),
                      ),
                      obscureText: true,
                      validator: (v) =>
                          v == null || v.length < 4 ? 'Min 4 characters' : null,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _login,
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _loading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text("Login"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------- Home Screen ---------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = const [
    DashboardScreen(),
    OrdersScreen(),
    SettingsScreen(),
  ];
  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.link, color: Colors.indigo.shade600),
            const SizedBox(width: 8),
            Text(
              'CampusLink',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.indigo.shade700,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// --------------------------- Dashboard Screen ---------------------------
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cards = [
      ServiceCardData(
        title: 'Laundry Booking',
        icon: Icons.local_laundry_service_rounded,
        color: Colors.blueAccent,
        route: LaundryScreen.route,
      ),
      ServiceCardData(
        title: 'Print Orders',
        icon: Icons.print_rounded,
        color: Colors.purpleAccent,
        route: PrintScreen.route,
      ),
      ServiceCardData(
        title: 'Bike Rentals',
        icon: Icons.pedal_bike_rounded,
        color: Colors.teal,
        route: BikeRentalScreen.route,
      ),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Welcome Back 👋",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Choose a service to get started",
            style: GoogleFonts.poppins(fontSize: 16),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final data = cards[index];
              return GestureDetector(
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => data.route()));
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: data.color.withOpacity(0.15),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                        color: Colors.black.withOpacity(0.05),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(data.icon, size: 48, color: data.color),
                      const SizedBox(height: 12),
                      Text(
                        data.title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          Text(
            "Recent Orders",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return ShimmerOrderTile(index: index);
            },
          ),
        ],
      ),
    );
  }
}

// --------------------------- Helper Data ---------------------------
class ServiceCardData {
  final String title;
  final IconData icon;
  final Color color;
  final Widget Function() route;

  ServiceCardData({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
  });
}

// --------------------------- Shimmer Placeholder ---------------------------
class ShimmerOrderTile extends StatefulWidget {
  final int index;
  const ShimmerOrderTile({super.key, required this.index});
  @override
  State<ShimmerOrderTile> createState() => _ShimmerOrderTileState();
}

class _ShimmerOrderTileState extends State<ShimmerOrderTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.4, end: 1.0).animate(_controller),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: ListTile(
          leading: const Icon(Icons.receipt_long),
          title: Text("Order #${widget.index + 1}"),
          subtitle: const Text("Status: Completed"),
          trailing: const Text("₹120"),
        ),
      ),
    );
  }
}

// --------------------------- Orders Screen ---------------------------
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Orders history will appear here",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}

// --------------------------- Settings Screen ---------------------------
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: appState.isDark,
            onChanged: (_) => appState.toggleDark(),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text("About"),
            subtitle: Text("CampusLink demo app for UI/UX showcase"),
          ),
        ],
      ),
    );
  }
}

// --------------------------- Laundry Screen ---------------------------
class LaundryScreen extends StatefulWidget {
  static Widget route() => const LaundryScreen();
  const LaundryScreen({super.key});
  static const routeName = '/laundry';

  @override
  State<LaundryScreen> createState() => _LaundryScreenState();
}

class _LaundryScreenState extends State<LaundryScreen>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();
  // Form data
  String? hostel;
  String? room;
  int? clothes;
  DateTime? pickupDate;

  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      if (_formKey.currentState!.validate()) {
        _formKey.currentState!.save();
        setState(() {
          _currentStep++;
          _controller.forward(from: 0);
        });
      }
    } else {
      _showConfirmation();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
        _controller.forward(from: 0);
      });
    } else {
      Navigator.pop(context);
    }
  }

  void _showConfirmation() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Booking Confirmed ✅"),
        content: Text(
          "Hostel: $hostel\nRoom: $room\nClothes: $clothes\nPickup: ${pickupDate?.toLocal().toString().split(' ')[0]}",
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            child: const Text("Done"),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildHostelStep();
      case 1:
        return _buildRoomStep();
      case 2:
        return _buildClothesStep();
      case 3:
        return _buildPickupStep();
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _prevStep,
        ),
        title: Text(
          "Laundry Booking — Step ${_currentStep + 1}/4",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(child: _buildStepContent()),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _nextStep,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(
                    _currentStep == 3 ? "Confirm Booking" : "Next Step",
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------- Step Widgets ---------------------------
  Widget _buildHostelStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select your hostel",
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Hostel",
          ),
          items: ["A", "B", "C", "D"]
              .map((e) => DropdownMenuItem(value: e, child: Text("Hostel $e")))
              .toList(),
          onChanged: (val) => hostel = val,
          validator: (v) => v == null ? "Please select your hostel" : null,
        ),
      ],
    );
  }

  Widget _buildRoomStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Enter your room number",
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Room No.",
          ),
          keyboardType: TextInputType.number,
          onSaved: (v) => room = v,
          validator: (v) => v!.isEmpty ? "Enter your room number" : null,
        ),
      ],
    );
  }

  Widget _buildClothesStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "How many clothes to wash?",
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Number of Clothes",
          ),
          keyboardType: TextInputType.number,
          onSaved: (v) => clothes = int.tryParse(v ?? '0'),
          validator: (v) => v!.isEmpty ? "Enter number of clothes" : null,
        ),
      ],
    );
  }

  Widget _buildPickupStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select pickup date",
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          icon: const Icon(Icons.calendar_month),
          label: Text(
            pickupDate == null
                ? "Choose Date"
                : pickupDate!.toLocal().toString().split(' ')[0],
            style: GoogleFonts.poppins(fontSize: 16),
          ),
          onPressed: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 7)),
            );
            if (date != null) {
              setState(() => pickupDate = date);
            }
          },
        ),
        const SizedBox(height: 20),
        if (pickupDate != null)
          Text(
            "Pickup scheduled for: ${pickupDate!.toLocal().toString().split(' ')[0]}",
            style: GoogleFonts.poppins(fontSize: 16),
          ),
      ],
    );
  }
}

// --------------------------- Print Screen ---------------------------
class PrintScreen extends StatefulWidget {
  static Widget route() => const PrintScreen();
  const PrintScreen({super.key});
  @override
  State<PrintScreen> createState() => _PrintScreenState();
}

class _PrintScreenState extends State<PrintScreen>
    with SingleTickerProviderStateMixin {
  double pages = 5;
  bool colorPrint = false;
  String docType = 'Assignment';
  double cost = 0;
  bool showSuccess = false;

  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _calculateCost();
  }

  void _calculateCost() {
    setState(() {
      cost = pages * (colorPrint ? 2.0 : 1.0);
    });
  }

  void _confirmPrint() async {
    setState(() => showSuccess = true);
    _controller.forward(from: 0);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => showSuccess = false);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Print Orders",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text("Document Type", style: GoogleFonts.poppins(fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: docType,
                items: ["Assignment", "Report", "Notes", "Other"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) =>
                    setState(() => docType = val ?? 'Assignment'),
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              Text(
                "Number of Pages: ${pages.round()}",
                style: GoogleFonts.poppins(fontSize: 16),
              ),
              Slider(
                value: pages,
                min: 1,
                max: 100,
                divisions: 99,
                label: "${pages.round()}",
                onChanged: (val) {
                  setState(() {
                    pages = val;
                    _calculateCost();
                  });
                },
              ),
              const SizedBox(height: 10),
              SwitchListTile(
                title: Text(
                  "Color Print",
                  style: GoogleFonts.poppins(fontSize: 16),
                ),
                value: colorPrint,
                onChanged: (val) {
                  setState(() {
                    colorPrint = val;
                    _calculateCost();
                  });
                },
                secondary: Icon(colorPrint ? Icons.color_lens : Icons.print),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Preview",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 180,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.insert_drive_file,
                            size: 80,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Estimated Cost: ₹${cost.toStringAsFixed(2)}",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _confirmPrint,
                icon: const Icon(Icons.check_circle_outline),
                label: Text(
                  "Confirm Print Order",
                  style: GoogleFonts.poppins(fontSize: 16),
                ),
              ),
            ],
          ),

          // ------------------- Success Animation Overlay -------------------
          if (showSuccess)
            Center(
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 20,
                        color: Colors.black26,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 80,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Print Job Confirmed!",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// --------------------------- Bike Rentals Flow ---------------------------
class BikeRentalScreen extends StatefulWidget {
  static Widget route() => const BikeRentalScreen();
  const BikeRentalScreen({super.key});
  @override
  State<BikeRentalScreen> createState() => _BikeRentalScreenState();
}

class _BikeRentalScreenState extends State<BikeRentalScreen> {
  DateTime? startDate;
  DateTime? endDate;
  String? selectedBike;
  double totalCost = 0;

  // Modified to use IconData instead of emojis
  final bikes = [
    {
      "name": "Hero Splendor",
      "rate": 40,
      "status": "Available",
      "icon": Icons.two_wheeler_outlined, // Changed from "🛵"
    },
    {
      "name": "Yamaha FZ",
      "rate": 60,
      "status": "Available",
      "icon": Icons.motorcycle_outlined, // Changed from "🏍️"
    },
    {
      "name": "Activa 6G",
      "rate": 35,
      "status": "Repair",
      "icon": Icons.electric_scooter_outlined, // Changed from "🛞"
    },
  ];

  void _selectBike(String bikeName, double rate) async {
    if (bikes.firstWhere((b) => b["name"] == bikeName)["status"] !=
        "Available") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("This bike is currently under repair.")),
      );
      return;
    }

    selectedBike = bikeName;
    await _pickDates(rate);
  }

  Future<void> _pickDates(double rate) async {
    final now = DateTime.now();
    final pickedStart = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (pickedStart == null) return;

    final pickedEnd = await showDatePicker(
      context: context,
      initialDate: pickedStart.add(const Duration(days: 1)),
      firstDate: pickedStart,
      lastDate: pickedStart.add(const Duration(days: 30)),
    );
    if (pickedEnd == null) return;

    setState(() {
      startDate = pickedStart;
      endDate = pickedEnd;
      final hours = pickedEnd.difference(pickedStart).inHours.toDouble();
      totalCost = rate * (hours / 24);
    });
    _showSummary(rate);
  }

  void _showSummary(double rate) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Confirm Rental"),
        content: Text(
          "Bike: $selectedBike\nRate: ₹$rate/hr\nDuration: ${startDate?.toLocal().toString().split(' ')[0]} → ${endDate?.toLocal().toString().split(' ')[0]}\nTotal Cost: ₹${totalCost.toStringAsFixed(2)}",
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showConfirmation();
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  void _showConfirmation() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Rental Confirmed ✅"),
        content: Text(
          "Enjoy your ride with $selectedBike!",
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Done"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Bike Rentals",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: bikes.length,
          itemBuilder: (context, index) {
            final bike = bikes[index];
            final status = bike["status"] as String;
            final available = status == "Available";
            final iconData = bike["icon"] as IconData;

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: ListTile(
                // Use the Icon widget instead of Text with emoji
                leading: Icon(
                  iconData,
                  size: 32,
                  color: available ? Colors.indigo : Colors.red,
                ),
                title: Text(
                  bike["name"].toString(),
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  "₹${bike["rate"]}/hr — $status",
                  style: GoogleFonts.poppins(
                    color: available ? Colors.green : Colors.redAccent,
                  ),
                ),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: available ? Colors.indigo : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: available
                      ? () => _selectBike(
                          bike["name"].toString(),
                          (bike["rate"] as num).toDouble(),
                        )
                      : null,
                  child: const Text("Rent"),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
