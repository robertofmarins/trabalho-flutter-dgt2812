import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../widgets/travel_action_section.dart';
import 'reservation_page.dart';

class DestinationDetailPage extends StatefulWidget {
  const DestinationDetailPage({super.key, required this.destination});

  final Destination destination;

  @override
  State<DestinationDetailPage> createState() => _DestinationDetailPageState();
}

class _DestinationDetailPageState extends State<DestinationDetailPage> {
  final List<_Review> _reviews = [
    const _Review(
      author: 'Marina',
      rating: 5,
      comment: 'Roteiro muito bem organizado e atendimento cuidadoso.',
    ),
    const _Review(
      author: 'Carlos',
      rating: 5,
      comment: 'Paisagens incríveis e ótimas dicas da equipe local.',
    ),
  ];

  Future<void> _addReview() async {
    final controller = TextEditingController();
    var rating = 5;

    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Avaliar destino'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Sua nota'),
                const SizedBox(height: 8),
                Wrap(
                  children: List.generate(5, (index) {
                    final value = index + 1;
                    return IconButton(
                      tooltip: '$value estrela(s)',
                      onPressed: () => setDialogState(() => rating = value),
                      icon: Icon(
                        value <= rating ? Icons.star : Icons.star_border,
                        color: Colors.amber[700],
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 12),
                TextField(
                  key: const Key('review-comment-field'),
                  controller: controller,
                  minLines: 3,
                  maxLines: 5,
                  maxLength: 240,
                  decoration: const InputDecoration(
                    labelText: 'Comentário',
                    hintText: 'Conte como foi sua experiência',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              key: const Key('submit-review-button'),
              onPressed: () {
                if (controller.text.trim().length < 5) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Escreva um comentário com ao menos 5 caracteres.',
                      ),
                    ),
                  );
                  return;
                }
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Publicar'),
            ),
          ],
        ),
      ),
    );

    if (submitted == true && mounted) {
      setState(() {
        _reviews.insert(
          0,
          _Review(
            author: 'Você',
            rating: rating,
            comment: controller.text.trim(),
          ),
        );
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Avaliação publicada localmente.')),
      );
    }
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final destination = widget.destination;

    return Scaffold(
      appBar: AppBar(title: Text(destination.name)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              children: [
                Image.asset(
                  destination.imageAsset,
                  width: 600,
                  height: 240,
                  fit: BoxFit.cover,
                  semanticLabel: 'Vista de ${destination.name}',
                ),
                _buildTitleSection(context, destination),
                TravelActionSection(destination: destination),
                _buildTextSection(context, destination),
                _buildHighlights(context, destination),
                _buildReviews(context),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                  child: ElevatedButton.icon(
                    key: const Key('reserve-button'),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              ReservationPage(destination: destination),
                        ),
                      );
                    },
                    icon: const Icon(Icons.event_available_outlined),
                    label: const Text('Reservar este pacote'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection(BuildContext context, Destination destination) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    destination.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  destination.location,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.red[500]),
          const SizedBox(width: 4),
          Text(destination.rating.toStringAsFixed(1)),
        ],
      ),
    );
  }

  Widget _buildTextSection(BuildContext context, Destination destination) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Text(
        destination.description,
        softWrap: true,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
      ),
    );
  }

  Widget _buildHighlights(BuildContext context, Destination destination) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 4, 32, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Destaques do pacote',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          ...destination.highlights.map(
            (highlight) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(highlight)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviews(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Avaliações dos viajantes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton.icon(
                key: const Key('add-review-button'),
                onPressed: _addReview,
                icon: const Icon(Icons.rate_review_outlined),
                label: const Text('Avaliar'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ..._reviews.map(
            (review) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            review.author,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        ...List.generate(
                          5,
                          (index) => Icon(
                            index < review.rating
                                ? Icons.star
                                : Icons.star_border,
                            size: 18,
                            color: Colors.amber[700],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(review.comment),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Review {
  const _Review({
    required this.author,
    required this.rating,
    required this.comment,
  });

  final String author;
  final int rating;
  final String comment;
}
