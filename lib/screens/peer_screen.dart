import 'package:flutter/material.dart';
import '../model/hero_item.dart';
import '../data/peer_service.dart';

class PeerScreen extends StatefulWidget {
  const PeerScreen({super.key, required this.catalog});
  final List<HeroItem> catalog;
  @override
  State<PeerScreen> createState() => _PeerScreenState();
}

class _PeerScreenState extends State<PeerScreen> {
  final PeerService service = PeerService();
  final TextEditingController ip = TextEditingController();
  String? selected;
  String myIp = 'Iniciando receptor…';
  String received = 'Aún no se ha recibido ningún héroe.';
  String result = '';

  @override
  void initState() {
    super.initState();
    selected = widget.catalog.firstOrNull?.id;
    service.start((id) {
      if (mounted) setState(() => received = 'Recibido: $id');
    }).then((value) {
      if (mounted) setState(() => myIp = value);
    }).catchError((Object error) {
      if (mounted) setState(() => myIp = 'Receptor no disponible: $error');
    });
  }

  @override
  void dispose() {
    service.close();
    ip.dispose();
    super.dispose();
  }

  Future<void> send() async {
    final id = selected;
    if (id == null) return;
    setState(() => result = 'Enviando…');
    try {
      final confirmation = await service.send(ip.text, id);
      if (mounted) setState(() => result = confirmation);
    } catch (error) {
      if (mounted) setState(() => result = 'Sin confirmación: $error');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Intercambio Wi-Fi')),
    body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Conecta ambos móviles a la misma Wi-Fi. En el receptor deja abierta esta pantalla.'),
      const SizedBox(height: 12),
      SelectableText('IP de este móvil: $myIp'),
      Text(received, key: const ValueKey('received-hero')),
      const Divider(height: 32),
      TextField(controller: ip, keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'IPv4 del receptor', hintText: '192.168.1.20')),
      DropdownButton<String>(value: selected, isExpanded: true,
        items: [for (final hero in widget.catalog) DropdownMenuItem(value: hero.id, child: Text(hero.name))],
        onChanged: (value) => setState(() => selected = value ?? selected)),
      FilledButton(onPressed: selected == null ? null : send, child: const Text('Enviar héroe')),
      Text(result, key: const ValueKey('send-result')),
    ])),
  );
}
