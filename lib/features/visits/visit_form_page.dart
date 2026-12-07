import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../app.dart';
import '../../models/property.dart';
import 'visit_review_page.dart';

class VisitFormPage extends StatefulWidget {
  const VisitFormPage({
    super.key,
    required this.property,
    required this.result,
  });
  final Property property;
  final String result;
  @override
  State<VisitFormPage> createState() => _VisitFormPageState();
}

class _VisitFormPageState extends State<VisitFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _action = TextEditingController();
  final _observations = TextEditingController();
  final _picker = ImagePicker();
  String? _photoPath;
  bool? _hadFocus;
  @override
  void dispose() {
    _action.dispose();
    _observations.dispose();
    super.dispose();
  }

  Future<void> _review() async {
    if (!_formKey.currentState!.validate()) return;
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => VisitReviewPage(
          property: widget.property,
          result: widget.result,
          hadFocus: _hadFocus,
          actionTaken: _action.text.trim(),
          observations: _observations.text.trim().isEmpty
              ? null
              : _observations.text.trim(),
          photoPath: _photoPath,
        ),
      ),
    );
    if (saved == true && mounted) Navigator.of(context).pop(true);
  }

  Future<void> _addPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Tirar foto'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Escolher da galeria'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final image = await _picker.pickImage(
      source: source,
      imageQuality: 82,
      maxWidth: 1800,
    );
    if (image == null) return;
    final documents = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(documents.path, 'visit_photos'));
    await folder.create(recursive: true);
    final extension = p.extension(image.path).isEmpty
        ? '.jpg'
        : p.extension(image.path);
    final savedPath = p.join(
      folder.path,
      'visit_${DateTime.now().millisecondsSinceEpoch}$extension',
    );
    await File(image.path).copy(savedPath);
    if (mounted) setState(() => _photoPath = savedPath);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Registrar visita',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    body: Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
        children: [
          Card(
            child: ListTile(
              title: Text(
                widget.property.displayAddress,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: EloDengueApp.navy,
                ),
              ),
              subtitle: Text(
                '${widget.property.type}${widget.property.unit?.isNotEmpty == true ? ' • ${widget.property.unit}' : ''} • ${widget.result}',
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Focos encontrados?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: EloDengueApp.navy,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _ChoiceButton(
                  label: 'Sim',
                  selected: _hadFocus == true,
                  onTap: () => setState(() => _hadFocus = true),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ChoiceButton(
                  label: 'Não',
                  selected: _hadFocus == false,
                  onTap: () => setState(() => _hadFocus = false),
                ),
              ),
            ],
          ),
          if (_hadFocus == null)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text(
                'Selecione uma opção para continuar.',
                style: TextStyle(color: Color(0xFF71818A), fontSize: 12),
              ),
            ),
          const SizedBox(height: 22),
          const Text(
            'Medidas adotadas',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: EloDengueApp.navy,
            ),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _action,
            minLines: 3,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Descreva as medidas adotadas.'
                : null,
            decoration: const InputDecoration(
              hintText: 'Descreva as medidas adotadas',
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Observações (opcional)',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: EloDengueApp.navy,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _observations,
            minLines: 2,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'Informações adicionais sobre a visita',
            ),
          ),
          const SizedBox(height: 18),
          if (_photoPath == null)
            OutlinedButton.icon(
              onPressed: _addPhoto,
              icon: const Icon(Icons.camera_alt_outlined),
              label: const Text('Adicionar foto (opcional)'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(
                  color: Color(0xFF9AB8BF),
                  style: BorderStyle.solid,
                ),
              ),
            )
          else
            Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    File(_photoPath!),
                    height: 190,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: () => setState(() => _photoPath = null),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _hadFocus == null ? null : _review,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Revisar visita'),
          ),
        ],
      ),
    ),
  );
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onTap,
    style: OutlinedButton.styleFrom(
      backgroundColor: selected ? EloDengueApp.navy : Colors.white,
      foregroundColor: selected ? Colors.white : EloDengueApp.navy,
      side: BorderSide(
        color: selected ? EloDengueApp.navy : const Color(0xFFD3E3E5),
      ),
      padding: const EdgeInsets.symmetric(vertical: 17),
    ),
    child: Text(
      label,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    ),
  );
}
