import 'package:flutter/material.dart';

import '../models/destination.dart';

class ReservationPage extends StatefulWidget {
  const ReservationPage({super.key, required this.destination});

  final Destination destination;

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _periodController = TextEditingController();

  int? _travelers = 2;
  DateTimeRange? _selectedPeriod;
  bool _confirmed = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _periodController.dispose();
    super.dispose();
  }

  Future<void> _choosePeriod() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final selected = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: DateTime(today.year + 2, 12, 31),
      initialDateRange: _selectedPeriod,
      helpText: 'Selecione o período da viagem',
      cancelText: 'Cancelar',
      confirmText: 'Confirmar',
      saveText: 'Salvar',
      fieldStartLabelText: 'Data de ida',
      fieldEndLabelText: 'Data de volta',
      fieldStartHintText: 'DD/MM/AAAA',
      fieldEndHintText: 'DD/MM/AAAA',
      errorFormatText: 'Use o formato DD/MM/AAAA',
      errorInvalidText: 'Informe uma data válida',
      errorInvalidRangeText: 'A volta deve ser após a ida',
    );

    if (!mounted || selected == null) {
      return;
    }

    setState(() {
      _selectedPeriod = selected;
      _periodController.text =
          '${_formatDate(selected.start)} a ${_formatDate(selected.end)}';
      _confirmed = false;
    });
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Revise os campos destacados antes de continuar.'),
        ),
      );
      return;
    }

    setState(() => _confirmed = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Solicitação de reserva enviada com sucesso!'),
      ),
    );
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu nome completo.';
    }
    if (value.trim().length < 3) {
      return 'O nome deve ter pelo menos 3 caracteres.';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    final validEmail = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

    if (email.isEmpty) {
      return 'Informe seu e-mail.';
    }
    if (!validEmail.hasMatch(email)) {
      return 'Digite um e-mail válido.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Solicitar reserva')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 860;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 4,
                              child: _TripSummary(
                                destination: widget.destination,
                              ),
                            ),
                            const SizedBox(width: 28),
                            Expanded(flex: 6, child: _buildForm(context)),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _TripSummary(destination: widget.destination),
                            const SizedBox(height: 24),
                            _buildForm(context),
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: AutofillGroup(
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Dados da reserva',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Preencha seus dados. Nossa equipe entrará em contato para '
                  'confirmar disponibilidade e pagamento.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 22),
                TextFormField(
                  key: const Key('reservation-name-field'),
                  controller: _nameController,
                  autofillHints: const [AutofillHints.name],
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Nome completo',
                    hintText: 'Como devemos chamar você?',
                    prefixIcon: Icon(Icons.person_outline),
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateName,
                  onChanged: (_) {
                    if (_confirmed) {
                      setState(() => _confirmed = false);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const Key('reservation-email-field'),
                  controller: _emailController,
                  autofillHints: const [AutofillHints.email],
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    hintText: 'voce@exemplo.com',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateEmail,
                  onChanged: (_) {
                    if (_confirmed) {
                      setState(() => _confirmed = false);
                    }
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  key: const Key('reservation-travelers-field'),
                  initialValue: _travelers,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Número de viajantes',
                    prefixIcon: Icon(Icons.group_outlined),
                    border: OutlineInputBorder(),
                  ),
                  items: List<DropdownMenuItem<int>>.generate(8, (index) {
                    final count = index + 1;
                    return DropdownMenuItem<int>(
                      value: count,
                      child: Text(
                        count == 1 ? '1 viajante' : '$count viajantes',
                      ),
                    );
                  }),
                  onChanged: (value) {
                    setState(() {
                      _travelers = value;
                      _confirmed = false;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Selecione o número de viajantes.' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  key: const Key('reservation-period-field'),
                  controller: _periodController,
                  readOnly: true,
                  onTap: _choosePeriod,
                  decoration: InputDecoration(
                    labelText: 'Data / período desejado',
                    hintText: 'Selecione as datas da viagem',
                    prefixIcon: const Icon(Icons.date_range_outlined),
                    suffixIcon: IconButton(
                      onPressed: _choosePeriod,
                      tooltip: 'Abrir calendário',
                      icon: const Icon(Icons.calendar_month_outlined),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) => _selectedPeriod == null
                      ? 'Selecione o período da viagem.'
                      : null,
                ),
                if (_travelers != null) ...[
                  const SizedBox(height: 18),
                  _PriceEstimate(
                    travelers: _travelers!,
                    unitPrice: widget.destination.price,
                  ),
                ],
                const SizedBox(height: 22),
                FilledButton.icon(
                  key: const Key('reservation-submit-button'),
                  onPressed: _submit,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Confirmar solicitação'),
                  ),
                ),
                if (_confirmed) ...[
                  const SizedBox(height: 18),
                  Semantics(
                    liveRegion: true,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.mark_email_read_outlined,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Tudo certo, ${_nameController.text.trim()}! '
                              'Enviamos sua solicitação para nossa equipe. '
                              'A confirmação será feita pelo e-mail informado.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TripSummary extends StatelessWidget {
  const _TripSummary({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.asset(
              destination.imageAsset,
              fit: BoxFit.cover,
              semanticLabel: 'Vista de ${destination.name}',
              errorBuilder: (context, error, stackTrace) => ColoredBox(
                color: theme.colorScheme.surfaceContainerHighest,
                child: const Center(
                  child: Icon(Icons.landscape_outlined, size: 48),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sua escolha',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  destination.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                _SummaryRow(
                  icon: Icons.location_on_outlined,
                  text: destination.location,
                ),
                const SizedBox(height: 9),
                _SummaryRow(
                  icon: Icons.schedule_outlined,
                  text: destination.duration,
                ),
                const SizedBox(height: 9),
                _SummaryRow(
                  icon: Icons.payments_outlined,
                  text: '${_formatCurrency(destination.price)} por pessoa',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }
}

class _PriceEstimate extends StatelessWidget {
  const _PriceEstimate({required this.travelers, required this.unitPrice});

  final int travelers;
  final double unitPrice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = unitPrice * travelers;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.calculate_outlined),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Estimativa para o grupo'),
                Text(
                  _formatCurrency(total),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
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
