import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';

class UserManagementPage extends StatefulWidget {
  const UserManagementPage({super.key});

  @override
  _UserManagementPageState createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage> {
  final _formKey = GlobalKey<FormState>();

  String username = '';
  String password = '';
  String role = 'Staff'; // Default role
  String contact = '';

  List<Map<String, dynamic>> users = [];

  bool isEditing = false;
  int? editingUserId;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    users = await fetchUsers();
    setState(() {});
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    username = '';
    password = '';
    role = 'Staff';
    contact = '';
    editingUserId = null;
    isEditing = false;
  }

  Future<void> _saveUser() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (isEditing && editingUserId != null) {
        await updateUser(editingUserId!, username, password, role, contact);
      } else {
        await insertUser(username, password, role, contact);
      }
      _resetForm();
      _loadUsers();
    }
  }

  void _editUser(Map<String, dynamic> user) {
    setState(() {
      isEditing = true;
      editingUserId = user['id'];
      username = user['username'];
      // Don't load password for security, user should re-enter if want to change
      role = user['role'];
      contact = user['contact'] ?? '';
    });
  }

  Future<void> _deleteUser(int id) async {
    await deleteUser(id);
    _loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Form panel
        Expanded(
          flex: 1,
          child: Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Text(
                      isEditing ? 'Edit User' : 'Add User',
                      style: TextStyle(fontSize: 20),
                    ),
                    TextFormField(
                      initialValue: username,
                      decoration: InputDecoration(labelText: 'Username'),
                      validator:
                          (val) =>
                              val == null || val.isEmpty
                                  ? 'Enter username'
                                  : null,
                      onSaved: (val) => username = val!,
                    ),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Password'),
                      obscureText: true,
                      validator: (val) {
                        if (!isEditing && (val == null || val.isEmpty)) {
                          return 'Enter password';
                        }
                        return null;
                      },
                      onSaved: (val) => password = val ?? '',
                    ),
                    DropdownButtonFormField<String>(
                      value: role,
                      decoration: InputDecoration(labelText: 'Role'),
                      items:
                          ['Admin', 'Staff']
                              .map(
                                (r) =>
                                    DropdownMenuItem(value: r, child: Text(r)),
                              )
                              .toList(),
                      onChanged: (val) => setState(() => role = val!),
                      onSaved: (val) => role = val!,
                    ),
                    TextFormField(
                      initialValue: contact,
                      decoration: InputDecoration(labelText: 'Contact Info'),
                      onSaved: (val) => contact = val ?? '',
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: _saveUser,
                          child: Text(isEditing ? 'Update' : 'Save'),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: _resetForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: Text('Clear'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // User list panel
        Expanded(
          flex: 2,
          child: Card(
            margin: EdgeInsets.all(10),
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  title: Text(user['username']),
                  subtitle: Text('Role: ${user['role']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () => _editUser(user),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => _deleteUser(user['id']),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
