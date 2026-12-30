import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiq Slot',
      theme: ThemeData(fontFamily: 'serif'),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final cityController = TextEditingController();

  bool otpSent = false;
  bool isCity = true;
  String? selectedState;
  String? selectedProfession;

  final states = [
    'Andhra Pradesh','Arunachal Pradesh','Assam','Bihar','Chhattisgarh',
    'Goa','Gujarat','Haryana','Himachal Pradesh','Jharkhand','Karnataka',
    'Kerala','Madhya Pradesh','Maharashtra','Manipur','Meghalaya','Mizoram',
    'Nagaland','Odisha','Punjab','Rajasthan','Sikkim','Tamil Nadu',
    'Telangana','Tripura','Uttar Pradesh','Uttarakhand','West Bengal',
    'Delhi','Jammu and Kashmir','Ladakh','Puducherry','Chandigarh'
  ];

  final professions = [
    'Student','Government Employee','Private Employee','Business Owner',
    'Shop Owner','Doctor','Teacher','Engineer','Nurse / Medical Staff',
    'Lawyer','Police','Army / Defence','Bank Employee','Farmer','Driver',
    'Electrician','Plumber','Carpenter','Mechanic','Tailor','Barber / Salon',
    'Housewife','Freelancer','Delivery Boy','Worker / Labour','Retired',
    'Job Seeker','Other'
  ];

  void msg(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void sendOtp() {
    if (phoneController.text.length == 10) {
      setState(() => otpSent = true);
      msg('OTP bhej diya, abhi 1234 dalo');
    } else {
      msg('10 digit ka number dalo');
    }
  }

  void login() {
    if (nameController.text.isEmpty) return msg('Name dalo');
    if (phoneController.text.length != 10) return msg('10 digit ka number dalo');
    if (!otpSent) return msg('Pehle Send OTP dabao');
    if (otpController.text != '1234') return msg('Galat OTP hai, 1234 dalo');
    if (selectedState == null) return msg('State chuno');
    if (cityController.text.isEmpty) return msg(isCity ? 'City likho' : 'Village likho');
    if (selectedProfession == null) return msg('Profession chuno');

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => HomePage(name: nameController.text)),
    );
  }

  InputDecoration box(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.black26),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.black26),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('login_bg.jpg', fit: BoxFit.cover),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.35),
                  TextField(
                    controller: nameController,
                    style: const TextStyle(fontSize: 15),
                    decoration: box('Name'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          style: const TextStyle(fontSize: 15),
                          decoration: box('Mobile Number').copyWith(counterText: ''),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: sendOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Send OTP', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    style: const TextStyle(fontSize: 15),
                    decoration: box('OTP').copyWith(counterText: ''),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: selectedState,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
                    decoration: box('Please Select Your State'),
                    items: states.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) => setState(() => selectedState = v),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() => isCity = true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isCity ? Colors.black : Colors.white,
                            foregroundColor: isCity ? Colors.white : Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: const BorderSide(color: Colors.black26),
                            ),
                          ),
                          child: const Text('City', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() => isCity = false),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: !isCity ? Colors.black : Colors.white,
                            foregroundColor: !isCity ? Colors.white : Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: const BorderSide(color: Colors.black26),
                            ),
                          ),
                          child: const Text('Village', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cityController,
                    style: const TextStyle(fontSize: 15),
                    decoration: box(isCity ? 'Type Your City' : 'Type Your Village'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: selectedProfession,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
                    decoration: box('Please Select Your Profession'),
                    items: professions.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                    onChanged: (v) => setState(() => selectedProfession = v),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text('Login', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String name;
  const HomePage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiq Slot')),
      body: Center(
        child: Text(
          'Welcome $name!\nLogin ho gaya, app chal raha hai.',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
