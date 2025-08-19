import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();
  final _allergiesController = TextEditingController();
  final _medicalConditionsController = TextEditingController();
  final _emergencyContactNameController = TextEditingController();
  final _emergencyContactPhoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _occupationController = TextEditingController();
  
  bool _isEditing = false;
  String _selectedGender = '';
  String _selectedBloodGroup = '';
  String _selectedActivityLevel = '';
  String _selectedDietaryPreference = '';
  String _selectedInsuranceProvider = '';
  
  final List<String> _genderOptions = ['Male', 'Female', 'Other', 'Prefer not to say'];
  final List<String> _bloodGroupOptions = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-', 'Unknown'];
  final List<String> _activityLevelOptions = ['Sedentary', 'Light', 'Moderate', 'Active', 'Very Active'];
  final List<String> _dietaryPreferenceOptions = [
    'No Restrictions', 
    'Vegetarian', 
    'Vegan', 
    'Gluten-Free', 
    'Dairy-Free', 
    'Low-Sodium',
    'Low-Carb',
    'Keto',
    'Paleo'
  ];
  final List<String> _insuranceProviderOptions = [
    'Blue Cross Blue Shield',
    'Aetna',
    'Cigna',
    'UnitedHealth',
    'Humana',
    'Kaiser Permanente',
    'Anthem',
    'Other'
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    _allergiesController.dispose();
    _medicalConditionsController.dispose();
    _emergencyContactNameController.dispose();
    _emergencyContactPhoneController.dispose();
    _addressController.dispose();
    _occupationController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isEditing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _cancelEdit() {
    setState(() {
      _isEditing = false;
      // Reset to original values
      _fullNameController.text = '';
      _emailController.text = '';
      _phoneController.text = '';
      _ageController.text = '';
      _allergiesController.text = '';
      _medicalConditionsController.text = '';
      _emergencyContactNameController.text = '';
      _emergencyContactPhoneController.text = '';
      _addressController.text = '';
      _occupationController.text = '';
      _selectedGender = '';
      _selectedBloodGroup = '';
      _selectedActivityLevel = '';
      _selectedDietaryPreference = '';
      _selectedInsuranceProvider = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color(0xFF3498DB),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
            tooltip: 'Settings',
          ),
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _toggleEdit,
            )
          else
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: _saveProfile,
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: _cancelEdit,
                ),
              ],
            ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3498DB),
              Color(0xFF2980B9),
              Color(0xFF1F618D),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile Picture Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: const Color(0xFF3498DB),
                                borderRadius: BorderRadius.circular(60),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.white,
                              ),
                            ),
                            if (_isEditing)
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF3498DB),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.white, width: 3),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        if (_isEditing)
                          TextFormField(
                            controller: _fullNameController,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3498DB),
                            ),
                            textAlign: TextAlign.center,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your name';
                              }
                              return null;
                            },
                          )
                        else
                          const SizedBox.shrink(),
                        const SizedBox(height: 8),
                        const SizedBox.shrink(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Personal Information
                  _buildInfoSection(
                    title: 'Personal Information',
                    icon: Icons.person_outline,
                    children: [
                      _buildFormField(
                        label: 'Full Name',
                        icon: Icons.person_outlined,
                        controller: _fullNameController,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Email',
                        icon: Icons.email_outlined,
                        controller: _emailController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Phone Number',
                        icon: Icons.phone_outlined,
                        controller: _phoneController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Address',
                        icon: Icons.location_on_outlined,
                        controller: _addressController,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Occupation',
                        icon: Icons.work_outline,
                        controller: _occupationController,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Age',
                        icon: Icons.calendar_today_outlined,
                        controller: _ageController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 20),
                      _buildDropdownField(
                        label: 'Gender',
                        icon: Icons.person_outline,
                        value: _selectedGender,
                        options: _genderOptions,
                        enabled: _isEditing,
                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value!;
                          });
                        },
                      ),
                      
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Medical Information
                  _buildInfoSection(
                    title: 'Medical Information',
                    icon: Icons.medical_services,
                    children: [
                      _buildDropdownField(
                        label: 'Blood Group',
                        icon: Icons.bloodtype,
                        value: _selectedBloodGroup,
                        options: _bloodGroupOptions,
                        enabled: _isEditing,
                        onChanged: (value) {
                          setState(() {
                            _selectedBloodGroup = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Allergies',
                        icon: Icons.warning_amber,
                        controller: _allergiesController,
                        enabled: _isEditing,
                        hintText: 'Enter allergies or "None"',
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Medical Conditions',
                        icon: Icons.medical_information,
                        controller: _medicalConditionsController,
                        enabled: _isEditing,
                        hintText: 'Enter conditions or "None"',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Lifestyle Information
                  _buildInfoSection(
                    title: 'Lifestyle Information',
                    icon: Icons.fitness_center,
                    children: [
                      _buildDropdownField(
                        label: 'Activity Level',
                        icon: Icons.directions_run,
                        value: _selectedActivityLevel,
                        options: _activityLevelOptions,
                        enabled: _isEditing,
                        onChanged: (value) {
                          setState(() {
                            _selectedActivityLevel = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildDropdownField(
                        label: 'Dietary Preference',
                        icon: Icons.restaurant_outlined,
                        value: _selectedDietaryPreference,
                        options: _dietaryPreferenceOptions,
                        enabled: _isEditing,
                        onChanged: (value) {
                          setState(() {
                            _selectedDietaryPreference = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Insurance Information
                  _buildInfoSection(
                    title: 'Insurance Information',
                    icon: Icons.health_and_safety,
                    children: [
                      _buildDropdownField(
                        label: 'Insurance Provider',
                        icon: Icons.health_and_safety_outlined,
                        value: _selectedInsuranceProvider,
                        options: _insuranceProviderOptions,
                        enabled: _isEditing,
                        onChanged: (value) {
                          setState(() {
                            _selectedInsuranceProvider = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Emergency Contact
                  _buildInfoSection(
                    title: 'Emergency Contact',
                    icon: Icons.emergency,
                    children: [
                      _buildFormField(
                        label: 'Emergency Contact Name',
                        icon: Icons.person_outline,
                        controller: _emergencyContactNameController,
                        enabled: _isEditing,
                      ),
                      const SizedBox(height: 20),
                      _buildFormField(
                        label: 'Emergency Contact Phone',
                        icon: Icons.phone_outlined,
                        controller: _emergencyContactPhoneController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.phone,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Account Information
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.account_circle,
                              color: Color(0xFF3498DB),
                              size: 24,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Account Information',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3498DB),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildInfoRow(
                          label: 'Member Since',
                          icon: Icons.calendar_month_outlined,
                          value: 'January 2024',
                        ),
                        const SizedBox(height: 15),
                        _buildInfoRow(
                          label: 'Last Login',
                          icon: Icons.access_time_outlined,
                          value: 'Today, 2:30 PM',
                        ),
                        const SizedBox(height: 15),
                        _buildInfoRow(
                          label: 'Profile Completion',
                          icon: Icons.check_circle_outline,
                          value: '95% Complete',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quick Actions
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.settings,
                              color: Color(0xFF3498DB),
                              size: 24,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Quick Actions',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3498DB),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildActionButton(
                          icon: Icons.download,
                          title: 'Export Medical Data',
                          subtitle: 'Download your health information',
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Export feature coming soon!')),
                            );
                          },
                        ),
                        const SizedBox(height: 15),
                        _buildActionButton(
                          icon: Icons.share,
                          title: 'Share Profile',
                          subtitle: 'Share with healthcare providers',
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Share feature coming soon!')),
                            );
                          },
                        ),
                        const SizedBox(height: 15),
                        _buildActionButton(
                          icon: Icons.security,
                          title: 'Privacy Settings',
                          subtitle: 'Manage your data privacy',
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Privacy settings coming soon!')),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: const Color(0xFF3498DB),
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3498DB),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required bool enabled,
    TextInputType? keyboardType,
    String? hintText,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
        ),
        filled: !enabled,
        fillColor: enabled ? null : Colors.grey.shade100,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        if (label == 'Email' && !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
          return 'Please enter a valid email';
        }
        if (label == 'Age') {
          final age = int.tryParse(value);
          if (age == null || age < 1 || age > 120) {
            return 'Please enter a valid age';
          }
        }
        if (label == 'Phone Number' && !RegExp(r'^[\+]?[0-9\s\-\(\)]+$').hasMatch(value)) {
          return 'Please enter a valid phone number';
        }
        return null;
      },
    );
  }

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String value,
    required List<String> options,
    required bool enabled,
    required Function(String?) onChanged,
  }) {
    if (enabled) {
      return DropdownButtonFormField<String>(
        value: value.isEmpty ? null : value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
        ),
        items: options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),
        onChanged: onChanged,
      );
    } else {
      return _buildInfoRow(
        label: label,
        icon: icon,
        value: value.isEmpty ? '-' : value,
      );
    }
  }

  Widget _buildInfoRow({
    required String label,
    required IconData icon,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF3498DB),
          size: 24,
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF3498DB).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF3498DB),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
