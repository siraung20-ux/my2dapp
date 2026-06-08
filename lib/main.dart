// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app_theme_provider.dart';
import 'supabase_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // လောလောဆယ် Git တင်ရုံပဲမို့ Placeholder ဖြစ်နေရင် ကျော်သွားအောင် လုပ်ထားပါတယ်
  try {
    if (SupabaseConfig.url != 'PLACEHOLDER_URL') {
      await Supabase.initialize(
        url: SupabaseConfig.url,
        anonKey: SupabaseConfig.anonKey,
      );
    }
  } catch (e) {
    debugPrint('Supabase initialization skipped: $e');
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppThemeProvider(),
      child: const TwoDApp(),
    ),
  );
}

class TwoDApp extends StatelessWidget {
  const TwoDApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '2D Management System',
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        primaryColor: const Color(0xFF1E1E1E),
        cardColor: Colors.white,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFFBB86FC),
        cardColor: const Color(0xFF1E1E1E),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentViewIndex = 0; 

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppThemeProvider>(context);

    final List<Widget> _views = [
      const AdminDashboardView(),
      const AgentSalesView(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          provider.translate("2D Management System", "2D ဒိုင်ချုပ်စနစ်"),
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () => provider.toggleLanguage(),
            child: Text(provider.isBurmese ? "EN" : "မြန်မာ", style: const TextStyle(color: Colors.cyan)),
          ),
          IconButton(
            icon: Icon(provider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => provider.toggleTheme(),
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _currentViewIndex,
            onDestinationSelected: (index) => setState(() => _currentViewIndex = index),
            labelType: NavigationRailLabelType.all,
            destinations: [
              NavigationRailDestination(
                icon: const Icon(Icons.admin_panel_settings),
                label: Text(provider.translate("Admin", "ဒိုင်ချုပ်")),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.point_of_sale),
                label: Text(provider.translate("Agent", "အရောင်း")),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: _views[_currentViewIndex]),
        ],
      ),
    );
  }
}

class AdminDashboardView extends StatelessWidget {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppThemeProvider>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: ListView(
        children: [
          Text(
            provider.translate("Senior / Agent Accounts Sales Monitor", "အကောင့်များ၏ အရောင်းစာရင်းစကြည့်ကွင်း"),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.withOpacity(0.2)), borderRadius: BorderRadius.circular(8)),
            child: DataTable(
              columns: [
                DataColumn(label: Text(provider.translate("Name/Email", "အကောင့်အမည်"))),
                DataColumn(label: Text(provider.translate("Role", "အဆင့်"))),
                DataColumn(label: Text(provider.translate("Total Sales", "စုစုပေါင်းအရောင်း"))),
                DataColumn(label: Text(provider.translate("Status", "အခြေအနေ"))),
              ],
              rows: [
                DataRow(cells: [
                  const DataCell(Text("senior.bago@gmail.com")),
                  DataCell(Text(provider.translate("Senior Agent", "စီနီယာ အေးဂျင့်"))),
                  const DataCell(Text("1,250,000 MMK", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
                  const DataCell(Chip(label: Text("Active"), backgroundColor: Color(0x1F4CAF50))),
                ]),
                DataRow(cells: [
                  const DataCell(Text("agent.minhla01@gmail.com")),
                  DataCell(Text(provider.translate("Agent", "အေးဂျင့်"))),
                  const DataCell(Text("450,000 MMK", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
                  const DataCell(Chip(label: Text("Active"), backgroundColor: Color(0x1F4CAF50))),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Text(
            provider.translate("Create Sub-Agent Account", "လက်ခွဲအကောင့်အသစ် ဖွင့်ပေးရန်"),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(decoration: InputDecoration(labelText: provider.translate("Email Address", "အီးမေးလ်လိပ်စာ"), border: const OutlineInputBorder())),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: 'agent',
                    items: const [
                      DropdownMenuItem(value: 'senior_agent', child: Text("Senior Agent")),
                      DropdownMenuItem(value: 'agent', child: Text("Agent")),
                    ],
                    onChanged: (v) {},
                    decoration: const OutlineInputBorder(),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50), backgroundColor: Colors.indigo),
                    onPressed: () {},
                    child: Text(provider.translate("Create Account", "အကောင့်ဆောက်မည်"), style: const TextStyle(color: Colors.white)),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class AgentSalesView extends StatefulWidget {
  const AgentSalesView({super.key});

  @override
  State<AgentSalesView> createState() => _AgentSalesViewState();
}

class _AgentSalesViewState extends State<AgentSalesView> {
  String selectedSession = '12:01';
  String? selectedNumber;
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppThemeProvider>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(provider.translate("Select Number (00-99)", "ဂဏန်းရွေးချယ်ပါ (၀၀-၉၉)"), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 10,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 6,
                    ),
                    itemCount: 100,
                    itemBuilder: (context, index) {
                      final numStr = index.toString().padLeft(2, '0');
                      final isSelected = selectedNumber == numStr;
                      return InkWell(
                        onTap: () => setState(() => selectedNumber = numStr),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.indigo : Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.grey.withOpacity(0.3), width: 1),
                          ),
                          child: Text(
                            numStr,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 2,
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(provider.translate("Bet Details", "အရောင်းစာရင်းထည့်ရန်"), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const Divider(),
                    const SizedBox(height: 12),
                    Text(provider.translate("Select Market Session", "ပိတ်ချိန်ရွေးရန်")),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: ChoiceChip(
                            label: const Text("12:01 PM"),
                            selected: selectedSession == '12:01',
                            onSelected: (val) => setState(() => selectedSession == '12:01'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ChoiceChip(
                            label: const Text("4:30 PM"),
                            selected: selectedSession == '16:30',
                            onSelected: (val) => setState(() => selectedSession == '16:30'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text("${provider.translate("Selected Number", "ရွေးချယ်ထားသောဂဏန်း")}: ${selectedNumber ?? '-'}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.cyan)),
                    const SizedBox(height: 20),
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: provider.translate("Bet Amount (MMK)", "ထိုးကြေးပမာဏ (ကျပ်)"),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(55), backgroundColor: Colors.green),
                      onPressed: () {
                        if (selectedNumber != null && amountController.text.isNotEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(provider.translate("Bet Placed Successfully!", "ဂဏန်းရောင်းချမှု အောင်မြင်သည်!"))),
                          );
                          amountController.clear();
                          setState(() => selectedNumber = null);
                        }
                      },
                      child: Text(provider.translate("Submit Bet Ticket", "စာရင်းသွင်းမည်"), style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

