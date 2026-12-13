import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data.dart';
import '../validators.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String _name = '';
  bool _saving = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _saving = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    signedUpName = _name;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Account created')));
    context.go('/');
  }

  Widget _field(
      String label,
      String? Function(String?) validator, {
        TextEditingController? controller,
        TextInputType? keyboard,
        Iterable<String>? hints,
        bool obscure = false,
        bool last = false,
        void Function(String?)? onSaved,
      }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextFormField(
          decoration: InputDecoration(
              labelText: label, border: const OutlineInputBorder()),
          validator: validator,
          controller: controller,
          keyboardType: keyboard,
          autofillHints: hints,
          obscureText: obscure,
          textInputAction: last ? TextInputAction.done : TextInputAction.next,
          onFieldSubmitted: last ? (_) => _submit() : null,
          onSaved: onSaved,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create your account')),
      // Not a ListView: every field must stay built so validate() checks it.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _field('Full name', requiredField,
                    keyboard: TextInputType.name,
                    hints: const [AutofillHints.name],
                    onSaved: (v) => _name = v!.trim()),
                _field('Email', validateEmail,
                    keyboard: TextInputType.emailAddress,
                    hints: const [AutofillHints.email]),
                _field('Student number', validateStudentNo,
                    keyboard: TextInputType.datetime),
                _field('Password', validatePassword,
                    controller: _password,
                    obscure: true,
                    hints: const [AutofillHints.newPassword]),
                _field('Confirm password',
                        (v) => validateConfirm(v, _password.text),
                    controller: _confirm,
                    obscure: true,
                    last: true,
                    hints: const [AutofillHints.newPassword]),
                FilledButton(
                  onPressed: _saving ? null : _submit,
                  child: _saving
                      ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Create account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}