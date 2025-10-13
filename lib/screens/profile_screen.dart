import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:myapp/providers/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _mobileController = TextEditingController();

  String _initialName = 'John Doe';
  String _initialAddress = '*123 Main St new line* newyork, USA';
  String _initialMobile = '@123-456-7890';

  bool _editingName = false;
  bool _editingAddress = false;
  bool _editingMobile = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final user = authProvider.user;

    // Set initial values once
    if (_initialName.isEmpty) {
      _initialName = user?.email ?? 'Guest User';
      _nameController.text = _initialName;
    }
    if (_initialAddress.isEmpty) {
      _initialAddress = '123 Main St';
      _addressController.text = _initialAddress;
    }
    if (_initialMobile.isEmpty) {
      _initialMobile = '123-456-7890';
      _mobileController.text = _initialMobile;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  Widget _buildEditableRow({
    required String label,
    required TextEditingController controller,
    required bool editing,
    required VoidCallback onEdit,
    required VoidCallback onSave,
    required VoidCallback onCancel,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: editing
                  ? TextFormField(
                      controller: controller,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(controller.text),
                    ),
            ),
            const SizedBox(width: 8),
            editing
                ? Row(
                    children: [
                      IconButton(
                        tooltip: 'Save',
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: onSave,
                      ),
                      IconButton(
                        tooltip: 'Cancel',
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: onCancel,
                      ),
                    ],
                  )
                : IconButton(
                    tooltip: 'Edit',
                    icon: const Icon(Icons.edit),
                    onPressed: onEdit,
                  ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    // ignore: unused_local_variable
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView( // Scroll support
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Profile Information',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              _buildEditableRow(
                label: 'Name',
                controller: _nameController,
                editing: _editingName,
                onEdit: () => setState(() => _editingName = true),
                onSave: () {
                  setState(() {
                    _editingName = false;
                    _initialName = _nameController.text;
                  });
                  // Persist change if needed
                  // authProvider.updateName(_nameController.text);
                },
                onCancel: () {
                  setState(() {
                    _editingName = false;
                    _nameController.text = _initialName;
                  });
                },
              ),
              const SizedBox(height: 16),
              _buildEditableRow(
                label: 'Address',
                controller: _addressController,
                editing: _editingAddress,
                onEdit: () => setState(() => _editingAddress = true),
                onSave: () {
                  setState(() {
                    _editingAddress = false;
                    _initialAddress = _addressController.text;
                  });
                },
                onCancel: () {
                  setState(() {
                    _editingAddress = false;
                    _addressController.text = _initialAddress;
                  });
                },
              ),
              const SizedBox(height: 16),
              _buildEditableRow(
                label: 'Mobile Number',
                controller: _mobileController,
                editing: _editingMobile,
                onEdit: () => setState(() => _editingMobile = true),
                onSave: () {
                  setState(() {
                    _editingMobile = false;
                    _initialMobile = _mobileController.text;
                  });
                },
                onCancel: () {
                  setState(() {
                    _editingMobile = false;
                    _mobileController.text = _initialMobile;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  context.go('/orders');
                },
                child: const Text('Order History'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  authProvider.logout();
                  context.go('/login');
                },
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
