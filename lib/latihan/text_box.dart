import 'package:flutter/material.dart';

class TextBoxPage extends StatefulWidget {
  const TextBoxPage({super.key});

  @override
  State<TextBoxPage> createState() => _TextBoxPageState();
}

class _TextBoxPageState extends State<TextBoxPage> {
  bool _showPassword = true;
  final TextEditingController _namacontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  final TextEditingController _tanggallahirController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Text box flutter")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nama lengkap
            TextField(
              controller: _namacontroller,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.person_2),
                labelText: "Nama Lengkap",
                hintText: "Masukkan nama lengkap",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Kata sandi
            TextField(
              controller: _passwordcontroller,
              obscureText: _showPassword,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _showPassword = !_showPassword;
                    });
                  },
                  icon: Icon(
                    _showPassword ? Icons.remove_red_eye : Icons.visibility_off,
                  ),
                ),
                labelText: "Kata Sandi",
                hintText: "Masukkan kata sandi",
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tanggal lahir
            const Text("Tanggal lahir :"),
            TextField(
              controller: _tanggallahirController,
              decoration: InputDecoration(
                suffixIcon: const Icon(Icons.calendar_month),
                hintText: "dd-mm-yyyy",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              readOnly: true,
              onTap: () async {
                FocusScope.of(context).requestFocus(FocusNode());
                DateTime? pilihTanggal = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                // cek tanggal dipilih
                if (pilihTanggal != null) {
                  setState(() {
                    _tanggallahirController.text =
                        "${pilihTanggal.day}-${pilihTanggal.month}-${pilihTanggal.year}";
                    _namacontroller.text = _tanggallahirController.text;
                  });
                }
              },
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                print(_namacontroller.text);
                print(_passwordcontroller.text);
                print(_tanggallahirController.text);
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
