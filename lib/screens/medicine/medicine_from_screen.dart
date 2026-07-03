import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:medic_reminder/providers/medicine_provider.dart';
import 'package:medic_reminder/core/models/medicine_model.dart';
import 'package:medic_reminder/widgets/custom_input.dart';
import 'package:medic_reminder/widgets/custom_button.dart';
import 'package:intl/intl.dart';
import 'package:medic_reminder/services/image_service.dart';

class MedicineFormScreen extends StatefulWidget {
  final bool isEdit;
  final int? medicineId; // null for add

  const MedicineFormScreen({super.key, required this.isEdit, this.medicineId});

  @override
  State<MedicineFormScreen> createState() => _MedicineFormScreenState();
}

class _MedicineFormScreenState extends State<MedicineFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _dose = '';
  int _frequency = 1;
  List<TimeOfDay> _times = [];
  int _duration = 1;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 30));
  String? _photoPath;
  String? _note;
  bool _isActive = true;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.medicineId != null) {
      _loadMedicine();
    }
  }

  Future<void> _loadMedicine() async {
    final provider = Provider.of<MedicineProvider>(context, listen: false);
    final med = provider.medicines.firstWhere(
      (m) => m.id == widget.medicineId,
      orElse: () => MedicineModel(
        userId: 0,
        name: '',
        dose: '',
        frequency: 1,
        times: '[]',
        duration: 1,
        startDate: DateTime.now().toIso8601String(),
        endDate: DateTime.now().toIso8601String(),
        isActive: true,
        createdAt: DateTime.now().toIso8601String(),
      ),
    );
    if (med.id != null) {
      setState(() {
        _name = med.name;
        _dose = med.dose;
        _frequency = med.frequency;
        _times = (med.times.isNotEmpty)
            ? (med.times
                .substring(1, med.times.length - 1)
                .split(', ')
                .map((t) {
                final parts = t.split(':');
                return TimeOfDay(
                    hour: int.parse(parts[0]), minute: int.parse(parts[1]));
              }).toList())
            : [];
        _duration = med.duration;
        _startDate = DateTime.parse(med.startDate);
        _endDate = DateTime.parse(med.endDate);
        _photoPath = med.photo;
        _note = med.note;
        _isActive = med.isActive;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Obat' : 'Tambah Obat'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Photo picker
                      GestureDetector(
                        onTap: _pickImage,
                        child: _photoPath == null
                            ? Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Icon(Icons.camera_alt,
                                    size: 40, color: Colors.grey),
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.file(
                                  File(_photoPath!),
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                      const SizedBox(height: 24),

                      CustomInput(
                        label: 'Nama Obat',
                        initialValue: _name,
                        validator: (v) => v == null || v.isEmpty
                            ? 'Nama obat tidak boleh kosong'
                            : null,
                        onSaved: (v) => _name = v!.trim(),
                      ),
                      const SizedBox(height: 16),

                      CustomInput(
                        label: 'Dosis',
                        hintText: 'e.g. 2 tablet',
                        initialValue: _dose,
                        validator: (v) => v == null || v.isEmpty
                            ? 'Dosis tidak boleh kosong'
                            : null,
                        onSaved: (v) => _dose = v!.trim(),
                      ),
                      const SizedBox(height: 16),

                      // Frequency dropdown
                      DropdownButtonFormField<int>(
                        decoration: const InputDecoration(labelText: 'Frekuensi'),
                        value: _frequency,
                        items: const [
                          DropdownMenuItem(value: 1, child: Text('1x sehari')),
                          DropdownMenuItem(value: 2, child: Text('2x sehari')),
                          DropdownMenuItem(value: 3, child: Text('3x sehari')),
                          DropdownMenuItem(value: 4, child: Text('4x sehari')),
                        ],
                        onChanged: (v) => setState(() => _frequency = v!),
                      ),
                      const SizedBox(height: 16),

                      // Time pickers (multiple)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Waktu Minum',
                            style: Theme.of(context).textTheme.bodyMedium),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          ..._times.map((t) => Chip(
                                label: Text(t.format(context)),
                                onDeleted: () => setState(
                                    () => _times.removeWhere((e) => e == t)),
                              )),
                          ActionChip(
                            label: const Text('Tambah Waktu'),
                            onPressed: _pickTime,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Duration
                      CustomInput(
                        label: 'Durasi (hari)',
                        keyboardType: TextInputType.number,
                        initialValue: _duration.toString(),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Durasi diperlukan';
                          final n = int.tryParse(v);
                          if (n == null || n <= 0) return 'Masukkan angka positif';
                          return null;
                        },
                        onSaved: (v) => _duration = int.parse(v!),
                      ),
                      const SizedBox(height: 16),

                      // Start / End date pickers
                      Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              title: const Text('Tanggal Mulai'),
                              subtitle:
                                  Text(DateFormat('yyyy-MM-dd').format(_startDate)),
                              trailing: const Icon(Icons.calendar_today),
                              onTap: () => _pickDate(isStart: true),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: const Text('Tanggal Selesai'),
                              subtitle:
                                  Text(DateFormat('yyyy-MM-dd').format(_endDate)),
                              trailing: const Icon(Icons.calendar_today),
                              onTap: () => _pickDate(isStart: false),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Note
                      CustomInput(
                        label: 'Catatan',
                        maxLines: 3,
                        initialValue: _note,
                        onSaved: (v) => _note = v,
                      ),
                      const SizedBox(height: 16),

                      // Active switch
                      SwitchListTile(
                        title: const Text('Reminder Aktif'),
                        value: _isActive,
                        onChanged: (v) => setState(() => _isActive = v),
                      ),
                      const SizedBox(height: 24),

                      CustomButton(
                        text: widget.isEdit ? 'Simpan Perubahan' : 'Simpan',
                        onPressed: _saveForm,
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Future<void> _pickImage() async {
    final imageService = ImageService();
    final path = await imageService.pickImageFromGallery();
    if (path != null) setState(() => _photoPath = path);
  }

  Future<void> _pickTime() async {
    final TimeOfDay? time = await showTimePicker(
        context: context, initialTime: const TimeOfDay(hour: 8, minute: 0));
    if (time != null) {
      setState(() => _times.add(time));
    }
  }

  Future<void> _pickDate({required bool isStart}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
          if (_endDate.isBefore(_startDate)) _endDate = _startDate;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  Future<void> _saveForm() async {
    final form = _formKey.currentState!;
    if (!form.validate() || _times.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lengkapi semua field')));
      return;
    }
    form.save();

    final provider = Provider.of<MedicineProvider>(context, listen: false);

    final now = DateTime.now().toIso8601String();

    final medicine = MedicineModel(
      id: widget.isEdit ? widget.medicineId : null,
      userId: provider.userId!,
      name: _name,
      dose: _dose,
      frequency: _frequency,
      times: jsonEncode(_times
          .map((t) =>
              '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}')
          .toList()),
      duration: _duration,
      startDate: DateFormat('yyyy-MM-dd').format(_startDate),
      endDate: DateFormat('yyyy-MM-dd').format(_endDate),
      photo: _photoPath,
      note: _note,
      isActive: _isActive,
      createdAt: now,
    );

    setState(() => _isLoading = true);
    if (widget.isEdit) {
      await provider.editMedicine(medicine, _times);
    } else {
      await provider.addMedicine(medicine, _times);
    }
    setState(() => _isLoading = false);
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
