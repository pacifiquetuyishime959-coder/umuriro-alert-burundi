import 'package:flutter/material.dart';
import 'data/umuriro_data.dart';

void main() {
  runApp(const UmuriroAlertApp());
}

class UmuriroAlertApp extends StatefulWidget {
  const UmuriroAlertApp({super.key});

  @override
  State<UmuriroAlertApp> createState() => _UmuriroAlertAppState();
}

class _UmuriroAlertAppState extends State<UmuriroAlertApp> {
  bool _isKirundi = false;
  bool _entered = false;
  int _initialTab = 0;
  final List<FireAlertItem> _alerts = List.from(initialFireAlerts);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMURIRO ALERT BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC62828),
          primary: const Color(0xFFC62828),
          secondary: const Color(0xFF0D47A1),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: !_entered
          ? UmuriroWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (tab) {
                setState(() {
                  _initialTab = tab;
                  _entered = true;
                });
              },
            )
          : UmuriroMainShell(
              isKirundi: _isKirundi,
              initialTab: _initialTab,
              alerts: _alerts,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddAlert: (a) => setState(() => _alerts.insert(0, a)),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class UmuriroWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onEnter;

  const UmuriroWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF0D47A1), width: 1.5),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'Umuriro.jpeg',
                      height: 180,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.local_fire_department, size: 80, color: Color(0xFFC62828));
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'UMURIRO ALERT BURUNDI',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF0D47A1), fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    rn
                        ? '« Gutahura hakiri kare, gukingira umuriro, kurinda ubuzima n’ubudandaji. »'
                        : '« Détecter tôt, prévenir le feu, protéger les vies et les commerces. »',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFFC62828), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC62828),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.local_fire_department),
                label: Text(
                  rn ? 'MENYESHA UMURIRO' : 'SIGNALER UN INCENDIE',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(0),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.report_problem_outlined),
                label: Text(
                  rn ? 'MENYESHA ICOSHOBORA GUTERA UMURIRO' : 'SIGNALER UN RISQUE',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(1),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF0D47A1),
                  side: const BorderSide(color: Color(0xFF0D47A1), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.shield_outlined),
                label: Text(
                  rn ? 'KWIGA GUKINGIRA UMURIRO' : 'APPRENDRE À PRÉVENIR',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UmuriroMainShell extends StatefulWidget {
  final bool isKirundi;
  final int initialTab;
  final List<FireAlertItem> alerts;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<FireAlertItem> onAddAlert;
  final VoidCallback onBackHome;

  const UmuriroMainShell({
    super.key,
    required this.isKirundi,
    required this.initialTab,
    required this.alerts,
    required this.onLanguageChanged,
    required this.onAddAlert,
    required this.onBackHome,
  });

  @override
  State<UmuriroMainShell> createState() => _UmuriroMainShellState();
}

class _UmuriroMainShellState extends State<UmuriroMainShell> {
  late int _tab;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      ReportFireScreen(isKirundi: rn, alerts: widget.alerts, onAddAlert: widget.onAddAlert),
      ReportRiskScreen(isKirundi: rn, alerts: widget.alerts, onAddAlert: widget.onAddAlert),
      DashboardAlertsScreen(isKirundi: rn, alerts: widget.alerts),
      PreventionAcademyScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        title: const Text('UMURIRO ALERT BURUNDI', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.local_fire_department_outlined),
            selectedIcon: const Icon(Icons.local_fire_department),
            label: rn ? 'Umuriro' : 'Incendie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.report_problem_outlined),
            selectedIcon: const Icon(Icons.report_problem),
            label: rn ? 'Ubutare' : 'Risque',
          ),
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: rn ? 'Suivi' : 'Suivi',
          ),
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(Icons.shield),
            label: rn ? 'Inyigisho' : 'Prévention',
          ),
        ],
      ),
    );
  }
}

class ReportFireScreen extends StatefulWidget {
  final bool isKirundi;
  final List<FireAlertItem> alerts;
  final ValueChanged<FireAlertItem> onAddAlert;

  const ReportFireScreen({
    super.key,
    required this.isKirundi,
    required this.alerts,
    required this.onAddAlert,
  });

  @override
  State<ReportFireScreen> createState() => _ReportFireScreenState();
}

class _ReportFireScreenState extends State<ReportFireScreen> {
  String _place = 'Marché';
  String _observation = 'Fumée';
  final _locationCtrl = TextEditingController(text: 'Bujumbura — Nom du marché / secteur');
  final _noteCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _locationCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? '⚠️ Ntukegere umuriro kugira ufate ifoto. Igira kure umenyeshe ubutabazi ! (Mode démo ata interineti).'
                : '⚠️ Ne vous approchez pas des flammes pour prendre une photo. Éloignez-vous et donnez l’alerte ! (Mode démo hors-ligne : en urgence réelle, appelez directement les secours).',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFFB71C1C)),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'MENYESHA UMURIRO' : 'SIGNALER UN INCENDIE',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFFC62828)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _place,
          decoration: InputDecoration(
            labelText: rn ? 'Ikibanza' : 'Type de lieu',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'Marché', child: Text('Marché')),
            DropdownMenuItem(value: 'Galerie commerciale', child: Text('Galerie commerciale')),
            DropdownMenuItem(value: 'Magasin / Dépôt', child: Text('Magasin / Dépôt')),
            DropdownMenuItem(value: 'Habitation / École', child: Text('Habitation / École')),
            DropdownMenuItem(value: 'Autre infrastructure', child: Text('Autre infrastructure')),
          ],
          onChanged: (v) => setState(() => _place = v ?? _place),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _observation,
          decoration: InputDecoration(
            labelText: rn ? 'Ico ubona' : 'Observation',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'Fumée', child: Text('Fumée')),
            DropdownMenuItem(value: 'Flammes', child: Text('Flammes')),
            DropdownMenuItem(value: 'Explosion', child: Text('Explosion')),
            DropdownMenuItem(value: 'Départ de feu suspect', child: Text('Départ de feu suspect')),
            DropdownMenuItem(value: 'Je ne sais pas', child: Text('Je ne sais pas')),
          ],
          onChanged: (v) => setState(() => _observation = v ?? _observation),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _locationCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri (Isoko / Agasaga)' : 'Localisation précise (marché, bloc, repère)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro vy’inyongera' : 'Détails utiles (danger, accès bloqué...)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC62828),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'RUNGIKA IMENYESHA' : 'ENVOYER L’ALERTE'),
          onPressed: () {
            final ref = 'UM-2026-00${widget.alerts.length + 1}';
            widget.onAddAlert(
              FireAlertItem(
                refId: ref,
                kind: 'INCENDIE',
                category: '$_place — $_observation',
                location: _locationCtrl.text.trim().isEmpty ? 'Bujumbura' : _locationCtrl.text.trim(),
                statusFr: 'Enregistré (démo / non transmis)',
                statusRn: 'Vyabitswe (démo)',
                note: _noteCtrl.text.trim().isEmpty ? 'Alerte incendie signalée.' : _noteCtrl.text.trim(),
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _noteCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFE8F5E9),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Imenyesha ryabitswe. Inomero : $_lastRef'
                    : 'Alerte enregistrée (mode démo hors-ligne). Réf : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class ReportRiskScreen extends StatefulWidget {
  final bool isKirundi;
  final List<FireAlertItem> alerts;
  final ValueChanged<FireAlertItem> onAddAlert;

  const ReportRiskScreen({
    super.key,
    required this.isKirundi,
    required this.alerts,
    required this.onAddAlert,
  });

  @override
  State<ReportRiskScreen> createState() => _ReportRiskScreenState();
}

class _ReportRiskScreenState extends State<ReportRiskScreen> {
  String _riskType = 'Câbles électriques endommagés';
  final _locationCtrl = TextEditingController(text: 'Marché pilote — Secteur');
  final _noteCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _locationCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'MENYESHA ICOSHOBORA GUTERA UMURIRO' : 'SIGNALER UN RISQUE D’INCENDIE',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5, color: Color(0xFF0D47A1)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _riskType,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’ikibazo' : 'Catégorie de risque',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'Câbles électriques endommagés', child: Text('Câbles électriques endommagés')),
            DropdownMenuItem(value: 'Multiprises surchargées', child: Text('Multiprises surchargées')),
            DropdownMenuItem(value: 'Produits inflammables mal stockés', child: Text('Produits inflammables mal stockés')),
            DropdownMenuItem(value: 'Extincteur absent ou défectueux', child: Text('Extincteur absent ou défectueux')),
            DropdownMenuItem(value: 'Passage de secours encombré', child: Text('Passage de secours encombré')),
            DropdownMenuItem(value: 'Sortie de secours bloquée', child: Text('Sortie de secours bloquée')),
          ],
          onChanged: (v) => setState(() => _riskType = v ?? _riskType),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _locationCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri' : 'Lieu / allée',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro' : 'Description du risque',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0D47A1),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
          ),
          icon: const Icon(Icons.add_alert),
          label: Text(rn ? 'RUNGIKA' : 'ENREGISTRER LE RISQUE'),
          onPressed: () {
            final ref = 'UM-2026-00${widget.alerts.length + 1}';
            widget.onAddAlert(
              FireAlertItem(
                refId: ref,
                kind: 'RISQUE',
                category: _riskType,
                location: _locationCtrl.text.trim().isEmpty ? 'Marché pilote' : _locationCtrl.text.trim(),
                statusFr: 'Reçu — en cours de vérification',
                statusRn: 'Vyaronsewe — biriko birasuzumwa',
                note: _noteCtrl.text.trim().isEmpty ? 'Risque signalé pour contrôle.' : _noteCtrl.text.trim(),
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _noteCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFE3F2FD),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Vyabitswe. Inomero : $_lastRef'
                    : 'Risque enregistré. Réf : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class DashboardAlertsScreen extends StatelessWidget {
  final bool isKirundi;
  final List<FireAlertItem> alerts;

  const DashboardAlertsScreen({super.key, required this.isKirundi, required this.alerts});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: alerts.length,
      itemBuilder: (context, i) {
        final a = alerts[i];
        final isFire = a.kind == 'INCENDIE';
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isFire ? const Color(0xFFC62828) : const Color(0xFF0D47A1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${a.kind} · ${a.refId}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5),
                      ),
                    ),
                    const Spacer(),
                    Text(a.date, style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(a.category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('📍 ${a.location}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(a.note, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 6),
                Text(
                  '• ${rn ? a.statusRn : a.statusFr}',
                  style: const TextStyle(fontSize: 12.5, color: Color(0xFF0D47A1), fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class PreventionAcademyScreen extends StatelessWidget {
  final bool isKirundi;
  const PreventionAcademyScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: preventionModulesList.length,
      itemBuilder: (context, i) {
        final m = preventionModulesList[i];
        final points = rn ? m.pointsRn : m.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(m.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? m.titleRn : m.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: points
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
