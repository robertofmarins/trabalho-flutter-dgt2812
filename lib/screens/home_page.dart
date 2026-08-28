import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../models/destination.dart';
import '../widgets/travel_action_section.dart';
import 'about_page.dart';
import 'contact_page.dart';
import 'destination_detail_page.dart';
import 'packages_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _pageController = PageController();
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final _destinationsKey = GlobalKey();

  int _selectedDestination = 0;
  String _query = '';

  Destination get _featured => destinations[_selectedDestination];

  List<Destination> get _filteredDestinations {
    final normalizedQuery = _query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return destinations;
    return destinations.where((destination) {
      return destination.name.toLowerCase().contains(normalizedQuery) ||
          destination.location.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _openPage(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _openDestination(Destination destination) {
    _openPage(DestinationDetailPage(destination: destination));
  }

  void _scrollToDestinations() {
    final targetContext = _destinationsKey.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

  void _navigateFromDrawer(VoidCallback action) {
    Navigator.pop(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) action();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 880;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Explore Mundo',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: isWide ? _desktopNavigation() : null,
      ),
      drawer: isWide ? null : _buildDrawer(),
      body: SafeArea(
        child: ListView(
          controller: _scrollController,
          children: [
            _buildWelcomeAndSearch(),
            _buildHero(),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1040),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTitleSection(_featured),
                    TravelActionSection(destination: _featured),
                    _buildTextSection(_featured),
                    const Divider(height: 1),
                    _buildDestinationSection(),
                  ],
                ),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  List<Widget> _desktopNavigation() {
    return [
      TextButton(
        key: const Key('nav-destinations'),
        onPressed: _scrollToDestinations,
        child: const Text('Destinos'),
      ),
      TextButton(
        key: const Key('nav-packages'),
        onPressed: () => _openPage(const PackagesPage()),
        child: const Text('Pacotes de viagem'),
      ),
      TextButton(
        key: const Key('nav-contact'),
        onPressed: () => _openPage(const ContactPage()),
        child: const Text('Contato'),
      ),
      TextButton(
        key: const Key('nav-about'),
        onPressed: () => _openPage(const AboutPage()),
        child: const Text('Sobre nós'),
      ),
      const SizedBox(width: 12),
    ];
  }

  Widget _buildDrawer() {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.travel_explore_rounded, size: 40),
                  SizedBox(height: 10),
                  Text(
                    'Explore Mundo',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            ListTile(
              key: const Key('nav-destinations'),
              leading: const Icon(Icons.place_outlined),
              title: const Text('Destinos'),
              onTap: () => _navigateFromDrawer(_scrollToDestinations),
            ),
            ListTile(
              key: const Key('nav-packages'),
              leading: const Icon(Icons.luggage_outlined),
              title: const Text('Pacotes de viagem'),
              onTap: () =>
                  _navigateFromDrawer(() => _openPage(const PackagesPage())),
            ),
            ListTile(
              key: const Key('nav-contact'),
              leading: const Icon(Icons.support_agent_outlined),
              title: const Text('Contato'),
              onTap: () =>
                  _navigateFromDrawer(() => _openPage(const ContactPage())),
            ),
            ListTile(
              key: const Key('nav-about'),
              leading: const Icon(Icons.info_outline),
              title: const Text('Sobre nós'),
              onTap: () =>
                  _navigateFromDrawer(() => _openPage(const AboutPage())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeAndSearch() {
    final theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1040),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sua próxima história começa aqui',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Explore destinos, compare pacotes e planeje sua viagem com segurança.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                key: const Key('search-field'),
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  labelText: 'Pesquisa rápida',
                  hintText: 'Digite um destino ou localização',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Limpar pesquisa',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close),
                        ),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero() {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              SizedBox(
                height: 320,
                child: PageView.builder(
                  key: const Key('hero-page-view'),
                  controller: _pageController,
                  itemCount: destinations.length,
                  onPageChanged: (index) {
                    setState(() => _selectedDestination = index);
                  },
                  itemBuilder: (context, index) {
                    final destination = destinations[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Material(
                          color: colorScheme.surfaceContainerHighest,
                          child: InkWell(
                            key: Key('hero-destination-${destination.id}'),
                            onTap: () => _openDestination(destination),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  destination.imageAsset,
                                  fit: BoxFit.cover,
                                  semanticLabel: 'Vista de ${destination.name}',
                                ),
                                const DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Color(0xCC001D18),
                                      ],
                                      stops: [0.35, 1],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 24,
                                  right: 24,
                                  bottom: 22,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        destination.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w900,
                                            ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        destination.location,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(destinations.length, (index) {
                  final selected = index == _selectedDestination;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: selected ? 24 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: selected
                          ? colorScheme.primary
                          : colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection(Destination destination) {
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

  Widget _buildTextSection(Destination destination) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Text(
        destination.description,
        softWrap: true,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
      ),
    );
  }

  Widget _buildDestinationSection() {
    final theme = Theme.of(context);
    final filtered = _filteredDestinations;

    return Padding(
      key: _destinationsKey,
      padding: const EdgeInsets.fromLTRB(20, 34, 20, 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Destinos',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _query.isEmpty
                ? 'Escolha uma experiência e veja todos os detalhes.'
                : '${filtered.length} resultado(s) para “${_query.trim()}”.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          if (filtered.isEmpty)
            _buildEmptySearch()
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 900
                    ? 3
                    : constraints.maxWidth >= 600
                    ? 2
                    : 1;
                final spacing = 16.0;
                final width =
                    (constraints.maxWidth - (spacing * (columns - 1))) /
                    columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: filtered
                      .map(
                        (destination) => SizedBox(
                          width: width,
                          child: _DestinationCard(
                            key: Key('destination-card-${destination.id}'),
                            destination: destination,
                            onTap: () => _openDestination(destination),
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildEmptySearch() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Icon(Icons.travel_explore_outlined, size: 44),
          SizedBox(height: 10),
          Text(
            'Nenhum destino encontrado.',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text('Tente pesquisar por outro nome ou localização.'),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
        child: Text(
          'Explore Mundo • Viagens que viram histórias',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colors.onPrimaryContainer,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  const _DestinationCard({
    super.key,
    required this.destination,
    required this.onTap,
  });

  final Destination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                destination.imageAsset,
                fit: BoxFit.cover,
                semanticLabel: 'Vista de ${destination.name}',
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    destination.location,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(destination.rating.toStringAsFixed(1)),
                      const Spacer(),
                      Text(
                        _formatCurrency(destination.price),
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatCurrency(double value) {
  final digits = value.toStringAsFixed(0);
  final groups = <String>[];
  for (var end = digits.length; end > 0; end -= 3) {
    final start = end >= 3 ? end - 3 : 0;
    groups.add(digits.substring(start, end));
  }
  return 'R\$ ${groups.reversed.join('.')}';
}
