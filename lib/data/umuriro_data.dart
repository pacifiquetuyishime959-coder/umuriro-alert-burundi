class FireAlertItem {
  final String refId;
  final String kind; // INCENDIE ou RISQUE
  final String category;
  final String location;
  final String statusFr;
  final String statusRn;
  final String note;
  final String date;

  const FireAlertItem({
    required this.refId,
    required this.kind,
    required this.category,
    required this.location,
    required this.statusFr,
    required this.statusRn,
    required this.note,
    required this.date,
  });
}

class PreventionModule {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const PreventionModule({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

const List<FireAlertItem> initialFireAlerts = [
  FireAlertItem(
    refId: 'UM-2026-001',
    kind: 'RISQUE',
    category: 'Multiprises surchargées / Câbles',
    location: 'Marché pilote — Bloc B (Démo)',
    statusFr: 'En cours de vérification',
    statusRn: 'Biriko birasuzumwa',
    note: 'Risque électrique signalé : plusieurs appareils branchés sur une même prise.',
    date: '18 déc. 2026',
  ),
  FireAlertItem(
    refId: 'UM-2026-002',
    kind: 'RISQUE',
    category: 'Passage de secours encombré',
    location: 'Allée principale (Démo)',
    statusFr: 'Risque confirmé — dégagement demandé',
    statusRn: 'Vyemejwe — bisabwa gusubirwamwo',
    note: 'Marchandises bloquant partiellement le passage des véhicules de secours.',
    date: '17 déc. 2026',
  ),
];

const List<PreventionModule> preventionModulesList = [
  PreventionModule(
    id: 'PM1',
    icon: '⚡',
    titleFr: 'Risques électriques',
    titleRn: 'Impanuka z’umuyagankuba',
    pointsFr: [
      'Éviter les branchements électriques improvisés et les multiprises surchargées.',
      'Ne jamais manipuler un câble ou un tableau électrique endommagé sans électricien qualifié.',
      'Débrancher les appareils non essentiels à la fermeture du magasin.',
    ],
    pointsRn: [
      'Irinde amasinga atunganyijwe nabi n’amatwi y’umuyagankuba arengejwe.',
      'Ntukore ku muyagankuba wazinguritse utari umuhinga.',
      'Zimya ibikoresho bitakenewe igihe ugara iduka.',
    ],
  ),
  PreventionModule(
    id: 'PM2',
    icon: '🧯',
    titleFr: 'Utiliser un extincteur & limites',
    titleRn: 'Gukoresha ibizimyamuriro',
    pointsFr: [
      'Vérifier régulièrement la date de contrôle des extincteurs du marché.',
      'Ne jamais tenter d’éteindre un incendie important sans formation et équipement adaptés.',
      'En cas de fumée épaisse ou de propagation rapide, évacuer immédiatement.',
    ],
    pointsRn: [
      'Raba kenshi ko ibizimyamuriro bikora neza.',
      'Ntukagerageze kuzimya umuriro munini utavyize.',
      'Igihe hari umwotsi mwinshi, hunga ubwo nyene.',
    ],
  ),
  PreventionModule(
    id: 'PM3',
    icon: '🚪',
    titleFr: 'Évacuation & passages de secours',
    titleRn: 'Guhunga n’inzira z’ubutabazi',
    pointsFr: [
      'Garder toujours les sorties de secours et les allées accessibles.',
      'Ne jamais entrer dans un bâtiment en feu pour sauver des marchandises.',
      'Rejoindre le point de rassemblement et suivre les consignes des secours.',
    ],
    pointsRn: [
      'Reka inzira z’ubutabazi zama zuguruye.',
      'Ntukinjire mu nzu iriko irasha kurondera ibintu.',
      'Ja ahantu hatekaniwe wumve impanuro z’abatabazi.',
    ],
  ),
];
