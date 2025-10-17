import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  String _gender = 'Male';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final user = UserData.fromControllers(_nameCtrl, _emailCtrl, _gender);
      ResultDialog.show(context, user.toMap());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Registration')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                controller: _nameCtrl,
                label: 'Full Name',
                validator: (val) =>
                val == null || val.isEmpty ? 'Enter your name' : null,
              ),
              CustomTextFormField(
                controller: _emailCtrl,
                label: 'Email Address',
                validator: (val) =>
                val == null || val.isEmpty ? 'Enter your email' : null,
              ),
              const SizedBox(height: 10),
              const Text('Gender', style: TextStyle(fontSize: 16)),
              RadioListTile<String>(
                title: const Text('Male'),
                value: 'Male',
                groupValue: _gender,
                onChanged: (val) => setState(() => _gender = val!),
              ),
              RadioListTile<String>(
                title: const Text('Female'),
                value: 'Female',
                groupValue: _gender,
                onChanged: (val) => setState(() => _gender = val!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
