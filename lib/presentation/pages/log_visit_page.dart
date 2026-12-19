import 'package:auto_route/auto_route.dart';
// reactive_forms 18.x uses Flutter's legacy material InputDecoration/TextField.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as fm;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../../core/validators/visit_validators.dart';
import '../../domain/enums/visit_outcome.dart';
import '../providers/visit_provider.dart';
import '../widgets/outcome_chip_selector.dart';

/// Form screen built with `reactive_forms` for logging a retail shop visit.
@RoutePage()
class LogVisitPage extends StatefulWidget {
  const LogVisitPage({super.key});

  @override
  State<LogVisitPage> createState() => _LogVisitPageState();
}

class _LogVisitPageState extends State<LogVisitPage> {
  static const _shopNameControl = 'shopName';
  static const _outcomeControl = 'outcome';
  static const _noteControl = 'note';

  late final FormGroup _form = FormGroup({
    _shopNameControl: FormControl<String>(
      value: '',
      validators: [
        VisitValidators.nonBlank,
        Validators.maxLength(80),
      ],
    ),
    _outcomeControl: FormControl<VisitOutcome>(
      value: VisitOutcome.orderPlaced,
      validators: [Validators.required],
    ),
    _noteControl: FormControl<String>(
      value: '',
      validators: [Validators.maxLength(300)],
    ),
  });

  bool _submitting = false;

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  /// Matches [AppTheme.lightTheme]'s input styling for `reactive_forms` fields.
  fm.InputDecoration _fieldDecoration({
    String? labelText,
    String? hintText,
    Widget? prefixIcon,
    bool alignLabelWithHint = false,
    String? counterText,
  }) {
    const borderColor = Color(0xFFE2E8F0);
    const primaryColor = Color(0xFF1D4ED8);
    const errorColor = Color(0xFFDC2626);

    fm.OutlineInputBorder outline(Color color, [double width = 1]) =>
        fm.OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: width),
        );

    return fm.InputDecoration(
      labelText: labelText,
      hintText: hintText,
      prefixIcon: prefixIcon,
      alignLabelWithHint: alignLabelWithHint,
      counterText: counterText,
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: outline(borderColor),
      enabledBorder: outline(borderColor),
      focusedBorder: outline(primaryColor, 1.5),
      errorBorder: outline(errorColor),
      focusedErrorBorder: outline(errorColor, 1.5),
    );
  }

  void _onSave() {
    if (_submitting) return;
    _form.markAllAsTouched();
    if (_form.invalid) return;

    setState(() => _submitting = true);

    final provider = context.read<VisitProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final isOnline = provider.isOnline;

    final shopName = _form.control(_shopNameControl).value as String;
    final outcome = _form.control(_outcomeControl).value as VisitOutcome;
    final note = (_form.control(_noteControl).value as String?) ?? '';

    // Fire-and-forget so navigation never blocks on simulated network latency.
    // VisitProvider persists to local storage before attempting remote upload.
    provider.logVisit(
      shopName: shopName,
      outcome: outcome,
      note: note,
    );

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            isOnline
                ? 'Saved locally — syncing now...'
                : 'Saved offline — will auto-sync when online.',
          ),
          duration: const Duration(seconds: 2),
        ),
      );

    context.router.maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log Shop Visit')),
      body: Localizations.override(
        context: context,
        delegates: const [fm.DefaultMaterialLocalizations.delegate],
        child: fm.Theme(
          data: fm.ThemeData(
            useMaterial3: true,
            colorScheme: fm.ColorScheme.fromSeed(
              seedColor: const Color(0xFF1D4ED8),
            ),
          ),
          child: fm.Material(
            type: fm.MaterialType.transparency,
            child: ReactiveForm(
            formGroup: _form,
            child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Shop Details',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ReactiveTextField<String>(
                                  formControlName: _shopNameControl,
                                  textCapitalization: TextCapitalization.words,
                                  textInputAction: TextInputAction.next,
                                  maxLength: 80,
                                  decoration: _fieldDecoration(
                                    labelText: 'Shop Name *',
                                    hintText: 'e.g., Verma General Store',
                                    prefixIcon: const Icon(
                                      Icons.storefront_outlined,
                                    ),
                                    counterText: '',
                                  ),
                                  validationMessages: {
                                    VisitValidators.nonBlankKey: (_) =>
                                        'Please enter a shop name',
                                    ValidationMessage.maxLength: (_) =>
                                        'Shop name must be 80 characters or less',
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Card(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Visit Outcome',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Select the result of this shop visit.',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                SizedBox(height: 12),
                                OutcomeChipSelector(
                                  formControlName: _outcomeControl,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Notes (Optional)',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ReactiveTextField<String>(
                                  formControlName: _noteControl,
                                  maxLines: 3,
                                  maxLength: 300,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  decoration: _fieldDecoration(
                                    hintText:
                                        'Order details, stock status, or callback time...',
                                    alignLabelWithHint: true,
                                  ),
                                  validationMessages: {
                                    ValidationMessage.maxLength: (_) =>
                                        'Note must be 300 characters or less',
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                    child: ReactiveFormConsumer(
                      builder: (context, form, _) {
                        return FilledButton.icon(
                          onPressed:
                              (form.valid && !_submitting) ? _onSave : null,
                          icon: const Icon(Icons.check_rounded),
                          label: const Text('Save Visit'),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}
