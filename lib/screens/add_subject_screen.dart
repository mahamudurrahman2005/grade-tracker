import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/grade_provider.dart';

class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({super.key});

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _markController;
  late final FocusNode _nameFocusNode;
  late final FocusNode _markFocusNode;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _markController = TextEditingController();
    _nameFocusNode = FocusNode();
    _markFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _markController.dispose();
    _nameFocusNode.dispose();
    _markFocusNode.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final mark = int.parse(_markController.text.trim());

      // Add to provider
      Provider.of<GradeProvider>(context, listen: false).addSubject(name, mark);

      // Show success feedback
      final theme = Theme.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: theme.colorScheme.onPrimary),
              const SizedBox(width: 8),
              Text('$name added successfully!'),
            ],
          ),
          backgroundColor: theme.colorScheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // Clear controllers
      _nameController.clear();
      _markController.clear();

      // Reset focus
      _nameFocusNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Screen Header Title
              Text(
                'Add Subject',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter the subject name and score to track student academic progress.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Subject Name Field
                    TextFormField(
                      controller: _nameController,
                      focusNode: _nameFocusNode,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Subject Name',
                        hintText: 'e.g., Mathematics',
                        prefixIcon: Icon(Icons.book_rounded),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a subject name';
                        }
                        return null;
                      },
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_markFocusNode);
                      },
                    ),
                    const SizedBox(height: 20),

                    // Subject Mark Field
                    TextFormField(
                      controller: _markController,
                      focusNode: _markFocusNode,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Mark',
                        hintText: 'e.g., 85',
                        prefixIcon: Icon(Icons.percent_rounded),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the mark';
                        }
                        final parsedMark = int.tryParse(value.trim());
                        if (parsedMark == null) {
                          return 'Please enter a valid integer';
                        }
                        if (parsedMark < 0 || parsedMark > 100) {
                          return 'Mark must be between 0 and 100';
                        }
                        return null;
                      },
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submitForm(),
                    ),
                    const SizedBox(height: 32),

                    // Add Button
                    ElevatedButton.icon(
                      onPressed: _submitForm,
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add Subject'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
