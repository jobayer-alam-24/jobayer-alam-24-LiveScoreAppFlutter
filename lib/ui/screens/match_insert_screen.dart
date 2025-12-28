import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MatchUpdateScreen extends StatefulWidget {
  const MatchUpdateScreen({super.key});

  @override
  State<MatchUpdateScreen> createState() => _MatchUpdateScreenState();
}

class _MatchUpdateScreenState extends State<MatchUpdateScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _teamOneController = TextEditingController();
  final TextEditingController _teamTwoController = TextEditingController();
  final TextEditingController _teamOneScoreController = TextEditingController();
  final TextEditingController _teamTwoScoreController = TextEditingController();
  final TextEditingController _winnerController = TextEditingController();
  bool _isMatchRunning = true;

  @override
  void initState() {
    super.initState();
    _loadCurrentMatch();
  }

  void _loadCurrentMatch() async {
    final doc = await FirebaseFirestore.instance
        .collection('cricket')
        .doc('ban_vs_eng')
        .get();

    if (doc.exists) {
      final data = doc.data()!;
      setState(() {
        _isMatchRunning = data['isMatchRunning'] ?? true;
        _teamOneController.text = data['teamOne'] ?? '';
        _teamTwoController.text = data['teamTwo'] ?? '';
        _teamOneScoreController.text = (data['teamOneScore'] ?? 0).toString();
        _teamTwoScoreController.text = (data['teamTwoScore'] ?? 0).toString();
        _winnerController.text = data['winnerTeam'] ?? '';
      });
    }
  }

  void _updateMatch() async {
    if (_formKey.currentState!.validate()) {
      await FirebaseFirestore.instance
          .collection('cricket')
          .doc('ban_vs_eng')
          .update({
        'isMatchRunning': _isMatchRunning,
        'teamOne': _teamOneController.text.trim(),
        'teamOneScore': int.parse(_teamOneScoreController.text.trim()),
        'teamTwo': _teamTwoController.text.trim(),
        'teamTwoScore': int.parse(_teamTwoScoreController.text.trim()),
        'winnerTeam': _winnerController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Match updated successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Match"),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              SwitchListTile(
                title: const Text(
                  "Is Match Running",
                  style: TextStyle(color: Colors.white),
                ),
                value: _isMatchRunning,
                onChanged: (val) {
                  setState(() {
                    _isMatchRunning = val;
                  });
                },
                activeColor: Colors.greenAccent,
              ),
              const SizedBox(height: 10),
              _buildTextField(_teamOneController, "Team One Name"),
              const SizedBox(height: 10),
              _buildTextField(_teamOneScoreController, "Team One Score", isNumber: true),
              const SizedBox(height: 10),
              _buildTextField(_teamTwoController, "Team Two Name"),
              const SizedBox(height: 10),
              _buildTextField(_teamTwoScoreController, "Team Two Score", isNumber: true),
              const SizedBox(height: 10),
              _buildTextField(_winnerController, "Winner Team"),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateMatch,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Update Match",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, {bool isNumber = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.08),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) return "This field cannot be empty";
        if (isNumber && int.tryParse(value.trim()) == null) return "Enter a valid number";
        return null;
      },
    );
  }
}
