import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

void main() {
  runApp(const KalkulatorBMI());
}

class KalkulatorBMI extends StatelessWidget {
  const KalkulatorBMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TampilanKalkulatorBMI(),
    );
  }
}

class TampilanKalkulatorBMI extends StatefulWidget {
  const TampilanKalkulatorBMI({super.key});

  @override
  State<TampilanKalkulatorBMI> createState() => _TampilanKalkulatorBMIState();
}

class _TampilanKalkulatorBMIState extends State<TampilanKalkulatorBMI> {
    final _bbcontroller = TextEditingController();
    final _tbcontroller = TextEditingController();

    double? hasil;
    String komentar = "Masukan nilai terlebih dahulu";
    String? gender = "Laki-Laki";
    Color warnaHasil = Colors.grey;

    void hitung(){
      final double berat = double.tryParse(_bbcontroller.text) ?? 0;
      final double TinggiInCm = double.tryParse(_tbcontroller.text) ?? 0;

      setState(() {
        if (berat > 0 && TinggiInCm > 0){
          final double TinggiInM = TinggiInCm /100;
          final double bmi = berat / (TinggiInM * TinggiInM);
          hasil = bmi;


          if(gender == "laki-laki"){
            if(bmi < 18.5) {
              komentar = "kurus (L)";
              warnaHasil = Colors.orange;
            } else if (bmi < 25 ) {
              komentar = "ideal (L)";
              warnaHasil = Colors.green;
            } else if (bmi < 30) {
              komentar = "gemuk (L)";
              warnaHasil = Colors.amber;
            } else {
              komentar = "Obesitas (L)";
              warnaHasil = Colors.red;
            }
          } else {
            if (bmi < 18) {
              komentar = "Kurus (P)";
              warnaHasil = Colors.orange;
            } else if (bmi < 24){
              komentar = "ideal (P)";
              warnaHasil = Colors.green;
            } else if (bmi < 29){
              komentar = "gemuk (P)";
              warnaHasil = Colors.amber;
            } else {
              komentar = "Obesitas (P)";
              warnaHasil = Colors.red;
            }
          }
        } else {
          hasil = null;
          komentar = "Masukan Data yang valid!!";
          warnaHasil = Colors.grey;
        }
      });
    }

    void reset(){
      setState(() {
        _bbcontroller.clear();
        _tbcontroller.clear();
        hasil = null;
        komentar = "Masukan Nilai terlebih dahulu";
        gender = "Laki-Laki";
        warnaHasil = Colors.grey;

      });
    }


    @override
   Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text("Kalkulator BMI",
        style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: <Widget>[
                  const Text("Masukan Data anda",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent
                  ),
                  ),
                  const SizedBox(height: 20,),
                  TextField(
                    controller: _bbcontroller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Berat Badan (Kg)",
                      prefixIcon: Icon(Icons.monitor_weight),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      )
                    ),
                  ),
                  const SizedBox(height: 16,),
                  TextField(
                    controller: _tbcontroller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Tinggi Badan (cm)",
                      prefixIcon: const Icon(Icons.height),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                        ),
                    ),
                  ),
                  const SizedBox(height: 20,),
                  Column(
                    children: [
                      RadioListTile<String>(
                        title: const Text("laki-laki"),
                        value: "laki-laki",
                        groupValue: gender,
                        onChanged: (value) {
                          setState(() {
                            gender = value;
                          });
                        },
                        ),

                        RadioListTile<String>(
                          title: const Text("Perempuan"),
                          value: "Perempuan",
                          groupValue: gender,
                          onChanged: (value) {
                            setState(() {
                              gender = value;
                            });
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: hitung,
                        icon: const Icon(Icons.calculate),
                        label: const Text("Hitung BMI"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: reset,
                        icon:  Icon(Icons.refresh), 
                        label: const Text("Reset"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors. redAccent,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12
                          ),
                        ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Divider(thickness: 2),
                  const SizedBox(height: 10),
                  const Text("Hasil Perhitungan",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent
                  ),
                  ),
                  const SizedBox(height: 10,),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: warnaHasil.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: warnaHasil, width: 2),
                    ),
                    child: Column(
                      children: [
                        Text(
                          hasil != null ? hasil!.toStringAsFixed(2) : "--",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: warnaHasil
                          ),
                        ),

                        const SizedBox(height: 10),
                        Text(
                          komentar,
                          style: TextStyle(
                            fontSize: 18,
                            color: warnaHasil,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
     );
  }
}