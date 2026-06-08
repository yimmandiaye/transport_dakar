// Donnees reelles du BRT de Dakar pour l'application

import '../models/trajet.dart';

final List<Trajet> trajetsInitiaux = [
  Trajet(
    id: '1',
    ligne: 'B1',
    typeLigne: LigneBRT.b1,
    depart: 'Petersen',
    arrivee: 'Liberté 6',
    heureDepart: '06:00',
    tarif: 400,
  ),
  Trajet(
    id: '2',
    ligne: 'B2',
    typeLigne: LigneBRT.b2,
    depart: 'Grand Médine',
    arrivee: 'Petersen',
    heureDepart: '06:20',
    tarif: 500,
  ),
  Trajet(
    id: '3',
    ligne: 'B3',
    typeLigne: LigneBRT.b3,
    depart: 'Petersen',
    arrivee: 'Préfecture de Guédiawaye',
    heureDepart: '06:00',
    tarif: 500,
  ),
  Trajet(
    id: '4',
    ligne: 'B1',
    typeLigne: LigneBRT.b1,
    depart: 'Cardinal H. Thiandoum',
    arrivee: 'Préfecture de Guédiawaye',
    heureDepart: '06:25',
    tarif: 500,
  ),
  Trajet(
    id: '5',
    ligne: 'B2',
    typeLigne: LigneBRT.b2,
    depart: 'Préfecture de Guédiawaye',
    arrivee: 'Petersen',
    heureDepart: '06:00',
    tarif: 500,
  ),
];

const List<String> stationsBRT = [
  'Petersen',
  'Liberte 6',
  'Grand Medine',
  'Cardinal Hyacinthe Thiandoum',
  'Prefecture de Guediawaye',
];

const List<String> lignesDisponibles = ['B1', 'B2', 'B3'];
