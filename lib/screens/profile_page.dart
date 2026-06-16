import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../utils/app_colors.dart';

class ProfilePage extends StatefulWidget {
  final UserProfile profile;
  final void Function(UserProfile profile) onSave;

  const ProfilePage({
    super.key,
    required this.profile,
    required this.onSave,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  late final TextEditingController addressController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.profile.name);
    emailController = TextEditingController(text: widget.profile.email);
    phoneController = TextEditingController(text: widget.profile.phone);
    addressController = TextEditingController(text: widget.profile.address);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile User')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              backgroundColor: kOrangeLight,
              child: Icon(Icons.person, color: kOrange, size: 58),
            ),
            const SizedBox(height: 20),
            Text(
              widget.profile.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kTextDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.profile.email,
              style: const TextStyle(color: Colors.black45),
            ),
            const SizedBox(height: 28),
            inputField('Nama Lengkap', Icons.person, nameController),
            const SizedBox(height: 12),
            inputField(
              'Email',
              Icons.email,
              emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            inputField(
              'Nomor Telepon',
              Icons.phone,
              phoneController,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            inputField(
              'Alamat',
              Icons.location_on,
              addressController,
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                onPressed: saveProfile,
                child: const Text(
                  'Save Profile',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget inputField(
    String label,
    IconData icon,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: kOrange),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void saveProfile() {
    final updatedProfile = UserProfile(
      name: nameController.text.trim().isEmpty
          ? widget.profile.name
          : nameController.text.trim(),
      email: emailController.text.trim().isEmpty
          ? widget.profile.email
          : emailController.text.trim(),
      phone: phoneController.text.trim().isEmpty
          ? widget.profile.phone
          : phoneController.text.trim(),
      address: addressController.text.trim().isEmpty
          ? widget.profile.address
          : addressController.text.trim(),
    );

    widget.onSave(updatedProfile);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile berhasil disimpan.'),
        backgroundColor: kOrange,
      ),
    );

    Navigator.pop(context);
  }
}
