import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../database/data.dart';
import '../auth/login_page.dart';

class ProfileTab extends StatefulWidget {
  final UserAccount user;
  const ProfileTab({super.key, required this.user});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  static const Color primaryGreen = Color(0xFF1B5E20);
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeProfile();
  }

  Future<void> _initializeProfile() async {
    await _loadSavedImage();
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _confirmSignOut() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sign Out"),
        content: const Text("Are you sure you want to sign out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            ),
            child: const Text(
              "Sign Out",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _loadSavedImage() async {
    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString('profile_image_path_${widget.user.id}');

    if (path != null && File(path).existsSync()) {
      setState(() => _imageFile = File(path));
    } else {
      setState(() => _imageFile = null);
    }
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (pickedFile == null) return;

    final appDir = await getApplicationDocumentsDirectory();
    final savedImage = await File(
      pickedFile.path,
    ).copy('${appDir.path}/profile_${widget.user.id}.png');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'profile_image_path_${widget.user.id}',
      savedImage.path,
    );

    setState(() => _imageFile = savedImage);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24),
          children: [
            Center(child: _buildProfileAvatar()),
            const SizedBox(height: 16),
            Center(
              child: Text(
                widget.user.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
            ),
            const Center(
              child: Text(
                'Bachelor of Science in Information Technology',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: primaryGreen,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 32),

            _buildSectionTitle('Personal Information'),
            const SizedBox(height: 8),
            _buildInfoCard(
              children: [
                _buildListTile(
                  Icons.badge_rounded,
                  'Student ID',
                  widget.user.id,
                ),
                _buildDivider(),
                _buildListTile(Icons.email_rounded, 'Email', widget.user.email),
                _buildDivider(),

                Row(
                  children: [
                    Expanded(
                      child: _buildListTile(
                        Icons.cake_rounded,
                        'Birthday',
                        widget.user.birthday,
                      ),
                    ),

                    Expanded(
                      child: _buildListTile(
                        Icons.person_pin_circle_rounded,
                        'Age',
                        widget.user.age.toString(),
                      ),
                    ),
                  ],
                ),

                _buildDivider(),
                _buildListTile(
                  Icons.phone_rounded,
                  'Contact',
                  widget.user.contact,
                ),
                _buildDivider(),
                _buildListTile(
                  Icons.location_on_rounded,
                  'Address',
                  widget.user.address,
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Academic Information'),
            const SizedBox(height: 8),
            _buildInfoCard(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoGridTile(
                        'Year Level',
                        widget.user.yearLevel,
                      ),
                    ),
                    Expanded(
                      child: _buildInfoGridTile('Section', widget.user.section),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoGridTile('Status', widget.user.status),
                    ),
                    Expanded(
                      child: _buildInfoGridTile('Campus', widget.user.campus),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            _buildSectionTitle('Application Settings'),
            const SizedBox(height: 8),
            _buildInfoCard(
              children: [
                _buildSwitchTile(
                  Icons.dark_mode_rounded,
                  'Dark Theme Mode',
                  false,
                ),
                _buildDivider(),
                _buildSwitchTile(
                  Icons.security_rounded,
                  'Two-Factor Authentication',
                  true,
                ),
              ],
            ),

            const SizedBox(height: 32),

            OutlinedButton.icon(
              onPressed: _confirmSignOut,
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text(
                'Sign Out',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red[700],
                side: BorderSide(color: Colors.red[100]!),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    if (_isLoading) {
      return const CircleAvatar(radius: 50, child: CircularProgressIndicator());
    }

    return GestureDetector(
      onTap: _pickImage,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey[200],
            backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
            child: _imageFile == null
                ? const Icon(Icons.person, size: 50, color: Colors.blueGrey)
                : null,
          ),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: primaryGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.camera_alt, color: Colors.white, size: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) => Text(
    title,
    style: const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.bold,
      color: Colors.blueGrey,
      letterSpacing: 0.5,
    ),
  );

  Widget _buildInfoCard({required List<Widget> children}) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey[200]!),
    ),
    child: Column(children: children),
  );

  Widget _buildListTile(IconData icon, String title, String subtitle) => Row(
    children: [
      Icon(icon, size: 20, color: primaryGreen),
      const SizedBox(width: 14),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[500],
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    ],
  );

  Widget _buildDivider() =>
      const Divider(height: 24, thickness: 0.5, color: Color(0xFFEEEEEE));

  Widget _buildInfoGridTile(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: Colors.grey[500],
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 2),
      Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
    ],
  );

  Widget _buildSwitchTile(IconData icon, String title, bool value) => Row(
    children: [
      Icon(icon, size: 20, color: primaryGreen),
      const SizedBox(width: 14),
      Expanded(
        child: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      Switch.adaptive(
        value: value,
        activeTrackColor: primaryGreen,
        activeThumbColor: Colors.white,
        onChanged: (v) {},
      ),
    ],
  );
}
