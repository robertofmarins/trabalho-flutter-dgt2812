import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../models/destination.dart';
import 'reservation_page.dart';

class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pacotes de viagem')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalCards = constraints.maxWidth >= 760;
            final horizontalPadding = constraints.maxWidth >= 1200
                ? 32.0
                : 20.0;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    24,
                    horizontalPadding,
                    40,
                  ),
                  itemCount: destinations.length + 1,
                  separatorBuilder: (_, index) =>
                      SizedBox(height: index == 0 ? 24 : 18),
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return const _PackagesHeader();
                    }

                    return _PackageCard(
                      destination: destinations[index - 1],
                      horizontal: horizontalCards,
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PackagesHeader extends StatelessWidget {
  const _PackagesHeader();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      header: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Escolha sua próxima aventura',
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Roteiros selecionados com experiências autênticas, suporte e '
            'comodidade do início ao fim.',
            style: textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({required this.destination, required this.horizontal});

  final Destination destination;
  final bool horizontal;

  void _openReservation(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ReservationPage(destination: destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final image = _DestinationImage(destination: destination);
    final content = _PackageContent(
      destination: destination,
      expandButton: !horizontal,
      onReserve: () => _openReservation(context),
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: horizontal
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(width: 360, child: image),
                  Expanded(child: content),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(aspectRatio: 16 / 9, child: image),
                content,
              ],
            ),
    );
  }
}

class _DestinationImage extends StatelessWidget {
  const _DestinationImage({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      destination.imageAsset,
      fit: BoxFit.cover,
      semanticLabel: 'Vista de ${destination.name}',
      errorBuilder: (context, error, stackTrace) {
        return ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: Center(
            child: Icon(
              Icons.landscape_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        );
      },
    );
  }
}

class _PackageContent extends StatelessWidget {
  const _PackageContent({
    required this.destination,
    required this.expandButton,
    required this.onReserve,
  });

  final Destination destination;
  final bool expandButton;
  final VoidCallback onReserve;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final button = FilledButton.icon(
      onPressed: onReserve,
      icon: const Icon(Icons.event_available_outlined),
      label: const Text('Reservar agora'),
    );

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            destination.name,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 19,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  destination.location,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            destination.description,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _InfoChip(
                icon: Icons.star_rounded,
                label:
                    '${destination.rating.toStringAsFixed(1)} '
                    '(${destination.reviewCount} avaliações)',
              ),
              _InfoChip(
                icon: Icons.schedule_outlined,
                label: destination.duration,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'A partir de',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _formatCurrency(destination.price),
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            'por pessoa',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Semantics(
            button: true,
            label: 'Reservar pacote ${destination.name}',
            child: expandButton
                ? SizedBox(width: double.infinity, child: button)
                : button,
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 17, color: colors.onSecondaryContainer),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colors.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatCurrency(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final digits = parts.first;
  final groups = <String>[];

  for (var end = digits.length; end > 0; end -= 3) {
    final start = end >= 3 ? end - 3 : 0;
    groups.add(digits.substring(start, end));
  }

  return 'R\$ ${groups.reversed.join('.')},${parts.last}';
}
