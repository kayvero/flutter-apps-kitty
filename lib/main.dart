import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_learn_project_1/custom/font.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apps Cat',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          leading: Icon(FeatherIcons.menu, color: Colors.white),
          title: Text("My Cat", style: textColor),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notification_important, color: Colors.white),
            ),
          ],
          backgroundColor: Colors.blue,
        ),
        body: SafeArea(
          child: Container(
            margin: EdgeInsets.only(left: 25, right: 25, top: 25, bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Column(
                    children: <Widget>[
                      Image(
                        image: AssetImage('assets/images/kitty.png'),
                        height: 400,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.only(top: 20, bottom: 5),
                        child: Text("Aurora", style: TextStyle(fontSize: 30)),
                      ),
                      Text(
                        "Aurora, penamaan seperti warna bulu yang indah dan menawan."
                        "Bulu yang memiliki 2 jenis membuat dia sangat menawan "
                        "dan terlihat sangat elegan ketika berjalan.",
                        style: GoogleFonts.akayaTelivigala(fontSize: 20),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.blue),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add, color: Colors.blue),
              label: "Add",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings, color: Colors.blue),
              label: "Setting",
            ),
          ],
        ),
      ),
    );
  }
}
