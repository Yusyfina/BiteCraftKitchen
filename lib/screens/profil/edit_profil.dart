import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pesanmakan/utils/warna.dart';

class EditProfilPage extends StatefulWidget {
  const EditProfilPage({super.key});

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  final _namaController = TextEditingController();
  File? _image;
  String? _photoBase64;
  bool _loading = false;

  final uid = FirebaseAuth.instance.currentUser!.uid;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadData();
    _retrieveLostImage();
  }

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final doc = await FirebaseFirestore.instance
        .collection('akun')
        .doc(uid)
        .get();

    if (doc.exists) {
      _namaController.text = doc.data()?['nama'] ?? '';
      _photoBase64 = doc.data()?['photoBase64'];
      if (mounted) setState(() {});
    }
  }

  Future<void> _retrieveLostImage() async {
    final response = await _picker.retrieveLostData();
    if (response.isEmpty) return;

    if (response.file != null && mounted) {
      setState(() {
        _image = File(response.file!.path);
        _photoBase64 = null;
      });
    }
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 40,
      maxWidth: 400,
    );

    if (picked != null && mounted) {
      setState(() {
        _image = File(picked.path);
        _photoBase64 = null;
      });
    }
  }

  Future<void> _hapusFotoProfil() async {
    setState(() {
      _image = null;
      _photoBase64 = null;
    });

    await FirebaseFirestore.instance.collection('akun').doc(uid).update({
      'photoBase64': FieldValue.delete(),
    });
  }

  Future<void> _simpan() async {
    setState(() => _loading = true);

    try {
      final Map<String, dynamic> data = {'nama': _namaController.text.trim()};

      if (_image != null) {
        final bytes = await _image!.readAsBytes();
        data['photoBase64'] = base64Encode(bytes);
      } else if (_photoBase64 == null) {
        data['photoBase64'] = FieldValue.delete();
      }

      await FirebaseFirestore.instance
          .collection('akun')
          .doc(uid)
          .set(data, SetOptions(merge: true));

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Gagal menyimpan profil')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider? avatarImage;

    if (_image != null) {
      avatarImage = FileImage(_image!);
    } else if (_photoBase64 != null) {
      avatarImage = MemoryImage(base64Decode(_photoBase64!));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    backgroundColor: secondaryColor,
                    radius: 45,
                    backgroundImage: avatarImage,
                    child: avatarImage == null
                        ? const Icon(
                            Icons.add_a_photo,
                            size: 30,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
                if (avatarImage != null)
                  GestureDetector(
                    onTap: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text(
                            'Hapus Foto Profil',
                            style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          content: const Text(
                            'Yakin ingin menghapus foto profil?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Batal'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text(
                                'Hapus',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        await _hapusFotoProfil();
                      }
                    },
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.red,
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                hintText: 'Nama',
                floatingLabelStyle: TextStyle(color: primaryColor),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _loading ? null : _simpan,
                child: _loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Simpan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
