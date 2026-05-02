import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // ✅ Splash Screen
    );
  }
}

/////////////////////////////////////////////////////
// SPLASH SCREEN
/////////////////////////////////////////////////////
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.shopping_bag, // ✅ Icon Added
              size: 80,
              color: Colors.white,
            ),

            SizedBox(height: 15),

            Text(
              "SalesFlo",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/////////////////////////////////////////////////////
// DASHBOARD (UNCHANGED)
/////////////////////////////////////////////////////
class DashboardScreen extends StatelessWidget {

  void goTo(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(title: title),
      ),
    );
  }

  Widget infoCard(BuildContext context, Color color, String title,
      String value, IconData icon) {
    return Expanded(
      child: GestureDetector(
        onTap: () => goTo(context, title),
        child: Container(
          margin: EdgeInsets.all(8),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color,
                child: Icon(icon, color: Colors.white),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                  Text(value,
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget taskTile(BuildContext context, String title, String time) {
    return ListTile(
      leading: CircleAvatar(child: Icon(Icons.work)),
      title: Text(title),
      trailing: Text(time),
      onTap: () => goTo(context, title),
    );
  }

  Widget customerTile(BuildContext context, String name, String price) {
    return ListTile(
      leading: CircleAvatar(child: Icon(Icons.person)),
      title: Text(name),
      trailing: Text(price),
      onTap: () => goTo(context, name),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("SalesFlo"),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () => goTo(context, "Notifications"),
          ),
          SizedBox(width: 10),
          GestureDetector(
            onTap: () => goTo(context, "Profile"),
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/sami.jpg"),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text("Hello, sami 😊",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text("Welcome back!"),
              SizedBox(height: 15),

              Row(
                children: [
                  infoCard(context, Colors.green, "Today's Sales", "₹1,24,500",
                      Icons.currency_rupee),
                  infoCard(context, Colors.blue, "Total Orders", "134",
                      Icons.shopping_cart),
                ],
              ),

              Row(
                children: [
                  infoCard(context, Colors.orange, "New Leads", "28",
                      Icons.person_add),
                  infoCard(context, Colors.purple, "Pending Tasks", "8",
                      Icons.pending),
                ],
              ),

              SizedBox(height: 20),

              Text("Monthly Sales",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

              GestureDetector(
                onTap: () => goTo(context, "Sales Graph"),
                child: Container(
                  height: 150,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(child: Text("Graph Here 📊")),
                ),
              ),

              Text("Today's Tasks",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Card(
                child: Column(
                  children: [
                    taskTile(context, "Call Mr. Zaviyar", "10:00 AM"),
                    taskTile(context, "Follow up with ABC Corp", "12:30 PM"),
                    taskTile(context, "Meeting with Metro Mart", "03:00 PM"),
                  ],
                ),
              ),

              SizedBox(height: 15),

              Text("Top Customers",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Card(
                child: Column(
                  children: [
                    customerTile(context, "Reliance Store", "₹5,40,000"),
                    customerTile(context, "Excel Traders", "₹3,75,000"),
                    customerTile(context, "City Mart", "₹2,90,000"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          List pages = ["Dashboard", "Leads", "Orders", "Profile"];
          goTo(context, pages[index]);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Leads"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: "Profile"),
        ],
      ),
    );
  }
}

/////////////////////////////////////////////////////
// DETAIL SCREEN (UNCHANGED)
/////////////////////////////////////////////////////
class DetailScreen extends StatelessWidget {
  final String title;

  DetailScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          "$title Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}