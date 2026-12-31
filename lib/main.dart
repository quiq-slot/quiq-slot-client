import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

Color themeC = const Color(0xFFC9A86A);
String userName = 'Rahul Kumar';
String userCity = 'MG Road, Bengaluru';
String myPic = 'kurta_wala.jpg';
int tokenNo = 0;
List<Map<String, dynamic>> bookings = [];
Set<String> favs = {};
bool locPerm = false;
bool notiPerm = false;

const profilePics = ['baal_rang_wala.jpg','bindi_wali.jpg','chashma_wala.jpg','chashma_wali.jpg','chote_baal_wala.jpg','choti_wali.jpg','clean_shave_wala.jpg','dadi_wala.jpg','dupatta_wali.jpg','ghunghrale_baal_wali.jpg','hansne_wala.jpg','hoodie_wala.jpg','hoodie_wali.jpg','jacket_wala.jpg','kaan_bali_wala.jpg','kurta_wala.jpg','lambe_baal_wali.jpg','moonch_wala.jpg','pagdi_wala.jpg','ponytail_wali.jpg','style_wala.jpg','style_wali.jpg','topi_wala.jpg','topi_wali.jpg'];

const categories = [
  ['Clinic','cat_clinic.jpg'],['Cutting Shop','cat_cutting_shop.jpg'],['Cycle','cat_cycle.jpg'],
  ['Hotel','cat_hotel.jpg'],['Lawyer','cat_lawyer.jpg'],['Mechanic','cat_mechanic.jpg'],
  ['More','cat_more.jpg'],['Beauty Parlour','cat_beauty_parlour.jpg'],['Bike','cat_bike.jpg'],
  ['Bus','cat_bus.jpg'],['Cake','cat_cake.jpg'],['Car','cat_car.jpg'],['Repair','cat_repair.jpg'],
  ['Restaurant','cat_restaurant.jpg'],['Salon','cat_salon.jpg'],['School','cat_school.jpg'],
  ['Spa','cat_spa.jpg'],['Tailor','cat_tailor.jpg'],['Tuition','cat_tuition.jpg']
];

class Shop {
  final String name, cat, img, rate, rev, place;
  final List<List<dynamic>> svc;
  const Shop(this.name, this.cat, this.img, this.rate, this.rev, this.place, this.svc);
}

const shops = [
  Shop('Perfect Fit Tailor','Tailor','perfect_fit_tailor.jpg','4.6','128','MG Road • 0.8 km',[['Kurta Stitching',499],['Pant Stitching',399],['Alteration',149]]),
  Shop('Style Studio Salon','Salon','style_studio_salon.jpg','4.7','210','Linking Road • 1.5 km',[['Haircut',249],['Beard',99],['Facial',699]]),
  Shop('City Care Clinic','Clinic','city_care_clinic.jpg','4.8','340','MG Road • 1.1 km',[['Doctor Checkup',300],['Blood Test',499]]),
  Shop('Beauty Parlour','Beauty Parlour','beauty_parlour.jpg','4.7','156','MG Road • 0.9 km',[['Facial',599],['Threading',50],['Mehndi',299]]),
  Shop('Cake Bakery','Cake','cake_bakery.jpg','4.6','98','MG Road • 0.6 km',[['Birthday Cake',499],['Pastry',80]]),
  Shop('Hotel','Hotel','hotel.jpg','4.5','265','MG Road • 2.0 km',[['Room Booking',1499],['Table Booking',0]]),
  Shop('Relax Spa','Spa','relax_spa.jpg','4.6','87','City Mall • 1.8 km',[['Massage',799],['Steam',399]]),
  Shop('Mechanic','Mechanic','mechanic.jpg','4.6','143','MG Road • 0.7 km',[['Bike Service',499],['Puncture Repair',100]]),
];

Widget topBar(BuildContext context, VoidCallback refresh) => Row(children: [
      CircleAvatar(radius: 22, backgroundColor: Colors.white,
          child: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
              onPressed: () => Navigator.pop(context))),
      const Spacer(),
      CircleAvatar(radius: 22, backgroundColor: Colors.white,
          child: IconButton(icon: const Icon(Icons.refresh, color: Colors.black, size: 20),
              onPressed: () {
                refresh();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Refreshed')));
              })),
    ]);

Widget refreshable(Widget child, VoidCallback f) =>
    RefreshIndicator(onRefresh: () async => f(), child: child);

class MagicBomb extends StatefulWidget {
  const MagicBomb({super.key});
  @override
  State<MagicBomb> createState() => _MagicBombState();
}

class _MagicBombState extends State<MagicBomb> with SingleTickerProviderStateMixin {
  late final AnimationController c;
  final rnd = Random();
  late final List<List<double>> p;
  final cols = [Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.pink, Colors.purple, Colors.teal, const Color(0xFFC9A86A)];

  @override
  void initState() {
    super.initState();
    p = List.generate(90, (_) => [rnd.nextDouble(), rnd.nextDouble() * 0.4, 4 + rnd.nextDouble() * 7, rnd.nextDouble() * 6.28]);
    c = AnimationController(vsync: this, duration: const Duration(seconds: 3))..forward();
  }

  @override
  void dispose() { c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: c,
        builder: (_, __) => CustomPaint(painter: _BombPainter(p, cols, c.value), size: Size.infinite),
      );
}

class _BombPainter extends CustomPainter {
  final List<List<double>> p;
  final List<Color> cols;
  final double t;
  _BombPainter(this.p, this.cols, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < p.length; i++) {
      final x = (p[i][0] + sin(t * 6 + p[i][3]) * 0.03) * size.width;
      final y = ((p[i][1] + t * 0.85) % 1.05) * size.height;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p[i][3] + t * 9);
      canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: p[i][2], height: p[i][2] * 0.45),
          Paint()..color = cols[i % cols.length]);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_BombPainter old) => old.t != t;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, title: 'Quiq Slot', home: LoginPage());
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nameC = TextEditingController();
  final phoneC = TextEditingController();
  final otpC = TextEditingController();
  bool otpSent = false;
  String? profession;
  final professions = ['Student','Government Employee','Private Employee','Business Owner','Shop Owner','Doctor','Teacher','Engineer','Nurse / Medical Staff','Lawyer','Police','Army / Defence','Bank Employee','IT Professional','Salesman','Farmer','Driver','Delivery Boy','Mechanic','Electrician','Plumber','Carpenter','Tailor','Cook / Chef','Security Guard','Housewife','Freelancer','Worker / Labour','Retired','Job Seeker','Other'];

  void msg(String t) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  InputDecoration box(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
        filled: true, fillColor: Colors.white.withOpacity(0.95), isDense: true, counterText: '',
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF999999))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF999999))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.black, width: 1.6)),
      );

  Widget field(TextEditingController c, String hint, {TextInputType? kb, int? max}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: SizedBox(height: 48, child: TextField(controller: c, keyboardType: kb, maxLength: max,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), decoration: box(hint))),
      );

  void login() {
    if (nameC.text.trim().isEmpty) return msg('Please enter your name');
    if (phoneC.text.length != 10) return msg('Please enter a 10-digit mobile number');
    if (!otpSent) return msg('Please tap Send OTP first');
    if (otpC.text != '1234') return msg('Wrong OTP');
    if (profession == null) return msg('Please select your profession');
    userName = nameC.text.trim();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(children: [
        Positioned.fill(child: Image.asset('login_bg.jpg', fit: BoxFit.fill)),
        SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(24, 0, 24, MediaQuery.of(context).viewInsets.bottom + 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.36),
              field(nameC, 'Name'),
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(child: field(phoneC, 'Mobile Number', kb: TextInputType.phone, max: 10)),
                const SizedBox(width: 8),
                SizedBox(height: 48, child: ElevatedButton(
                  onPressed: () {
                    if (phoneC.text.length == 10) { setState(() => otpSent = true); msg('OTP Sent: 1234'); }
                    else msg('Please enter a 10-digit mobile number');
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white,
                      elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: const Text('Send OTP', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                )),
              ]),
              field(otpC, 'OTP', kb: TextInputType.number, max: 4),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: SizedBox(height: 48, child: DropdownButtonFormField<String>(
                  value: profession,
                  isExpanded: true,
                  menuMaxHeight: 320,
                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
                  decoration: box('Please Select Your Profession'),
                  items: professions.map((p) => DropdownMenuItem(value: p, child: Text(p, overflow: TextOverflow.ellipsis))).toList(),
                  onChanged: (v) => setState(() => profession = v),
                )),
              ),
              const SizedBox(height: 12),
              SizedBox(height: 52, child: ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white,
                    elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('Login', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              )),
            ]),
          ),
        ),
      ]),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String query = '';
  bool favOnly = false;
  bool catFilter = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => askPerms());
  }

  Future<void> askPerms() async {
    if (!locPerm) {
      locPerm = await showDialog<bool>(context: context, barrierDismissible: false, builder: (_) => AlertDialog(
        title: const Text('Allow Location?'),
        content: const Text('Quiq Slot wants to use your location to show shops near you.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Don't Allow")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Allow')),
        ],
      )) ?? false;
    }
    if (!mounted) return;
    if (!notiPerm) {
      notiPerm = await showDialog<bool>(context: context, barrierDismissible: false, builder: (_) => AlertDialog(
        title: const Text('Allow Notifications?'),
        content: const Text('Quiq Slot wants to send you booking and token updates.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Don't Allow")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Allow')),
        ],
      )) ?? false;
    }
    if (mounted) setState(() {});
  }

  Widget bg(Widget child) => Container(
        decoration: const BoxDecoration(color: Color(0xFFFBF7EE),
            image: DecorationImage(image: AssetImage('background.jpg'), fit: BoxFit.cover, opacity: 0.35)),
        child: child,
      );

  void openShop(Shop s) => Navigator.push(context, MaterialPageRoute(builder: (_) => ShopPage(shop: s))).then((_) => setState(() {}));

  void seeAll() {
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => StatefulBuilder(
      builder: (ctx, setS) => Scaffold(body: SafeArea(child: bg(
        refreshable(
          ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(16), children: [
            topBar(ctx, () => setS(() {})),
            const SizedBox(height: 12),
            const Text('All Shops', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.72),
              itemCount: shops.length, itemBuilder: (_, i) => shopCard(shops[i]),
            ),
          ]),
          () => setS(() {}),
        ),
      ))),
    ))).then((_) => setState(() {}));
  }

  Widget pill(String t, Color c) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Text(t, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: c)),
      );

  Widget shopCard(Shop s) {
    return Container(
      decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(children: [
          GestureDetector(onTap: () => openShop(s), child: Image.asset(s.img, height: 118, width: double.infinity, fit: BoxFit.cover)),
          Positioned(top: 8, left: 8, child: pill('★ ${s.rate}', Colors.black)),
          Positioned(bottom: 8, left: 8, child: pill('● Open Now', themeC)),
          Positioned(top: 8, right: 8, child: GestureDetector(
            onTap: () => setState(() => favs.contains(s.name) ? favs.remove(s.name) : favs.add(s.name)),
            child: CircleAvatar(radius: 17, backgroundColor: Colors.white,
                child: Icon(favs.contains(s.name) ? Icons.favorite : Icons.favorite_border, size: 18, color: const Color(0xFFE91E63))),
          )),
        ]),
        Padding(
          padding: const EdgeInsets.all(11),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text('★ ${s.rate} (${s.rev} reviews)', style: const TextStyle(color: Color(0xFFE8E8E8), fontSize: 13)),
            Text('⌖ ${s.place}', style: const TextStyle(color: Color(0xFFE8E8E8), fontSize: 13)),
            const SizedBox(height: 9),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => openShop(s),
              style: ElevatedButton.styleFrom(backgroundColor: themeC, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9))),
              child: const Text('Book Slot'),
            )),
          ]),
        ),
      ]),
    );
  }

  Widget catItem(List<String> c, double size) => GestureDetector(
        onTap: () => setState(() { tab = 0; favOnly = false; catFilter = true; query = c[0]; }),
        child: SizedBox(width: size + 26, child: Column(children: [
          CircleAvatar(radius: size / 2, backgroundImage: AssetImage(c[1])),
          const SizedBox(height: 4),
          Text(c[0], textAlign: TextAlign.center, maxLines: 2, softWrap: true,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, height: 1.1)),
        ])),
      );

  Widget iconBtn(IconData i, VoidCallback f) => GestureDetector(onTap: f,
      child: CircleAvatar(radius: 22, backgroundColor: Colors.white, child: Icon(i, size: 20, color: Colors.black)));

  void goPics() => Navigator.push(context, MaterialPageRoute(builder: (_) => const PicsPage())).then((_) => setState(() {}));

  Widget homeTab() {
    var list = catFilter
        ? shops.where((s) => s.cat == query).toList()
        : shops.where((s) => (s.name + s.cat).toLowerCase().contains(query.toLowerCase())).toList();
    if (favOnly) list = list.where((s) => favs.contains(s.name)).toList();
    return RefreshIndicator(
      onRefresh: () async => setState(() {}),
      child: ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.only(bottom: 100), children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(children: [
          Row(children: [
            Builder(builder: (ctx) => iconBtn(Icons.menu, () => Scaffold.of(ctx).openDrawer())),
            const SizedBox(width: 8),
            GestureDetector(onTap: goPics, child: CircleAvatar(radius: 26, backgroundImage: AssetImage(myPic))),
            const SizedBox(width: 8),
            Expanded(child: GestureDetector(
              onTap: () => setState(() { query = ''; favOnly = false; catFilter = false; }),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                RichText(text: TextSpan(style: const TextStyle(fontFamily: 'serif', fontSize: 29, fontWeight: FontWeight.w900, color: Colors.black), children: [
                  const TextSpan(text: 'Qu'), TextSpan(text: 'ı', style: TextStyle(color: themeC)), const TextSpan(text: 'q '),
                  TextSpan(text: 'Slot', style: TextStyle(color: themeC)),
                ])),
                Text('SAVE YOUR TIME', style: TextStyle(fontSize: 10, letterSpacing: 3, fontWeight: FontWeight.bold, color: themeC)),
              ]),
            )),
            Stack(children: [iconBtn(Icons.notifications_none, () {}),
              const Positioned(top: 8, right: 10, child: CircleAvatar(radius: 4.5, backgroundColor: Colors.red))]),
            const SizedBox(width: 6),
            iconBtn(Icons.favorite_border, () => setState(() { favOnly = true; query = ''; catFilter = false; })),
          ]),
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() { query = v; favOnly = false; catFilter = false; }),
            decoration: InputDecoration(hintText: 'Search shops, services near you', filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none)),
          ),
        ]),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(color: Colors.black.withOpacity(0.62), borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          RichText(text: const TextSpan(style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.white), children: [
            TextSpan(text: "Today's slot, "), TextSpan(text: 'without the queue', style: TextStyle(color: Color(0xFF5EEAD4))),
          ])),
          const Padding(padding: EdgeInsets.symmetric(vertical: 4),
              child: Text('Book a time and walk straight in', style: TextStyle(fontSize: 12, color: Color(0xFFE8E8E8)))),
          ElevatedButton(onPressed: seeAll, style: ElevatedButton.styleFrom(backgroundColor: themeC, foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))), child: const Text('Book Slot →')),
        ]),
      ),
      SizedBox(height: 122, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: categories.map((c) => Padding(padding: const EdgeInsets.only(right: 8), child: catItem(c, 62))).toList())),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [
          Expanded(child: Text(favOnly ? 'Favorite Shops' : (query.isEmpty ? 'Recommended Shops' : '$query Shops'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          GestureDetector(onTap: seeAll,
              child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Text('See All ›', style: TextStyle(color: themeC, fontWeight: FontWeight.bold, fontSize: 14)))),
        ]),
      ),
      if (list.isEmpty) const Padding(padding: EdgeInsets.all(16), child: Text('No shop found')),
      GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.72),
        itemCount: list.length, itemBuilder: (_, i) => shopCard(list[i]),
      ),
      ]),
    );
  }

  void sharePop(bool service) {
    final a = TextEditingController(), b = TextEditingController(), m = TextEditingController();
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text(service ? 'Share Your Service' : 'Share With Friend'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        if (service) TextField(controller: a, decoration: const InputDecoration(hintText: 'Shop Name')),
        TextField(controller: b, decoration: InputDecoration(hintText: service ? 'Owner Name' : 'Name')),
        TextField(controller: m, keyboardType: TextInputType.phone, decoration: const InputDecoration(hintText: 'Mobile Number')),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white),
          onPressed: () {
            if (m.text.length < 10) return;
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('WhatsApp sharing coming soon')));
          },
          child: const Text('Share on WhatsApp'),
        ),
      ],
    ));
  }

  Widget drawerBtn(IconData i, String t, VoidCallback f) => ListTile(
        leading: Container(width: 36, height: 36,
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.07), borderRadius: BorderRadius.circular(11)),
            child: Icon(i, size: 18, color: themeC)),
        title: Text(t), onTap: () { Navigator.pop(context); f(); },
      );

  @override
  Widget build(BuildContext context) {
    final pages = [
      homeTab(),
      refreshable(
        ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.fromLTRB(16, 16, 16, 100), children: [
          const Text('Category', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, crossAxisSpacing: 8, mainAxisSpacing: 16, childAspectRatio: 0.72),
            itemCount: categories.length,
            itemBuilder: (_, i) => Center(child: catItem(categories[i], 62)),
          ),
        ]),
        () => setState(() {}),
      ),
      const BookingsPage(),
      homeTab(),
      ProfilePage(refresh: () => setState(() {})),
    ];
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(child: ListView(children: [
          Padding(padding: const EdgeInsets.all(16), child: Row(children: [
            GestureDetector(onTap: () { Navigator.pop(context); goPics(); }, child: CircleAvatar(radius: 26, backgroundImage: AssetImage(myPic))),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(userName, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(userCity, style: const TextStyle(fontSize: 13, color: Colors.black54)),
            ])),
          ])),
          drawerBtn(Icons.person_outline, 'Profile', () => setState(() => tab = 4)),
          drawerBtn(Icons.grid_view, 'Category', () => setState(() => tab = 1)),
          drawerBtn(Icons.settings, 'Settings', () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingPage(refresh: () => setState(() {}))))),
          drawerBtn(Icons.home_outlined, 'My Shop', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SimplePage(title: 'My Shop', text: 'You do not have a shop yet.\n\n+ Add Your Shop')))),
          drawerBtn(Icons.receipt_long, 'My Booking', () => setState(() => tab = 2)),
          drawerBtn(Icons.favorite_border, 'Favorite', () => setState(() { tab = 0; favOnly = true; query = ''; catFilter = false; })),
          drawerBtn(Icons.history, 'History', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryPage()))),
          drawerBtn(Icons.info_outline, 'About', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SimplePage(title: 'About', text: 'Quiq Slot\nBook a slot at a nearby shop without the queue.')))),
          drawerBtn(Icons.share, 'Share Your Service', () => sharePop(true)),
          drawerBtn(Icons.people, 'Share With Friend', () => sharePop(false)),
          drawerBtn(Icons.logout, 'Logout', () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()))),
        ]))),
      body: SafeArea(child: bg(pages[tab])),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(30)),
        child: Row(children: [
          navItem(0, Icons.home, 'Home'), navItem(1, Icons.grid_view, 'Categories'),
          navItem(2, Icons.receipt_long, 'Orders'), navItem(3, Icons.favorite_border, 'Saved'),
          navItem(4, Icons.person_outline, 'Profile'),
        ]),
      ),
    );
  }

  Widget navItem(int i, IconData icon, String t) {
    final act = tab == i;
    return Expanded(child: GestureDetector(
      onTap: () => setState(() { tab = i; if (i == 3) { favOnly = true; query = ''; catFilter = false; } if (i == 0) { favOnly = false; query = ''; catFilter = false; } }),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CircleAvatar(radius: 20, backgroundColor: act ? themeC : Colors.transparent,
            child: Icon(icon, size: 20, color: act ? Colors.white : const Color(0xFFCCCCCC))),
        Text(t, style: TextStyle(fontSize: 11, color: act ? Colors.white : const Color(0xFFCCCCCC),
            fontWeight: act ? FontWeight.bold : FontWeight.normal)),
      ]),
    ));
  }
}

class ShopPage extends StatefulWidget {
  final Shop shop;
  const ShopPage({super.key, required this.shop});
  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  int svcIdx = -1, dateIdx = 0, hour = 11, minute = 0;
  String ampm = 'AM', mode = 'h';
  bool showBook = false;
  final noteC = TextEditingController();
  final months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  final days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];

  String get time => '$hour:${minute.toString().padLeft(2, '0')} $ampm';
  DateTime get selDay => DateTime.now().add(Duration(days: dateIdx));
  String get dateTxt => '${selDay.day} ${months[selDay.month - 1]} ${selDay.year}';

  void pickClock(Offset p) {
    final dx = p.dx - 115, dy = p.dy - 115;
    var ang = (atan2(dx, -dy) * 180 / pi + 360) % 360;
    setState(() {
      if (mode == 'h') { hour = (ang / 30).round() % 12; if (hour == 0) hour = 12; }
      else minute = ((ang / 6 / 5).round() * 5) % 60;
    });
  }

  Widget hand(double len, double w, Color c, double deg) => Positioned(
        left: 115 - w / 2, top: 115 - len,
        child: Transform.rotate(angle: deg * pi / 180, alignment: Alignment.bottomCenter,
            child: Container(width: w, height: len, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(4)))),
      );

  void confirm() {
    tokenNo++;
    final b = {'shop': widget.shop.name,
      'svc': svcIdx < 0 ? 'General Booking' : widget.shop.svc[svcIdx][0],
      'price': svcIdx < 0 ? 0 : widget.shop.svc[svcIdx][1],
      'date': dateTxt, 'time': time, 'note': noteC.text, 'status': 'Upcoming',
      'token': '${widget.shop.name[0]}${205 + tokenNo}',
      'id': 'BK${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}'};
    bookings.insert(0, b);
    showDialog(context: context, builder: (ctx) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            CircleAvatar(radius: 37, backgroundColor: themeC, child: const Icon(Icons.check, size: 40, color: Colors.white)),
            const SizedBox(height: 12),
            Text('Congratulations!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: themeC)),
            const Text('Slot book ho gaya', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('${b['shop']}\n${b['svc']} • Rs ${b['price']}\n${b['date']} • ${b['time']}\nID ${b['id']}',
                textAlign: TextAlign.center),
            tokenBox(b),
            const Text('10 minute pehle pahunch jana', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: themeC, foregroundColor: Colors.white),
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pushReplacement(context, MaterialPageRoute(
                    builder: (_) => const Scaffold(body: SafeArea(child: BookingsPage()))));
              },
              child: const Text('My Booking Dekho'),
            )),
            SizedBox(width: double.infinity, child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white),
              onPressed: () => ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Calling coming soon'))),
              child: const Text('Call / WhatsApp'),
            )),
            TextButton(onPressed: () { Navigator.pop(ctx); Navigator.pop(context); }, child: const Text('Back to Home')),
          ]),
        ),
        const Positioned.fill(child: IgnorePointer(child: MagicBomb())),
      ]),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.shop;
    return Scaffold(body: SafeArea(child: Container(
      decoration: const BoxDecoration(color: Color(0xFFFBF7EE),
          image: DecorationImage(image: AssetImage('background.jpg'), fit: BoxFit.cover, opacity: 0.35)),
      child: refreshable(
        ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(16), children: [
        topBar(context, () => setState(() {})),
        const SizedBox(height: 12),
        ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset(s.img, height: 200, width: double.infinity, fit: BoxFit.cover)),
        Text(s.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text('★ ${s.rate} (${s.rev} reviews) • ${s.place}\n9 AM - 9 PM • Open Now', style: const TextStyle(color: Colors.black54)),
        bookBtn('Call / WhatsApp', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Calling coming soon')))),
        const SizedBox(height: 16),
        const Text('Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('Service select karo, ya bina select kiye bhi booking kar sakte ho',
            style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 2.9),
          itemCount: s.svc.length,
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => setState(() { svcIdx = svcIdx == i ? -1 : i; showBook = true; }),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  color: svcIdx == i ? themeC.withOpacity(0.35) : Colors.white.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: svcIdx == i ? themeC : Colors.black12, width: svcIdx == i ? 2 : 1)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Row(children: [
                  Expanded(child: Text('${s.svc[i][0]}', maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black))),
                  if (svcIdx == i) Icon(Icons.check_circle, color: themeC, size: 16),
                ]),
                Text('Rs ${s.svc[i][1]}', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
              ]),
            ),
          ),
        ),
        if (!showBook) bookBtn('Book Now', () => setState(() => showBook = true)),
        if (showBook) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.85), borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(svcIdx < 0 ? 'General Booking' : '${s.svc[svcIdx][0]} • Rs ${s.svc[svcIdx][1]}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text('Choose date', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 86, child: ListView(scrollDirection: Axis.horizontal, children: List.generate(7, (i) {
                final d = DateTime.now().add(Duration(days: i));
                final sel = dateIdx == i;
                return GestureDetector(
                  onTap: () => setState(() => dateIdx = i),
                  child: Container(width: 62, margin: const EdgeInsets.only(right: 10, top: 6, bottom: 6),
                    decoration: BoxDecoration(color: sel ? themeC : Colors.white, borderRadius: BorderRadius.circular(14)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(i == 0 ? 'Today' : days[d.weekday - 1], style: TextStyle(fontSize: 12, color: sel ? Colors.white : Colors.black54)),
                      Text('${d.day}', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: sel ? Colors.white : Colors.black)),
                      Text(months[d.month - 1], style: TextStyle(fontSize: 12, color: sel ? Colors.white : Colors.black54)),
                    ])),
                );
              }))),
              const Text('Set time on the round clock', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Center(child: Column(children: [
                Text(time, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: themeC)),
                Text(mode == 'h' ? 'First choose the hour' : 'Now choose minutes',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black54)),
                GestureDetector(
                  onTapDown: (d) => pickClock(d.localPosition),
                  onPanUpdate: (d) => pickClock(d.localPosition),
                  onTapUp: (_) { if (mode == 'h') setState(() => mode = 'm'); },
                  onPanEnd: (_) { if (mode == 'h') setState(() => mode = 'm'); },
                  child: Container(
                    width: 230, height: 230, margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.38), border: Border.all(color: themeC, width: 3)),
                    child: Stack(children: [
                      hand(60, 6, Colors.black, (hour % 12) * 30 + minute * 0.5),
                      hand(86, 4, themeC, minute * 6.0),
                      for (int i = 1; i <= 12; i++)
                        Positioned(
                          left: 115 + 88 * sin(i * 30 * pi / 180) - 16,
                          top: 115 - 88 * cos(i * 30 * pi / 180) - 16,
                          child: Container(width: 32, height: 32,
                            decoration: BoxDecoration(shape: BoxShape.circle,
                                color: (mode == 'h' ? hour : (minute ~/ 5 == 0 ? 12 : minute ~/ 5)) == i ? themeC : Colors.transparent),
                            alignment: Alignment.center,
                            child: Text('$i', style: TextStyle(fontWeight: FontWeight.bold,
                                color: (mode == 'h' ? hour : (minute ~/ 5 == 0 ? 12 : minute ~/ 5)) == i ? Colors.white : Colors.black87))),
                        ),
                      Positioned(left: 108, top: 108, child: CircleAvatar(radius: 7, backgroundColor: themeC)),
                    ]),
                  ),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  chip('AM', ampm == 'AM', () => setState(() => ampm = 'AM')),
                  chip('PM', ampm == 'PM', () => setState(() => ampm = 'PM')),
                  chip('Hour again', false, () => setState(() => mode = 'h')),
                ]),
              ])),
              const SizedBox(height: 14),
              TextField(controller: noteC, decoration: const InputDecoration(hintText: 'Write a note', filled: true, fillColor: Colors.white, border: OutlineInputBorder())),
              bookBtn('Confirm Slot', confirm),
            ]),
          ),
        ],
        ]),
        () => setState(() {}),
      ),
    )));
  }

  Widget chip(String t, bool sel, VoidCallback f) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(onTap: f, child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(color: sel ? themeC : Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.black12)),
          child: Text(t, style: TextStyle(color: sel ? Colors.white : Colors.black, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
        )),
      );
}

Widget bookBtn(String t, VoidCallback f) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: f,
        style: ElevatedButton.styleFrom(backgroundColor: themeC, foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9))),
        child: Text(t, style: const TextStyle(fontSize: 15)),
      )),
    );

Widget tokenBox(Map b) => Container(
      margin: const EdgeInsets.symmetric(vertical: 12), padding: const EdgeInsets.all(14), width: double.infinity,
      decoration: BoxDecoration(color: const Color(0xFF111111), borderRadius: BorderRadius.circular(16), border: Border.all(color: themeC, width: 3)),
      child: Column(children: [
        const Text('Token No.', style: TextStyle(color: Colors.white, fontSize: 13)),
        Text('${b['token']}', style: const TextStyle(color: Color(0xFF5EEAD4), fontSize: 44, fontWeight: FontWeight.bold)),
        const Text('Entry only on showing this token at the shop', style: TextStyle(color: Colors.white, fontSize: 13), textAlign: TextAlign.center),
      ]),
    );

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});
  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  void askCancel(Map b) {
    final r = TextEditingController();
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Why are you cancelling?'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('${b['shop']} • ${b['date']} • ${b['time']}'),
        TextField(controller: r, maxLines: 3, decoration: const InputDecoration(hintText: 'Type reason, like no time, some work came up')),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('No, keep it')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE53935), foregroundColor: Colors.white),
          onPressed: () {
            if (r.text.trim().isEmpty) return;
            setState(() { b['status'] = 'Cancelled'; b['reason'] = r.text.trim(); });
            Navigator.pop(context);
          },
          child: const Text('Confirm Cancel'),
        ),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final up = bookings.where((b) => b['status'] != 'Cancelled').toList();
    return refreshable(
      ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.fromLTRB(16, 16, 16, 100), children: [
        const Text('My Booking', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        if (up.isEmpty) const Padding(padding: EdgeInsets.only(top: 12), child: Text('No bookings')),
        ...up.map((b) => Container(
          margin: const EdgeInsets.symmetric(vertical: 6), padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Text('${b['shop']}', style: const TextStyle(fontWeight: FontWeight.bold))),
              Text('Upcoming', style: TextStyle(color: themeC, fontWeight: FontWeight.bold))]),
            Text('${b['svc']} • ${b['date']} • ${b['time']} • Rs ${b['price']}\nID ${b['id']}',
                style: const TextStyle(color: Colors.black54, fontSize: 13)),
            tokenBox(b),
            bookBtn('Call / WhatsApp', () {}),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => askCancel(b),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE53935), foregroundColor: Colors.white),
              child: const Text('Cancel'),
            )),
          ]),
        )),
      ]),
      () => setState(() {}),
    );
  }
}

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});
  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: refreshable(
      ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(16), children: [
        topBar(context, () => setState(() {})),
        const Text('History', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        if (bookings.isEmpty) const Text('No history'),
        ...bookings.map((b) => Container(
          margin: const EdgeInsets.symmetric(vertical: 6), padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Text('${b['shop']}', style: const TextStyle(fontWeight: FontWeight.bold))),
              Text('${b['status']}', style: TextStyle(fontWeight: FontWeight.bold,
                  color: b['status'] == 'Cancelled' ? const Color(0xFFE53935) : themeC))]),
            Text('${b['svc']} • ${b['date']} • ${b['time']} • Rs ${b['price']}\nID ${b['id']}\nToken No. ${b['token']}${b['reason'] != null ? '\nReason: ${b['reason']}' : ''}',
                style: const TextStyle(color: Colors.black54, fontSize: 13)),
          ]),
        )),
      ]),
      () => setState(() {}),
    )));
  }
}

class ProfilePage extends StatefulWidget {
  final VoidCallback refresh;
  const ProfilePage({super.key, required this.refresh});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final nameC = TextEditingController(text: userName);
  String gender = 'Male', saved = '';
  @override
  Widget build(BuildContext context) {
    return refreshable(
      ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.fromLTRB(16, 16, 16, 100), children: [
        const Text('Profile', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PicsPage())).then((_) => setState(() {})),
          child: Align(alignment: Alignment.centerLeft, child: CircleAvatar(radius: 45, backgroundImage: AssetImage(myPic))),
        ),
        const Text('Tap photo to see all pictures', style: TextStyle(color: Colors.black54, fontSize: 13)),
        TextField(controller: nameC, decoration: const InputDecoration(filled: true, fillColor: Colors.white)),
        const TextField(decoration: InputDecoration(hintText: '9876543210', filled: true, fillColor: Colors.white)),
        TextField(controller: TextEditingController(text: userCity), decoration: const InputDecoration(filled: true, fillColor: Colors.white)),
        DropdownButtonFormField<String>(value: gender, decoration: const InputDecoration(filled: true, fillColor: Colors.white),
            items: const [DropdownMenuItem(value: 'Male', child: Text('Male')), DropdownMenuItem(value: 'Female', child: Text('Female'))],
            onChanged: (v) => setState(() => gender = v!)),
        bookBtn('Save', () => setState(() { userName = nameC.text; saved = 'Saved'; widget.refresh(); })),
        Text(saved, style: TextStyle(color: themeC, fontWeight: FontWeight.bold)),
      ]),
      () => setState(() {}),
    );
  }
}

class PicsPage extends StatefulWidget {
  const PicsPage({super.key});
  @override
  State<PicsPage> createState() => _PicsPageState();
}

class _PicsPageState extends State<PicsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: refreshable(
      ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(16), children: [
        topBar(context, () => setState(() {})),
        const Text('Choose profile picture', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const Text('Tap the picture you like, it will be set', style: TextStyle(color: Colors.black54, fontSize: 13)),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 14, mainAxisSpacing: 14),
          itemCount: profilePics.length,
          itemBuilder: (_, i) => GestureDetector(
            onTap: () { setState(() => myPic = profilePics[i]); Navigator.pop(context); },
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: profilePics[i] == myPic ? themeC : Colors.white, width: 3)),
              child: CircleAvatar(backgroundImage: AssetImage(profilePics[i])),
            ),
          ),
        ),
      ]),
      () => setState(() {}),
    )));
  }
}

class SettingPage extends StatefulWidget {
  final VoidCallback refresh;
  const SettingPage({super.key, required this.refresh});
  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  String lang = 'English';
  final langs = ['English','Kannada','Telugu','Tamil','Malayalam','Hindi','Marathi'];
  final colors = [const Color(0xFF0A8A7A), const Color(0xFF1565C0), const Color(0xFF7B1FA2), const Color(0xFFEF6C00),
    const Color(0xFFE91E63), const Color(0xFF111111), const Color(0xFFC9A86A), const Color(0xFFEED9B0)];

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: refreshable(
      ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(16), children: [
        topBar(context, () => setState(() {})),
        const Text('Settings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        const Text('Language', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        DropdownButtonFormField<String>(value: lang, decoration: const InputDecoration(filled: true, fillColor: Colors.white),
            items: langs.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
            onChanged: (v) => setState(() => lang = v!)),
        const SizedBox(height: 16),
        const Text('Colour', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Wrap(spacing: 14, runSpacing: 14, children: colors.map((c) => GestureDetector(
          onTap: () => setState(() { themeC = c; widget.refresh(); }),
          child: Container(width: 46, height: 46,
              decoration: BoxDecoration(shape: BoxShape.circle, color: c, border: Border.all(color: themeC == c ? Colors.black : Colors.white, width: 3))),
        )).toList()),
        bookBtn('Save', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved')))),
        ListTile(title: const Text('Notification'), trailing: Text(notiPerm ? 'On' : 'Off')),
        ListTile(title: const Text('Location'), trailing: Text(locPerm ? 'MG Road' : 'Off')),
      ]),
      () => setState(() {}),
    )));
  }
}

class SimplePage extends StatefulWidget {
  final String title, text;
  const SimplePage({super.key, required this.title, required this.text});
  @override
  State<SimplePage> createState() => _SimplePageState();
}

class _SimplePageState extends State<SimplePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: refreshable(
      ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(16), children: [
        topBar(context, () => setState(() {})),
        Text(widget.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Container(padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)), child: Text(widget.text)),
      ]),
      () => setState(() {}),
    )));
  }
}
