import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/add_product_cubit.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _description.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return; // show field errors, don't send
    context.read<AddProductCubit>().submit(
          title: _title.text.trim(),
          price: double.parse(_price.text.trim()),
          description: _description.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add product')),
      body: BlocBuilder<AddProductCubit, AddProductState>(
        builder: (context, state) {
          final sending = state is AddProductSending;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _title,
                      decoration: const InputDecoration(labelText: 'Title'),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _price,
                      decoration: const InputDecoration(labelText: 'Price'),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) => double.tryParse(v?.trim() ?? '') == null
                          ? 'Enter a number like 9.99'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _description,
                      decoration: const InputDecoration(labelText: 'Description'),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: sending ? null : _submit, // disabled while sending
                        child: sending
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Add product'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              switch (state) {
                AddProductIdle() || AddProductSending() => const SizedBox.shrink(),
                AddProductError(:final message) => Text(
                    message,
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                AddProductSuccess(:final product) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      title: Text(product.title),
                      subtitle: Text(
                        'id ${product.id} · \$${product.price.toStringAsFixed(2)}\n'
                        '${product.description}',
                      ),
                      isThreeLine: true,
                    ),
                  ),
              },
            ],
          );
        },
      ),
    );
  }
}