// Ecran principal affichant la liste des trajets avec filtres et recherche

import 'package:flutter/material.dart';
import '../models/trajet.dart';
import '../data/trajets_data.dart';
import '../widgets/trajet_card.dart';
import '../app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Trajet> _tousLesTrajets = [];
  String? _filtreDepart;
  String _rechercheArrivee = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tousLesTrajets = List.from(trajetsInitiaux);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Trajet> get _trajetsFiltres {
    return _tousLesTrajets.where((t) {
      final matchDepart = _filtreDepart == null ||
          t.depart.toLowerCase() == _filtreDepart!.toLowerCase();
      final matchArrivee = _rechercheArrivee.isEmpty ||
          t.arrivee.toLowerCase().contains(_rechercheArrivee.toLowerCase());
      return matchDepart && matchArrivee;
    }).toList();
  }

  List<String> get _departsUniques {
    final Set<String> departs = {};
    for (final t in _tousLesTrajets) {
      departs.add(t.depart);
    }
    return departs.toList()..sort();
  }

  double _calculerTarifMoyen(List<Trajet> trajets) {
    if (trajets.isEmpty) return 0.0;
    final total = trajets.map((t) => t.tarif).reduce((a, b) => a + b);
    return total / trajets.length;
  }

  void _ajouterTrajet(Trajet trajet) {
    setState(() => _tousLesTrajets.add(trajet));
  }

  void _modifierTrajet(Trajet modifie) {
    setState(() {
      final index = _tousLesTrajets.indexWhere((t) => t.id == modifie.id);
      if (index != -1) _tousLesTrajets[index] = modifie;
    });
  }

  void _naviguerVersFormulaire() async {
    final result = await Navigator.pushNamed(context, '/form');
    if (result is Trajet) _ajouterTrajet(result);
  }

  @override
  Widget build(BuildContext context) {
    final trajetsFiltres = _trajetsFiltres;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.directions_bus_rounded,
                color: AppColors.textOnDark,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Transport Dakar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'BRT Senegal',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.info_outline,
              color: AppColors.textSecondary,
            ),
            onPressed: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.backgroundDark.withValues(alpha: 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: AppColors.textPrimary),
                    onChanged: (val) =>
                        setState(() => _rechercheArrivee = val),
                    decoration: InputDecoration(
                      hintText: "Rechercher par point d'arrivee...",
                      hintStyle:
                          const TextStyle(color: AppColors.textHint),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.primary,
                      ),
                      suffixIcon: _rechercheArrivee.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.clear_rounded,
                                size: 18,
                                color: AppColors.textHint,
                              ),
                              onPressed: () => setState(() {
                                _searchController.clear();
                                _rechercheArrivee = '';
                              }),
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _FiltreChip(
                        label: 'Tous',
                        selected: _filtreDepart == null,
                        onTap: () =>
                            setState(() => _filtreDepart = null),
                      ),
                      ..._departsUniques.map(
                        (dep) => _FiltreChip(
                          label: dep,
                          selected: _filtreDepart?.toLowerCase() ==
                              dep.toLowerCase(),
                          onTap: () => setState(
                            () => _filtreDepart =
                                _filtreDepart?.toLowerCase() ==
                                        dep.toLowerCase()
                                    ? null
                                    : dep,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: AppColors.backgroundDark.withValues(alpha: 0.07),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text(
                      'Total Trajets',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${trajetsFiltres.length}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 1,
                  height: 34,
                  color: AppColors.divider,
                ),
                Column(
                  children: [
                    const Text(
                      'Tarif Moyen',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_calculerTarifMoyen(trajetsFiltres).toStringAsFixed(0)} FCFA',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${trajetsFiltres.length} trajet(s)',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (_filtreDepart != null || _rechercheArrivee.isNotEmpty)
                  GestureDetector(
                    onTap: () => setState(() {
                      _filtreDepart = null;
                      _rechercheArrivee = '';
                      _searchController.clear();
                    }),
                    child: const Text(
                      'Reinitialiser',
                      style: TextStyle(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: trajetsFiltres.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.backgroundDark
                                    .withValues(alpha: 0.08),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.search_off_rounded,
                            size: 44,
                            color: AppColors.divider,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Aucun trajet trouve',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding:
                        const EdgeInsets.only(bottom: 90, top: 4),
                    itemCount: trajetsFiltres.length,
                    itemBuilder: (context, index) {
                      final trajet = trajetsFiltres[index];
                      return CarteTrajet(
                        trajet: trajet,
                        onTap: () async {
                          final result = await Navigator.pushNamed(
                            context,
                            '/detail',
                            arguments: trajet,
                          );
                          if (result is Trajet) {
                            _modifierTrajet(result);
                          } else if (result == 'deleted') {
                            setState(() {
                              _tousLesTrajets.removeWhere(
                                  (t) => t.id == trajet.id);
                            });
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _naviguerVersFormulaire,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnDark,
        elevation: 4,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Ajouter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _FiltreChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FiltreChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: selected
              ? []
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? AppColors.textOnDark
                : AppColors.textPrimary,
            fontWeight:
                selected ? FontWeight.bold : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}