import 'package:flutter/material.dart';

class AutocompleteSpinPage extends StatefulWidget {
  const AutocompleteSpinPage({super.key});

  @override
  State<AutocompleteSpinPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<AutocompleteSpinPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _universityController =
      TextEditingController();
  final TextEditingController _majorController = TextEditingController();

  String? _selectedEducationLevel;
  String? _selectedYear;

  final List<String> _universities = [
    'Universitas Indonesia',
    'Institut Teknologi Bandung',
    'Universitas Gadjah Mada',
    'Universitas Padjadjaran',
    'Universitas Airlangga',
    'Institut Pertanian Bogor',
    'Universitas Brawijaya',
    'Universitas Diponegoro',
    'Universitas Sebelas Maret',
    'Universitas Negeri Jakarta',
    'Universitas Pamulang',
  ];

  final List<String> _majors = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Elektro',
    'Manajemen',
    'Akuntansi',
    'Hukum',
    'Kedokteran',
    'Psikologi',
    'Desain Komunikasi Visual',
    'Hubungan Internasional',
  ];

  final List<String> _educationLevels = [
    'SMA/Sederajat',
    'D3',
    'S1',
    'S2',
    'S3',
  ];

  final List<String> _years = [
    '2020',
    '2021',
    '2022',
    '2023',
    '2024',
    '2025',
    '2026',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Form dengan AutoComplete dan Spinner',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 8,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Mahasiswa',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 20),

                  // Universitas
                  _buildAutocompleteField(
                    label: 'Universitas',
                    controller: _universityController,
                    options: _universities,
                    hint: 'Cari universitas...',
                    icon: Icons.school,
                    onSelected: (val) {
                      _universityController.text = val;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Jurusan
                  _buildAutocompleteField(
                    label: 'Jurusan',
                    controller: _majorController,
                    options: _majors,
                    hint: 'Cari jurusan...',
                    icon: Icons.book,
                    onSelected: (val) {
                      _majorController.text = val;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Pendidikan
                  _buildDropdownField(
                    label: 'Pendidikan',
                    value: _selectedEducationLevel,
                    items: _educationLevels,
                    hint: 'Pilih jenjang pendidikan',
                    icon: Icons.school_outlined,
                    onChanged: (val) {
                      setState(() => _selectedEducationLevel = val);
                    },
                  ),

                  const SizedBox(height: 20),

                  // Tahun
                  _buildDropdownField(
                    label: 'Tahun Masuk',
                    value: _selectedYear,
                    items: _years,
                    hint: 'Pilih tahun masuk',
                    icon: Icons.calendar_today,
                    onChanged: (val) {
                      setState(() => _selectedYear = val);
                    },
                  ),

                  const SizedBox(height: 30),
                  _buildSubmitButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAutocompleteField({
    required String label,
    required TextEditingController controller,
    required List<String> options,
    required String hint,
    required IconData icon,
    required Function(String) onSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.deepPurple),
            const SizedBox(width: 8),
            Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.deepPurple)),
          ],
        ),
        const SizedBox(height: 8),
        Autocomplete<String>(
          optionsBuilder: (textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return const Iterable<String>.empty();
            }
            return options.where((option) => option
                .toLowerCase()
                .contains(textEditingValue.text.toLowerCase()));
          },
          onSelected: onSelected,
          fieldViewBuilder:
              (context, controllerField, focusNode, onSubmit) {
            return TextFormField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: hint,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              validator: (val) =>
                  val == null || val.isEmpty ? 'Wajib diisi' : null,
            );
          },
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required String hint,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.deepPurple),
            const SizedBox(width: 8),
            Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.deepPurple)),
          ],
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          hint: Text(hint),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
          validator: (val) =>
              val == null || val.isEmpty ? 'Wajib dipilih' : null,
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text(
          'Simpan Data',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Sukses'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Universitas: ${_universityController.text}'),
              Text('Jurusan: ${_majorController.text}'),
              Text('Pendidikan: $_selectedEducationLevel'),
              Text('Tahun: $_selectedYear'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _resetForm();
              },
              child: const Text('OK'),
            )
          ],
        ),
      );
    }
  }

  void _resetForm() {
    setState(() {
      _universityController.clear();
      _majorController.clear();
      _selectedEducationLevel = null;
      _selectedYear = null;
    });
  }

  @override
  void dispose() {
    _universityController.dispose();
    _majorController.dispose();
    super.dispose();
  }
}