import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/category_radio_group.dart';
import '../widgets/result_dialog.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _serialCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  String _category = 'Electronics';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _serialCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = ProductData.fromControllers(
        _nameCtrl,
        _serialCtrl,
        _priceCtrl,
        _category,
      );
      ResultDialog.show(context, product.toMap());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Registration')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                controller: _nameCtrl,
                label: 'Product Name',
                validator: (val) =>
                val == null || val.isEmpty ? 'Enter product name' : null,
              ),
              CustomTextFormField(
                controller: _serialCtrl,
                label: 'Serial Number',
                validator: (val) =>
                val == null || val.isEmpty ? 'Enter serial number' : null,
              ),
              CustomTextFormField(
                controller: _priceCtrl,
                label: 'Price',
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Enter price';
                  final p = double.tryParse(val);
                  if (p == null || p <= 0) return 'Enter a positive number';
                  return null;
                },
              ),
              const SizedBox(height: 10),
              CategoryRadioGroup(
                selectedCategory: _category,
                onChanged: (val) => setState(() => _category = val!),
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
