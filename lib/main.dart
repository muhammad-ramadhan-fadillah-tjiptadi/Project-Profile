import 'package:flutter/material.dart';
import 'page_2.dart';

void main() =>
    runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Home()));

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Tambahkan titik dua di sini
        width: MediaQuery.of(
          context,
        ).size.width, // Lebar diatur sesuai dengan ukuran layaar
        height: MediaQuery.of(
          context,
        ).size.height, // Tinggi diatur sesuai dengan ukuran layar
        color: Colors.white,

        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.all(20.0),
              alignment: Alignment.center,

              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),

                color: Color(0xFF101010),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[

                      CircleAvatar(
                        radius: 70.0,
                        backgroundImage: AssetImage(
                          "assets/images/pp.jpg",
                        ),
                      ),
                      Text(
                        "Muhammad Ramadhan",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFFDFDFDF),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Vocational High School Student at SMK Wikrama Bogor",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFFDFDFDF),
                        ),
                      ),
                      const SizedBox(height: 10),


                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Page2()),
                          );
                        },
                        child: Text(
                          'See More',
                          style: TextStyle(color: Color(0xFFDFDFDF)),
                        ),
                      ),
                    ],
                  ),
                ),

              ),
            ),
          ],
        ),
      ),
    );
  }
}
