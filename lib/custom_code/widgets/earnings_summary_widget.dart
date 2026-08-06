// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/backend/schema/servicios_historial_record.dart';
import '/backend/schema/structs/times_struct.dart';
import 'package:intl/intl.dart';

class EarningsSummaryWidget extends StatefulWidget {
  final double width;
  final double height;
  final List<ServiciosHistorialRecord> viajes;
  final String languageCode; // "es" o "en"
  final String currencySymbol; // e.g. "$" o "MX$"
  final bool darkMode; // Modo oscuro: true|false
  final VoidCallback onHistoryTap;
  final VoidCallback onBackTap;

  const EarningsSummaryWidget({
    Key? key,
    required this.width,
    required this.height,
    required this.viajes,
    required this.languageCode,
    required this.currencySymbol,
    required this.darkMode,
    required this.onHistoryTap,
    required this.onBackTap,
  }) : super(key: key);

  @override
  _EarningsSummaryWidgetState createState() => _EarningsSummaryWidgetState();
}

class _EarningsSummaryWidgetState extends State<EarningsSummaryWidget> {
  int _sel = 0; // 0=Día,1=Semana,2=Mes,3=Año
  late DateTime _now;

  bool get _es => widget.languageCode == 'es';
  String get _loc => _es ? 'es' : 'en';

  late final NumberFormat _intFmt = NumberFormat('#,###', _loc);
  late final NumberFormat _kmFmt = NumberFormat('#,###.#', _loc);

  final _optsEs = ['Día', 'Semana', 'Mes', 'Año'];
  final _optsEn = ['Day', 'Week', 'Month', 'Year'];
  final _metEs = ['Solicitudes', 'Km', 'Por km'];
  final _metEn = ['Requests', 'Km', 'Per km'];

  final _recEs = 'Recibido';
  final _recEn = 'Received';
  final _fareEs = 'Solo tarifas';
  final _fareEn = 'Only fares';
  final _payEs = 'Pagado';
  final _payEn = 'Paid';
  final _comEs = 'Pagos comisiones';
  final _comEn = 'Commission payments';
  final _histButEs = 'Ir al historial de viajes';
  final _histButEn = 'Go to trip history';
  final _netEs = 'Ingresos netos';
  final _netEn = 'Net earnings';
  final _headerEs = 'Mis ingresos';
  final _headerEn = 'My earnings';

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
  }

  List<ServiciosHistorialRecord> get _flt {
    return widget.viajes.where((r) {
      if (r.estado != 'Finalizado') return false;
      final dt = r.times?.fechaConcluido;
      if (dt == null) return false;
      switch (_sel) {
        case 0:
          return dt.year == _now.year &&
              dt.month == _now.month &&
              dt.day == _now.day;
        case 1:
          return dt.isAfter(_now.subtract(Duration(days: 7)));
        case 2:
          return dt.year == _now.year && dt.month == _now.month;
        case 3:
          return dt.year == _now.year;
        default:
          return false;
      }
    }).toList();
  }

  double get _total => _flt.fold(0.0, (s, r) => s + (r.precioBase ?? 0));

  double get _km {
    var sum = 0.0;
    for (var r in _flt) {
      final raw = (r.distancia ?? '').toLowerCase();
      final num = double.tryParse(raw.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
      sum += raw.contains('km') ? num : num / 1000;
    }
    return sum;
  }

  double get _perKm => _km > 0 ? _total / _km : 0;
  double get _comTot => _flt.fold(0.0, (s, r) {
        final pct = (r.porcentajeComision ?? 0) / 100;
        return s + (r.precioBase ?? 0) * pct;
      });
  double get _net => _total - _comTot;

  String get _lblPeriod {
    if (_sel == 0)
      return _es
          ? DateFormat('d MMMM yyyy', 'es').format(_now)
          : DateFormat('MMMM d, yyyy', 'en').format(_now);
    if (_sel == 1) return _es ? 'Última semana' : 'Last week';
    if (_sel == 2)
      return _es
          ? '${DateFormat.MMMM('es').format(_now)} de ${_now.year}'
          : '${DateFormat.MMMM('en').format(_now)} ${_now.year}';
    return '${_now.year}';
  }

  String fmtCurr(double v) =>
      widget.currencySymbol + _intFmt.format(v.round()).replaceAll(',', '.');
  String fmtKm(double v) => _kmFmt.format(v).replaceAll(',', '.');

  void _next() => setState(() => _sel = (_sel + 1) % 4);
  void _prev() => setState(() => _sel = (_sel - 1 + 4) % 4);

  @override
  Widget build(BuildContext context) {
    // Colores modo oscuro concreto
    final bgColor = widget.darkMode ? const Color(0xFF141414) : Colors.white;
    final selectedBtnColor =
        widget.darkMode ? const Color(0xFF000000) : const Color(0xFF2D2E36);
    final unselectedBtnColor =
        widget.darkMode ? const Color(0xFF262626) : const Color(0xFFF0F0F0);
    final separatorColor =
        widget.darkMode ? const Color(0xFF373737) : const Color(0xFFF8F8F8);
    final headerTextColor =
        widget.darkMode ? const Color(0xFFFFFFFF) : const Color(0xFF2D2E36);
    final metricLabelTextColor =
        widget.darkMode ? const Color(0xFFCCCCCC) : const Color(0xFFAAAAAA);
    final metricValueTextColor =
        widget.darkMode ? const Color(0xFFFFFFFF) : const Color(0xFF555555);
    final sectionLabelColor =
        widget.darkMode ? const Color(0xFFFFFFFF) : const Color(0xFF555555);
    final sectionValueGray =
        widget.darkMode ? const Color(0xFFCCCCCC) : const Color(0xFF555555);
    final historyColor =
        widget.darkMode ? const Color(0xFFFFFFFF) : const Color(0xFF555555);

    final opts = _es ? _optsEs : _optsEn;
    final mets = _es ? _metEs : _metEn;
    final rT = _es ? _recEs : _recEn;
    final fL = _es ? _fareEs : _fareEn;
    final pT = _es ? _payEs : _payEn;
    final cL = _es ? _comEs : _comEn;
    final hB = _es ? _histButEs : _histButEn;
    final nL = _es ? _netEs : _netEn;
    final hdr = _es ? _headerEs : _headerEn;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Container(
        color: bgColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Encabezado con botón de regreso
            Row(
              children: [
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: widget.onBackTap,
                    borderRadius: BorderRadius.circular(20),
                    splashColor: selectedBtnColor.withOpacity(0.2),
                    child: Container(
                      decoration: BoxDecoration(
                        color: unselectedBtnColor,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.chevron_left,
                        size: 24,
                        color: historyColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  hdr,
                  style: TextStyle(
                    color: headerTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Botones de periodo
            Row(
              children: List.generate(4, (i) {
                final sel = i == _sel;
                return Expanded(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => setState(() => _sel = i),
                      borderRadius: BorderRadius.circular(20),
                      splashColor: sel
                          ? selectedBtnColor.withOpacity(0.2)
                          : unselectedBtnColor.withOpacity(0.1),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: sel ? selectedBtnColor : unselectedBtnColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            opts[i],
                            style: TextStyle(
                              color: sel
                                  ? const Color(0xFFFFFFFF)
                                  : headerTextColor,
                              fontWeight:
                                  sel ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            // Label del periodo
            Text(
              _lblPeriod,
              textAlign: TextAlign.center,
              style: TextStyle(color: metricLabelTextColor, fontSize: 14),
            ),

            const SizedBox(height: 12),

            // Área animada del precio con flechas
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_ios,
                      size: 16, color: metricLabelTextColor),
                  onPressed: _prev,
                ),
                const SizedBox(width: 24),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: Text(
                    fmtCurr(_net),
                    key: ValueKey(_net),
                    style: TextStyle(
                      color: metricValueTextColor,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                IconButton(
                  icon: Icon(Icons.arrow_forward_ios,
                      size: 16, color: metricLabelTextColor),
                  onPressed: _next,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Label "Ingresos netos"
            Text(
              nL,
              textAlign: TextAlign.center,
              style: TextStyle(color: metricLabelTextColor, fontSize: 14),
            ),

            const SizedBox(height: 16),

            // Métricas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MetricItem('${_flt.length}', metricValueTextColor, mets[0],
                    metricLabelTextColor),
                _MetricItem(fmtKm(_km), metricValueTextColor, mets[1],
                    metricLabelTextColor),
                _MetricItem(fmtCurr(_perKm), metricValueTextColor, mets[2],
                    metricLabelTextColor),
              ],
            ),

            const SizedBox(height: 24),

            // Separador más grueso
            Divider(color: separatorColor, thickness: 4),

            const SizedBox(height: 16),

            // Sección "Recibido"
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                rT,
                style: TextStyle(
                    color: sectionLabelColor, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(fL, style: TextStyle(color: sectionValueGray)),
                Text(
                  fmtCurr(_total),
                  style: TextStyle(
                      color: sectionValueGray, fontWeight: FontWeight.w500),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Sección "Pagado / Comisiones"
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                pT,
                style: TextStyle(
                    color: sectionLabelColor, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(cL, style: TextStyle(color: sectionValueGray)),
                Text(
                  fmtCurr(_comTot),
                  style: TextStyle(
                      color: sectionValueGray, fontWeight: FontWeight.w500),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Botón historial con ripple
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(4),
                splashColor: selectedBtnColor.withOpacity(0.2),
                onTap: widget.onHistoryTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Icon(Icons.history, size: 20, color: historyColor),
                      const SizedBox(width: 8),
                      Text(hB, style: TextStyle(color: historyColor)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  final String label;
  final Color labelColor;
  final String sub;
  final Color subColor;

  const _MetricItem(this.label, this.labelColor, this.sub, this.subColor);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 18, color: labelColor)),
        const SizedBox(height: 4),
        Text(sub, style: TextStyle(fontSize: 14, color: subColor)),
      ],
    );
  }
}
