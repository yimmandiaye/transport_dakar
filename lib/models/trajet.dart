// Modele de donnees representant un trajet de transport public a Dakar


enum LigneBRT { b1, b2, b3 }

class Trajet {
  final String id;
  final String ligne;
  final LigneBRT typeLigne;
  final String depart;
  final String arrivee;
  final String heureDepart;
  final int tarif;

  Trajet({
    required this.id,
    required this.ligne,
    required this.typeLigne,
    required this.depart,
    required this.arrivee,
    required this.heureDepart,
    required this.tarif,
  });

  String get nomLigne {
    switch (typeLigne) {
      case LigneBRT.b1:
        return 'B1';
      case LigneBRT.b2:
        return 'B2';
      case LigneBRT.b3:
        return 'B3';
    }
  }

  int estimerDureeMinutes() {
    const stationsBRT = [
      'Petersen',
      'Liberte 6',
      'Grand Medine',
      'Cardinal Hyacinthe Thiandoum',
      'Prefecture de Guediawaye',
    ];
    final idxDep = stationsBRT.indexOf(depart);
    final idxArr = stationsBRT.indexOf(arrivee);
    if (idxDep != -1 && idxArr != -1) {
      return (idxArr - idxDep).abs() * 5;
    }
    return 15;
  }

  String get tarifFormate {
    if (tarif >= 1000) {
      final milliers = tarif ~/ 1000;
      final reste = tarif % 1000;
      if (reste == 0) return '$milliers 000 FCFA';
      return '$milliers ${reste.toString().padLeft(3, '0')} FCFA';
    }
    return '$tarif FCFA';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ligne': ligne,
      'typeLigne': typeLigne.name,
      'depart': depart,
      'arrivee': arrivee,
      'heureDepart': heureDepart,
      'tarif': tarif,
    };
  }

  factory Trajet.fromMap(Map<String, dynamic> map) {
    return Trajet(
      id: map['id'] as String,
      ligne: map['ligne'] as String,
      typeLigne: LigneBRT.values.firstWhere(
        (e) => e.name == map['typeLigne'],
        orElse: () => LigneBRT.b1,
      ),
      depart: map['depart'] as String,
      arrivee: map['arrivee'] as String,
      heureDepart: map['heureDepart'] as String,
      tarif: map['tarif'] as int,
    );
  }
}