import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cv_data.dart';
import '../widgets/app_text_field.dart';
import 'cv_preview_screen.dart';

class CvFormScreen extends StatefulWidget {
  const CvFormScreen({super.key});

  @override
  State<CvFormScreen> createState() => _CvFormScreenState();
}

class _CvFormScreenState extends State<CvFormScreen> {
  static const _draftKey = 'cv_draft';

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _sectionCtrl = TextEditingController();
  final _departmentCtrl = TextEditingController();
  final _nationalIdCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDraft();
    for (final c in [_nameCtrl, _sectionCtrl, _departmentCtrl, _nationalIdCtrl]) {
      c.addListener(_saveDraft);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _sectionCtrl.dispose();
    _departmentCtrl.dispose();
    _nationalIdCtrl.dispose();
    super.dispose();
  }

  // ---------- Draft (SharedPreferences, JSON) ----------

  Future<void> _loadDraft() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_draftKey);
      if (raw == null) return;
      final data = CvData.fromJson(raw);
      _nameCtrl.text = data.fullName;
      _sectionCtrl.text = data.section;
      _departmentCtrl.text = data.department;
      _nationalIdCtrl.text = data.nationalId;
    } catch (_) {
      // Corrupted draft: ignore and start empty.
    }
  }

  Future<void> _saveDraft() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_draftKey, _buildData().toJson());
    } catch (_) {}
  }

  // ---------- Validation (one small function per field) ----------

  String? _validateName(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Please enter your name';
    if (t.length < 3) return 'Name must be at least 3 characters';
    return null;
  }

  String? _validateNotEmpty(String? v, String fieldName) {
    if ((v ?? '').trim().isEmpty) return 'Please enter $fieldName';
    return null;
  }

  String? _validateNationalId(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Please enter the national ID';
    if (!RegExp(r'^\d+$').hasMatch(t)) return 'National ID must contain digits only';
    if (t.length != 14) return 'National ID must be exactly 14 digits (you entered ${t.length})';
    return null;
  }

  // ---------- Build model AFTER validation ----------

  CvData _buildData() => CvData(
        fullName: _nameCtrl.text.trim(),
        section: _sectionCtrl.text.trim(),
        department: _departmentCtrl.text.trim(),
        nationalId: _nationalIdCtrl.text.trim(),
      );

  void _onShowCv() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final data = _buildData();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CvPreviewScreen(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CV Generator')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _nameCtrl,
                  label: 'Full name',
                  icon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  validator: _validateName,
                ),
                AppTextField(
                  controller: _sectionCtrl,
                  label: 'Section',
                  icon: Icons.group_outlined,
                  validator: (v) => _validateNotEmpty(v, 'Section'),
                ),
                AppTextField(
                  controller: _departmentCtrl,
                  label: 'Department',
                  icon: Icons.school_outlined,
                  validator: (v) => _validateNotEmpty(v, 'Department'),
                ),
                AppTextField(
                  controller: _nationalIdCtrl,
                  label: 'National ID',
                  icon: Icons.badge_outlined,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  maxLength: 14,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                  ],
                  validator: _validateNationalId,
                  onFieldSubmitted: (_) => _onShowCv(),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _onShowCv,
                  icon: const Icon(Icons.description_outlined),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Show CV', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
