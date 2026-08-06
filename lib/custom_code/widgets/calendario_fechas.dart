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

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import '/flutter_flow/custom_functions.dart';

class CalendarioFechas extends StatefulWidget {
  const CalendarioFechas({
    super.key,
    this.width,
    this.height,
    this.initialCheckIn,
    this.initialCheckOut,
    required this.callBackAction,
  });

  final double? width;
  final double? height;
  final DateTime? initialCheckIn;
  final DateTime? initialCheckOut;
  final Future Function(DateTime checkIn, DateTime checkOut) callBackAction;

  @override
  State<CalendarioFechas> createState() => _CalendarioFechasState();
}

class _CalendarioFechasState extends State<CalendarioFechas> {
  List<DateTime?> _dates = [];

  @override
  void initState() {
    super.initState();
    _actualizarFechasDesdeIniciales();
  }

  @override
  void didUpdateWidget(covariant CalendarioFechas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCheckIn != oldWidget.initialCheckIn ||
        widget.initialCheckOut != oldWidget.initialCheckOut) {
      _actualizarFechasDesdeIniciales();
    }
  }

  void _actualizarFechasDesdeIniciales() {
    if (widget.initialCheckIn != null && widget.initialCheckOut != null) {
      setState(() {
        _dates = [widget.initialCheckIn, widget.initialCheckOut];
      });
    } else {
      setState(() {
        _dates = [];
      });
    }
  }

  void _handleDateSelection(List<DateTime?> dates) {
    setState(() => _dates = dates);

    if (_dates.length >= 2 && _dates[0] != null && _dates[1] != null) {
      final checkIn = DateTime(
        _dates[0]!.year,
        _dates[0]!.month,
        _dates[0]!.day,
        0,
        0,
        0,
      );

      final checkOut = DateTime(
        _dates[1]!.year,
        _dates[1]!.month,
        _dates[1]!.day,
        23,
        59,
        59,
      );

      FFAppState().FiltroFechaInicio = checkIn;
      FFAppState().FiltroFechaFin = checkOut;

      widget.callBackAction(checkIn, checkOut);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {}); // 🔁 Rebuild para mostrar botón u otros cambios
    });
  }

  String _monthName(int month) {
    const months = [
      '',
      'enero',
      'febrero',
      'marzo',
      'abril',
      'mayo',
      'junio',
      'julio',
      'agosto',
      'septiembre',
      'octubre',
      'noviembre',
      'diciembre'
    ];
    return months[month];
  }

  String _formatDateFull(DateTime date) {
    return "${date.day} ${_monthName(date.month)} del ${date.year}";
  }

  String _formatDateSolo(DateTime date) {
    return "${date.day} ${_monthName(date.month)} del ${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    final fechaInicio = _dates.isNotEmpty ? _dates[0] : null;
    final fechaFin = _dates.length > 1 ? _dates[1] : null;
    final fechasIguales = fechaInicio != null &&
        fechaFin != null &&
        fechaInicio.year == fechaFin.year &&
        fechaInicio.month == fechaFin.month &&
        fechaInicio.day == fechaFin.day;

    final bool haySeleccion = fechaInicio != null;

    return Container(
      width: widget.width,
      height: widget.height,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            haySeleccion ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          CalendarDatePicker2(
            config: CalendarDatePicker2Config(
              calendarType: CalendarDatePicker2Type.range,
              selectedDayHighlightColor: Colors.blue,
              rangeBidirectional: true,
              weekdayLabelTextStyle: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
              currentDate: DateTime.now(),
            ),
            value: _dates,
            onValueChanged: _handleDateSelection,
          ),
          const SizedBox(height: 12),
          const Text(
            "Selecciona la misma fecha para ver todo lo de un solo día",
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          if (fechaInicio != null && (fechaFin == null || fechasIguales))
            _FechaBox(
              icon: Icons.calendar_today_outlined,
              text: _formatDateSolo(fechaInicio),
            ),
          if (fechaInicio != null && fechaFin != null && !fechasIguales) ...[
            _FechaBox(
              icon: Icons.calendar_today_outlined,
              text: "Desde ${_formatDateFull(fechaInicio)}",
            ),
            const SizedBox(height: 12),
            _FechaBox(
              icon: Icons.calendar_today_outlined,
              text: "Hasta ${_formatDateFull(fechaFin)}",
            ),
          ],
        ],
      ),
    );
  }
}

class _FechaBox extends StatelessWidget {
  const _FechaBox({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[600], size: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 15,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
