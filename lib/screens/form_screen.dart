// Formulaire de saisie pour ajouter ou modifier des trajets

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/trajet.dart';
import '../data/trajets_data.dart';
import '../app_theme.dart';


class FormScreen extends StatefulWidget {
  final Trajet? trajetAEditer;

  const FormScreen({super.key, this.trajetAEditer});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _heureCtrl = TextEditingController();
  final TextEditingController _tarifCtrl = TextEditingController();

  String? _ligneSel;
  String? _departSel;
  String? _arriveeSel;
  Trajet? _trajetOriginal;

  bool get _estModification => widget.trajetAEditer != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.trajetAEditer != null && _trajetOriginal == null) {
      _trajetOriginal = widget.trajetAEditer;
      _ligneSel = widget.trajetAEditer!.ligne;
      _departSel = widget.trajetAEditer!.depart;
      _arriveeSel = widget.trajetAEditer!.arrivee;
      _heureCtrl.text = widget.trajetAEditer!.heureDepart;
      _tarifCtrl.text = widget.trajetAEditer!.tarif.toString();
    }
  }

  @override
  void dispose() {
    _heureCtrl.dispose();
    _tarifCtrl.dispose();
    super.dispose();
  }

  void _sauvegarder() {
    if (!_formKey.currentState!.validate()) return;

    if (_departSel == _arriveeSel) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "Le point de depart et d'arrivee doivent etre differents.",
          ),
          backgroundColor: AppColors.backgroundDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

   final typeLigne = LigneBRT.values.firstWhere(
  (e) => e.name == _ligneSel!.toLowerCase(),
  orElse: () => LigneBRT.b1,
);

final trajet = Trajet(
  id: widget.trajetAEditer?.id ??
      DateTime.now().millisecondsSinceEpoch.toString(),
  ligne: _ligneSel!,
  typeLigne: typeLigne,
  depart: _departSel!,
  arrivee: _arriveeSel!,
  heureDepart: _heureCtrl.text.trim(),
  tarif: int.parse(_tarifCtrl.text.trim()),
);

    Navigator.pop(context, trajet);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: Text(
          _estModification ? 'Modifier le trajet' : 'Nouveau trajet',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.backgroundDark.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _Label('Ligne de transport'),
                    _Dropdown(
                      hint: 'Selectionnez une ligne',
                      valeur: _ligneSel,
                      items: lignesDisponibles,
                      icone: Icons.route_rounded,
                      onChanged:
                          (val) => setState(() {
                            _ligneSel = val;
                            _departSel = null;
                            _arriveeSel = null;
                          }),
                      validator:
                          (v) => v == null ? 'Choisissez une ligne' : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _Label('Itineraire'),
              Row(
                children: [
                  Expanded(
                    child: _Dropdown(
                      hint: 'Depart',
                      valeur: _departSel,
                      items: stationsBRT,
                      icone: Icons.location_on_rounded,
                      onChanged: (v) => setState(() => _departSel = v),
                      validator: (v) => v == null ? 'Requis' : null,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  Expanded(
                    child: _Dropdown(
                      hint: 'Arrivee',
                      valeur: _arriveeSel,
                      items: stationsBRT,
                      icone: Icons.flag_rounded,
                      onChanged: (v) => setState(() => _arriveeSel = v),
                      validator: (v) => v == null ? 'Requis' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _Label('Heure de depart'),
              _ChampTexte(
                controller: _heureCtrl,
                hint: 'HH:MM  (ex. 07:30)',
                icone: Icons.access_time_rounded,
                keyboard: TextInputType.datetime,
                formatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9:]')),
                  LengthLimitingTextInputFormatter(5),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Veuillez entrer une heure';
                  }
                  if (!RegExp(r'^\d{2}:\d{2}$').hasMatch(v.trim())) {
                    return 'Format attendu : HH:MM';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              _Label('Tarif (en FCFA)'),
              _ChampTexte(
                controller: _tarifCtrl,
                hint: 'ex. 500',
                icone: Icons.payments_outlined,
                keyboard: TextInputType.number,
                formatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Veuillez entrer un tarif';
                  }
                  final t = int.tryParse(v.trim());
                  if (t == null || t <= 0) {
                    return 'Le tarif doit etre superieur a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              // Bouton principal — fond sombre, icone/texte or
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _sauvegarder,
                  icon: Icon(
                    _estModification
                        ? Icons.save_rounded
                        : Icons.add_circle_outline_rounded,
                    color: AppColors.textOnDark,
                    size: 18,
                  ),
                  label: Text(
                    _estModification
                        ? 'Enregistrer les modifications'
                        : 'Ajouter ce trajet',
                    style: const TextStyle(
                      color: AppColors.textOnDark,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    side: const BorderSide(color: AppColors.divider),
                  ),
                  child: const Text(
                    'Annuler',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String texte;
  const _Label(this.texte);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        texte,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 13,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

InputDecoration _decoChamp({required String hint, required IconData icone}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.textHint),
    prefixIcon: Icon(icone, color: AppColors.primary, size: 20),
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.error, width: 2),
    ),
  );
}

class _ChampTexte extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icone;
  final TextInputType keyboard;
  final List<TextInputFormatter> formatters;
  final FormFieldValidator<String> validator;

  const _ChampTexte({
    required this.controller,
    required this.hint,
    required this.icone,
    required this.keyboard,
    required this.formatters,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      style: const TextStyle(color: AppColors.textPrimary),
      inputFormatters: formatters,
      decoration: _decoChamp(hint: hint, icone: icone),
      validator: validator,
    );
  }
}

class _Dropdown extends StatelessWidget {
  final String hint;
  final String? valeur;
  final List<String> items;
  final IconData icone;
  final ValueChanged<String?> onChanged;
  final FormFieldValidator<String?> validator;

  const _Dropdown({
    required this.hint,
    required this.valeur,
    required this.items,
    required this.icone,
    required this.onChanged,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valeur,
      dropdownColor: AppColors.surface,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      hint: Text(
        hint,
        style: const TextStyle(color: AppColors.textHint, fontSize: 13),
      ),
      isExpanded: true,
      decoration: _decoChamp(hint: hint, icone: icone).copyWith(
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      ),
      items:
          items
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
      onChanged: onChanged,
      validator: validator,
    );
  }
}
