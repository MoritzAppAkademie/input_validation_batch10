import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: FromScreen());
  }
}

class FromScreen extends StatefulWidget {
  const FromScreen({super.key});

  @override
  State<FromScreen> createState() => _FromScreenState();
}

class _FromScreenState extends State<FromScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "OK: Name: ${_nameCtrl.text}, Email: ${_emailCtrl.text}",
          ),
        ),
      );
    }
  }

  void _reset() {
    _formKey.currentState!.reset();
    _nameCtrl.clear();
    _emailCtrl.clear();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Anmeldung")),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: "Name",
                  hintText: "Gib deinen Namen ein!",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final v = value?.trim() ?? "";
                  if (v.isEmpty) return "Bitte Namen eingeben";
                  if (v.length < 3) return "Name ist kurz";
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(
                  labelText: "Email",
                  hintText: "Bitte Email eingeben",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  final v = value?.trim() ?? "";
                  if (v.isEmpty) return "Bitte Email eingeben";
                  if (!v.contains("@")) return "Muss ein @ enthalten";
                  if (!v.contains(".")) return "Muss ein Punkt";
                  if (v.contains(" ")) return "Keine Leerzeichen erlaubt";
                  return null;
                },
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submit,
                      child: Text("Absenden"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: _reset,
                    child: Text("Zurücksetzen"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
