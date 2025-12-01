import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/static_data_service.dart';
import '../models/user.dart';
import '../utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _bioController;
  late TextEditingController _industryController;
  late TextEditingController _emailController;
  bool _isEditing = false;
  
  @override
  void initState() {
    super.initState();
    final user = Provider.of<StaticDataService>(context, listen: false).currentUser;
    _nameController = TextEditingController(text: user?.name ?? '');
    _bioController = TextEditingController(text: user?.bio ?? '');
    _industryController = TextEditingController(text: user?.industry ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _industryController.dispose();
    _emailController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        automaticallyImplyLeading: false,
        actions: [
          if (!_isEditing)
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () {
                setState(() {
                  _isEditing = true;
                });
              },
            ),
        ],
      ),
      body: Consumer<StaticDataService>(
        builder: (context, dataService, child) {
          final user = dataService.currentUser;
          if (user == null) {
            return Center(
              child: Text(
                'No user data available',
                style: TextStyle(color: AppConstants.textSecondary),
              ),
            );
          }
          
          return SingleChildScrollView(
            padding: AppConstants.defaultPadding,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundImage: NetworkImage(user.profileImageUrl),
                        ),
                        if (_isEditing)
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppConstants.primaryColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: IconButton(
                                icon: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Photo upload feature coming soon!')),
                                  );
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: AppConstants.defaultPadding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Basic Information',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppConstants.textPrimary,
                            ),
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'Full Name',
                              prefixIcon: Icon(Icons.person),
                            ),
                            enabled: _isEditing,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your name';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email),
                            ),
                            enabled: _isEditing,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}\$').hasMatch(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _industryController,
                            decoration: InputDecoration(
                              labelText: 'Industry',
                              prefixIcon: Icon(Icons.work),
                            ),
                            enabled: _isEditing,
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _bioController,
                            decoration: InputDecoration(
                              labelText: 'Bio',
                              prefixIcon: Icon(Icons.info),
                            ),
                            maxLines: 3,
                            enabled: _isEditing,
                            validator: (value) {
                              if (value != null && value.length > 500) {
                                return 'Bio must be less than 500 characters';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: AppConstants.defaultPadding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Investment Criteria',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppConstants.textPrimary,
                            ),
                          ),
                          SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: user.investmentCriteria.map((criteria) {
                              return Chip(
                                label: Text(criteria),
                                backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
                                labelStyle: TextStyle(color: AppConstants.primaryColor),
                              );
                            }).toList(),
                          ),
                          if (_isEditing) ...
                          [
                            SizedBox(height: 8),
                            OutlinedButton.icon(
                              icon: Icon(Icons.add),
                              label: Text('Add Criteria'),
                              onPressed: () {
                                _showAddCriteriaDialog();
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (_isEditing) ...
                  [
                    SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _isEditing = false;
                                final user = dataService.currentUser!;
                                _nameController.text = user.name;
                                _bioController.text = user.bio;
                                _industryController.text = user.industry;
                                _emailController.text = user.email;
                              });
                            },
                            child: Text('Cancel'),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _saveProfile,
                            child: Text('Save Changes'),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (!_isEditing) ...
                  [
                    SizedBox(height: 24),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.settings, color: AppConstants.primaryColor),
                        title: Text('Settings'),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Settings page coming soon!')),
                          );
                        },
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.help, color: AppConstants.primaryColor),
                        title: Text('Help & Support'),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Help page coming soon!')),
                          );
                        },
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.logout, color: AppConstants.errorColor),
                        title: Text(
                          'Logout',
                          style: TextStyle(color: AppConstants.errorColor),
                        ),
                        onTap: () {
                          _showLogoutDialog();
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  
  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final dataService = Provider.of<StaticDataService>(context, listen: false);
      final currentUser = dataService.currentUser!;
      
      final updatedUser = User(
        id: currentUser.id,
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        bio: _bioController.text.trim(),
        industry: _industryController.text.trim(),
        profileImageUrl: currentUser.profileImageUrl,
        userType: currentUser.userType,
        investmentCriteria: currentUser.investmentCriteria,
        fundingNeeds: currentUser.fundingNeeds,
        isOnline: currentUser.isOnline,
      );
      
      dataService.updateProfile(updatedUser);
      setState(() {
        _isEditing = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: AppConstants.successColor,
        ),
      );
    }
  }
  
  void _showAddCriteriaDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Investment Criteria'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'e.g., AI/ML, FinTech',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Criteria added successfully!')),
                  );
                }
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
  
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.errorColor,
              ),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Logout functionality coming soon!')),
                );
              },
              child: Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}