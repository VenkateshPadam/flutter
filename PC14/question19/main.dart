import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FormBuilder Example',
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        appBar: AppBar(title: Text('Registration Form')),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: RegistrationForm(),
        ),
      ),
    );
  }
}

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});
  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormBuilderState>();

  // Custom validator for phone number (only digits and length == 10)
  String? _phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length != 10) {
      return 'Phone number must be exactly 10 digits';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: Column(
        children: [
          FormBuilderTextField(
            name: 'firstName',
            decoration: const InputDecoration(labelText: 'First Name'),
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(errorText: 'First name is required'),
              FormBuilderValidators.minLength(5, errorText: 'Minimum 5 characters required'),
              FormBuilderValidators.maxLength(15, errorText: 'Maximum 15 characters allowed'),
            ]),
          ),
          const SizedBox(height: 12),
          FormBuilderTextField(
            name: 'lastName',
            decoration: const InputDecoration(labelText: 'Last Name'),
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(errorText: 'Last name is required'),
              FormBuilderValidators.minLength(5, errorText: 'Minimum 5 characters required'),
              FormBuilderValidators.maxLength(15, errorText: 'Maximum 15 characters allowed'),
            ]),
          ),
          const SizedBox(height: 12),
          FormBuilderTextField(
            name: 'phoneNumber',
            decoration: const InputDecoration(labelText: 'Phone Number'),
            keyboardType: TextInputType.phone,
            validator: (val) => _phoneValidator(val),
          ),
          const SizedBox(height: 12),
          FormBuilderTextField(
            name: 'email',
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(errorText: 'Email is required'),
              FormBuilderValidators.email(errorText: 'Invalid email address'),
            ]),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final valid = _formKey.currentState?.saveAndValidate() ?? false;
              if (valid) {
                final data = _formKey.currentState?.value;
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Success'),
                    content: Text('Form validated successfully.\n\nValues:\n\$data'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
                    ],
                  ),
                );
              } else {
                // show validation errors (the FormBuilder will display them)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fix the errors in red before submitting')),
                );
              }
            },
            child: const Text('Submit'),
          )
        ],
      ),
    );
  }
}
