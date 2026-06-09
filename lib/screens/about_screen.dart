import 'package:flutter/material.dart';
import '../app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text(
          'A propos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.textOnDark.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.train_rounded,
                      color: AppColors.textOnDark,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Transport Dakar',
                    style: TextStyle(
                      color: AppColors.textOnDark,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Application Flutter — ODD 11',
                    style: TextStyle(
                      color: AppColors.textOnDark.withValues(alpha: 0.75),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _Section(
              titre: 'Auteure',
              enfants: [
                _Ligne(
                  icone: Icons.person_outline,
                  label: 'Nom',
                  valeur: 'Mariam Ndiaye',
                ),
                _Ligne(
                  icone: Icons.school_outlined,
                  label: 'Promotion',
                  valeur: 'DAR26 — ESMT',
                ),
                _Ligne(
                  icone: Icons.code_outlined,
                  label: 'Module',
                  valeur: 'Developpement Multiplateforme',
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Section(
              titre: 'Source des donnees',
              enfants: [
                _Ligne(
                  icone: Icons.source_outlined,
                  label: 'Source',
                  valeur: 'Observations terrain — stations BRT Dakar',
                ),
                _Ligne(
                  icone: Icons.location_on_outlined,
                  label: 'Lieu',
                  valeur: 'Dakar, Senegal',
                ),
                _Ligne(
                  icone: Icons.calendar_today_outlined,
                  label: 'Date de collecte',
                  valeur: 'Juin 2026',
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Section(
              titre: 'Stations collectees',
              enfants: [
                _Ligne(
                  icone: Icons.train_outlined,
                  label: 'Station 1',
                  valeur: 'Petersen',
                ),
                _Ligne(
                  icone: Icons.train_outlined,
                  label: 'Station 2',
                  valeur: 'Liberte 6',
                ),
                _Ligne(
                  icone: Icons.train_outlined,
                  label: 'Station 3',
                  valeur: 'Grand Medine',
                ),
                _Ligne(
                  icone: Icons.train_outlined,
                  label: 'Station 4',
                  valeur: 'Cardinal Hyacinthe Thiandoum',
                ),
                _Ligne(
                  icone: Icons.train_outlined,
                  label: 'Station 5',
                  valeur: 'Prefecture de Guediawaye',
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Section(
              titre: 'Objectif de Developpement Durable',
              enfants: [
                _Ligne(
                  icone: Icons.public_outlined,
                  label: 'ODD',
                  valeur: 'ODD 11 — Villes et communautes durables',
                ),
                _Ligne(
                  icone: Icons.info_outline,
                  label: 'Contexte',
                  valeur:
                      'Faciliter l\'acces aux horaires et lignes du transport urbain a Dakar',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String titre;
  final List<Widget> enfants;

  const _Section({required this.titre, required this.enfants});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              letterSpacing: 2,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ...enfants,
        ],
      ),
    );
  }
}

class _Ligne extends StatelessWidget {
  final IconData icone;
  final String label;
  final String valeur;

  const _Ligne({
    required this.icone,
    required this.label,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icone, color: AppColors.primaryDark, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              valeur,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}