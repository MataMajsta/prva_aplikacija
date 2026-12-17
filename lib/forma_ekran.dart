import 'package:flutter/material.dart';

class FormaEkran extends StatefulWidget {
  const FormaEkran({super.key});

  @override
  State<FormaEkran> createState() => _FormaEkranState();
}

class _FormaEkranState extends State<FormaEkran> {
  final _kljuc = GlobalKey<FormState>();
  final _naslov = TextEditingController();
  DateTime? _rok;

  @override
  void dispose() {
    _naslov.dispose();
    super.dispose();
  }

  Future<void> _odaberiDatum() async {
    final datum = await showDatePicker(
      context: context,
      initialDate: _rok ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Odaberite rok zadatka',
    );

    if (datum != null) {
      setState(() {
        _rok = datum;
      });
    }
  }

  String? _provjeriNaslov(String? vrijednost) {
    final tekst = vrijednost?.trim() ?? '';
    if (tekst.isEmpty) return 'Unesite naslov';
    if (tekst.length < 3) return 'Naslov mora imati najmanje 3 znaka';
    return null;
  }

  void _spremi() {
    if (!_kljuc.currentState!.validate()) return;
    Navigator.pop(context, {'naslov': _naslov.text.trim(), 'rok': _rok});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novi zadatak')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _kljuc,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _naslov,
                decoration: const InputDecoration(
                  labelText: 'Naslov',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.done,
                validator: _provjeriNaslov,
                onFieldSubmitted: (_) => _spremi(),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _odaberiDatum,
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  _rok == null
                      ? 'Odaberi rok'
                      : 'Rok: ${_rok!.day}.${_rok!.month}.${_rok!.year}.',
                ),
              ),

              if (_rok != null)
                TextButton(
                  onPressed: () {
                    setState(() {
                      _rok = null;
                    });
                  },
                  child: const Text('Ukloni rok'),
                ),

              const SizedBox(height: 16),
              FilledButton(onPressed: _spremi, child: const Text('Spremi')),
            ],
          ),
        ),
      ),
    );
  }
}
