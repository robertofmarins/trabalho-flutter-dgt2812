import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/destination.dart';

class TravelActionSection extends StatelessWidget {
  const TravelActionSection({super.key, required this.destination});

  final Destination destination;

  Future<void> _copyAndNotify(
    BuildContext context,
    String value,
    String message,
  ) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _showCallOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Fale com a Explore Mundo',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const SelectableText(
                '(11) 4000-2026',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  _copyAndNotify(
                    context,
                    '(11) 4000-2026',
                    'Telefone copiado para a área de transferência.',
                  );
                },
                icon: const Icon(Icons.content_copy_outlined),
                label: const Text('Copiar telefone'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRoute(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.near_me_outlined),
        title: Text('Rota para ${destination.name}'),
        content: Text(
          '${destination.location}\n\nA localização será copiada para você '
          'consultar no aplicativo de mapas de sua preferência.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _copyAndNotify(
                context,
                destination.location,
                'Localização copiada para a área de transferência.',
              );
            },
            child: const Text('Copiar localização'),
          ),
        ],
      ),
    );
  }

  void _share(BuildContext context) {
    _copyAndNotify(
      context,
      'Conheça ${destination.name}, em ${destination.location}, com a Explore Mundo.',
      'Informações do destino copiadas para compartilhar.',
    );
  }

  Widget _buildButtonColumn(
    BuildContext context,
    Color color,
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    return Semantics(
      button: true,
      label: label,
      child: InkResponse(
        onTap: onPressed,
        radius: 38,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              Container(
                margin: const EdgeInsets.only(top: 8),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildButtonColumn(
            context,
            color,
            Icons.call_outlined,
            'LIGAR',
            () => _showCallOptions(context),
          ),
          _buildButtonColumn(
            context,
            color,
            Icons.near_me_outlined,
            'ROTA',
            () => _showRoute(context),
          ),
          _buildButtonColumn(
            context,
            color,
            Icons.share_outlined,
            'COMPARTILHAR',
            () => _share(context),
          ),
        ],
      ),
    );
  }
}
