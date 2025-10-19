import 'package:flutter/material.dart';
import 'package:myapp/screens/cashbook/cashbook_page.dart';
import 'package:myapp/screens/login/login_page.dart';
import 'package:myapp/screens/master/associate/add_associate_page.dart';
import 'package:myapp/screens/master/associate/view_associate_page.dart';
import 'package:myapp/screens/master/doctor/add_doctor_page.dart';
import 'package:myapp/screens/master/doctor/view_doctor_page.dart';
import 'package:myapp/screens/master/package/add_package_page.dart';
import 'package:myapp/screens/master/package/view_package_page.dart';
import 'package:myapp/screens/master/patient/add_patient_page.dart';
import 'package:myapp/screens/master/patient/view_patient_page.dart';
import 'package:myapp/screens/master/test/view_test_page.dart';
import 'package:myapp/screens/mis_report/mis_report_page.dart';
import 'package:myapp/screens/new_entry/new_entry_page.dart';
import 'package:myapp/screens/update_profile/update_profile_page.dart';
import 'package:myapp/screens/view_entry/view_entry_page.dart';
import 'package:myapp/screens/user/user_management_page.dart';
import 'package:myapp/screens/settings/settings_page.dart';

// Master module imports
import 'package:myapp/screens/master/test/add_test_page.dart';
// import 'package:myapp/screens/master/doctor/doctor_page.dart';
// import 'package:myapp/screens/master/patient/patient_page.dart';
// import 'package:myapp/screens/master/test_category/test_category_page.dart';
// import 'package:myapp/screens/master/associate/associate_page.dart';
// import 'package:myapp/screens/master/package/package_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Widget _currentPage = const Center(
    child: Text("Welcome to Testwell India", style: TextStyle(fontSize: 24)),
  );

  void _setPage(Widget page) {
    setState(() {
      _currentPage = page;
    });
  }

  Widget _buildNavItem(String title, Widget page, {IconData? icon}) {
    return ListTile(
      leading: icon != null ? Icon(icon, color: Colors.white) : null,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () => _setPage(page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 250,
            color: Colors.blue.shade900,
            child: ListView(
              children: [
                const DrawerHeader(
                  child: Center(
                    child: Text(
                      "Testwell India",
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ),
                ),

                // Master Expansion
                Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                    unselectedWidgetColor: Colors.white,
                    colorScheme: ColorScheme.dark(primary: Colors.white),
                  ),
                  child: ExpansionTile(
                    title: const Text(
                      "Master",
                      style: TextStyle(color: Colors.white),
                    ),
                    children: [
                      // _buildNavItem("Test", const AddTestPage()),
                      _buildNavItem(
                        "AddTest",
                        AddTestPage(
                          onTestAdded: () => _setPage(const ViewTestPage()),
                        ),
                      ),

                      _buildNavItem("ViewTest", const ViewTestPage()),
                      // _buildNavItem("AddDoctor", const AddDoctorPage()),
                      _buildNavItem(
                        "AddDoctor",
                        AddDoctorPage(
                          onDoctorAdded: () => _setPage(const ViewDoctorPage()),
                        ),
                      ),

                      _buildNavItem("ViewDoctor", const ViewDoctorPage()),
                      // _buildNavItem("AddPatient", const AddPatientPage()),
                      _buildNavItem(
                        "AddPatient",
                        AddPatientPage(
                          onPatientAdded:
                              () => _setPage(const ViewPatientPage()),
                        ),
                      ),

                      _buildNavItem("ViewPatient", const ViewPatientPage()),
                      // _buildNavItem("Test Category", const TestCategoryPage()),
                      // _buildNavItem("AddAssociate", const AddAssociatePage()),
                      _buildNavItem(
                        "AddAssociate",
                        AddAssociatePage(
                          onAssociateAdded:
                              () => _setPage(const ViewAssociatePage()),
                        ),
                      ),
                      _buildNavItem("ViewAssociate", const ViewAssociatePage()),
                      // _buildNavItem("AddPackage", const AddPackagePage()),
                      _buildNavItem(
                        "AddPackage",
                        AddPackagePage(
                          onPackageAdded:
                              () => _setPage(const ViewPackagePage()),
                        ),
                      ),
                      _buildNavItem("ViewPackage", const ViewPackagePage()),
                    ],
                  ),
                ),

                const Divider(color: Colors.white70),
                _buildNavItem(
                  "New Entry",
                  const NewEntryPage(),
                  icon: Icons.add_box,
                ),
                _buildNavItem(
                  "View Entry",
                  const ViewEntryPage(),
                  icon: Icons.list,
                ),
                _buildNavItem(
                  "MIS Report",
                  const MISReportPage(),
                  icon: Icons.bar_chart,
                ),
                _buildNavItem(
                  "Cashbook",
                  const CashbookPage(),
                  icon: Icons.account_balance_wallet,
                ),
                _buildNavItem(
                  "User",
                  const UserManagementPage(),
                  icon: Icons.people,
                ),
                _buildNavItem(
                  "Setting",
                  const SettingsPage(),
                  icon: Icons.settings,
                ),
                _buildNavItem(
                  "Update Profile",
                  UpdateProfilePage(),
                  icon: Icons.person,
                ),

                const Divider(color: Colors.white70),

                // Logout
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.white),
                  title: const Text(
                    "Logout",
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                ),
              ],
            ),
          ),

          // Main Area
          Expanded(
            child: Container(
              color: Colors.grey[100],
              padding: const EdgeInsets.all(20),
              child: _currentPage,
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorPage {
  const DoctorPage();
}

class UserPage {
  const UserPage();
}
