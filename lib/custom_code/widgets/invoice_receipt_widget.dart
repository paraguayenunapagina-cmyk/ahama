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
import '/custom_code/widgets/index.dart';
import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';
import 'package:intl/intl.dart';
import 'dart:math';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class InvoiceReceiptWidget extends StatefulWidget {
  final double width;
  final double height;
  final ServiciosHistorialRecord servicio;
  final String userId;
  final String idioma; // 'es' or 'en'
  final String currencySymbol;
  final String logoUrl;
  final bool darkMode;

  const InvoiceReceiptWidget({
    Key? key,
    required this.width,
    required this.height,
    required this.servicio,
    required this.userId,
    required this.idioma,
    required this.currencySymbol,
    required this.logoUrl,
    required this.darkMode,
  }) : super(key: key);

  @override
  _InvoiceReceiptWidgetState createState() => _InvoiceReceiptWidgetState();
}

class _InvoiceReceiptWidgetState extends State<InvoiceReceiptWidget> {
  bool _isGeneratingShare = false;
  bool _isGeneratingEmail = false;
  bool _isGeneratingDownload = false;

  bool get esConductor => widget.servicio.idconductor?.id == widget.userId;

  String _formatDate(DateTime dt) {
    final df = DateFormat('d MMMM, yyyy', widget.idioma);
    var text = df.format(dt);
    if (widget.idioma == 'es') {
      final parts = text.split(' ');
      parts[1] = parts[1][0].toUpperCase() + parts[1].substring(1);
      text = parts.join(' ');
    }
    return text;
  }

  String _formatTime(DateTime dt) =>
      DateFormat('hh:mm a', widget.idioma).format(dt);

  String _truncate(String s, int max) =>
      s.length > max ? '${s.substring(0, max)}...' : s;

  String _translate(String spanish, String english) =>
      widget.idioma == 'es' ? spanish : english;

  Future<void> _generateAndSharePdf() async {
    if (_isGeneratingShare) return;
    setState(() => _isGeneratingShare = true);

    try {
      final pdfBytes = await _generatePdfBytes();
      await Printing.sharePdf(
        bytes: pdfBytes,
        filename:
            'invoice_${widget.servicio.reference.id.substring(0, 10)}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              _translate('Error al generar el PDF', 'Error generating PDF')),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isGeneratingShare = false);
      }
    }
  }

  Future<void> _generateAndEmailPdf() async {
    if (_isGeneratingEmail) return;
    setState(() => _isGeneratingEmail = true);

    try {
      final pdfBytes = await _generatePdfBytes();
      await Printing.sharePdf(
        bytes: pdfBytes,
        filename:
            'invoice_${widget.servicio.reference.id.substring(0, 10)}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              _translate('Error al generar el PDF', 'Error generating PDF')),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isGeneratingEmail = false);
      }
    }
  }

  Future<void> _generateAndSavePdf() async {
    if (_isGeneratingDownload) return;
    setState(() => _isGeneratingDownload = true);

    try {
      final pdfBytes = await _generatePdfBytes();
      final invoiceId = widget.servicio.reference.id.substring(0, 10);

      if (Platform.isAndroid) {
        PermissionStatus status = await Permission.manageExternalStorage.status;

        if (!status.isGranted) {
          status = await Permission.manageExternalStorage.request();

          if (!status.isGranted) {
            if (await Permission.manageExternalStorage.isPermanentlyDenied) {
              await showDialog(
                context: context,
                builder: (context) => _buildPermissionRationaleDialog(),
              );
            }
            return;
          }
        }

        if (await Permission.manageExternalStorage.isGranted) {
          Directory downloadsDir = Directory('/storage/emulated/0/Download');

          if (!await downloadsDir.exists()) {
            await downloadsDir.create(recursive: true);
          }

          final filePath = '${downloadsDir.path}/invoice_$invoiceId.pdf';
          final file = File(filePath);
          await file.writeAsBytes(pdfBytes);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_translate(
                  '✅ PDF guardado correctamente', '✅ PDF saved successfully')),
              duration: Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green,
            ),
          );
        }
      } else if (Platform.isIOS) {
        await Printing.layoutPdf(
          onLayout: (_) => pdfBytes,
          name: 'invoice_$invoiceId.pdf',
        );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                _translate('✅ PDF listo para guardar', '✅ PDF ready to save')),
            duration: Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              _translate('❌ Error al guardar el PDF', '❌ Error saving PDF')),
          duration: Duration(seconds: 3),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isGeneratingDownload = false);
      }
    }
  }

  Widget _buildPermissionRationaleDialog() {
    return AlertDialog(
      title: Text(_translate('Permisos requeridos', 'Required permissions')),
      content: Text(_translate(
          'Para guardar el PDF, necesitamos acceso al almacenamiento. Por favor, habilita los permisos en Ajustes.',
          'To save the PDF, we need storage access. Please enable permissions in Settings.')),
      actions: [
        TextButton(
          child: Text(_translate('Cancelar', 'Cancel')),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: Text(_translate('Abrir Ajustes', 'Open Settings')),
          onPressed: () {
            Navigator.of(context).pop();
            openAppSettings();
          },
        ),
      ],
    );
  }

  Future<Uint8List> _generatePdfBytes() async {
    final dt = widget.servicio.times?.fechaAceptado ?? DateTime.now();
    final fechaText = _formatDate(dt);
    final horaText = _formatTime(dt);
    final rawID = widget.servicio.reference.id;
    final invoiceId = rawID.substring(0, min(10, rawID.length));

    final dc = widget.servicio.dataConductor;
    final conductorName = '${dc?.nombre ?? ''} ${dc?.apellido ?? ''}'.trim();
    final carDetails =
        '${dc?.marca ?? ''} ${dc?.modelo ?? ''} - ${dc?.placas ?? ''}'.trim();

    final si = widget.servicio.serviceInfo;
    final passengerName =
        '${si?.nombreUsuario ?? ''} ${si?.apellidoUsuario ?? ''}'.trim();
    final ori = si?.direccionOrigen ?? '';
    final dest = si?.direccionDestino ?? '';

    final priceValue = widget.servicio.precioBase ?? 0;
    final formattedPrice =
        NumberFormat('#,###', widget.idioma).format(priceValue);

    final pdf = pw.Document();

    pw.Widget logoWidget = pw.SizedBox.shrink();
    try {
      final imageData = await NetworkAssetBundle(Uri.parse(widget.logoUrl))
          .load(widget.logoUrl);
      logoWidget = pw.Image(
        pw.MemoryImage(imageData.buffer.asUint8List()),
        height: 24,
      );
    } catch (e) {
      print('Error loading logo: $e');
    }

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(child: logoWidget),
              pw.SizedBox(height: 32),
              pw.Center(
                child: pw.Text(
                  _translate('Recibo de pago por su servicio de transporte',
                      'Payment receipt for your transportation service'),
                  style: pw.TextStyle(
                    fontSize: 13,
                    fontWeight: pw.FontWeight.bold,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Center(
                child: pw.RichText(
                  textAlign: pw.TextAlign.center,
                  text: pw.TextSpan(
                    style: const pw.TextStyle(fontSize: 13),
                    children: [
                      pw.TextSpan(
                        text:
                            _translate('Código de factura: ', 'Invoice code: '),
                        style:
                            const pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                      pw.TextSpan(text: invoiceId),
                    ],
                  ),
                ),
              ),
              pw.SizedBox(height: 40),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.RichText(
                      text: pw.TextSpan(
                        style: const pw.TextStyle(fontSize: 14),
                        children: [
                          pw.TextSpan(
                            text: _translate('Para: ', 'To: '),
                            style: const pw.TextStyle(
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.TextSpan(
                              text:
                                  esConductor ? conductorName : passengerName),
                        ],
                      ),
                    ),
                  ),
                  pw.RichText(
                    text: pw.TextSpan(
                      style: const pw.TextStyle(fontSize: 14),
                      children: [
                        pw.TextSpan(
                          text: _translate('Fecha: ', 'Date: '),
                          style: const pw.TextStyle(
                              fontWeight: pw.FontWeight.bold),
                        ),
                        pw.TextSpan(text: fechaText),
                      ],
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 32),
              pw.RichText(
                text: pw.TextSpan(
                  style: const pw.TextStyle(fontSize: 14),
                  children: [
                    pw.TextSpan(
                      text: esConductor
                          ? _translate(
                              'Nombre del pasajero: ', 'Passenger name: ')
                          : _translate(
                              'Nombre del conductor: ', 'Driver name: '),
                      style: const pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.TextSpan(
                        text: esConductor ? passengerName : conductorName),
                  ],
                ),
              ),
              if (!esConductor) ...[
                pw.SizedBox(height: 16),
                pw.RichText(
                  text: pw.TextSpan(
                    style: const pw.TextStyle(fontSize: 14),
                    children: [
                      pw.TextSpan(
                        text:
                            _translate('Detalles del auto: ', 'Car details: '),
                        style:
                            const pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                      pw.TextSpan(text: carDetails),
                    ],
                  ),
                ),
              ],
              pw.SizedBox(height: 32),
              pw.Text(
                _translate('Dirección de origen:', 'Origin address:'),
                style: const pw.TextStyle(
                    fontSize: 14, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                _truncate(ori, 45),
                style: const pw.TextStyle(fontSize: 14),
              ),
              pw.SizedBox(height: 8),
              pw.Text(
                _translate('Dirección de destino:', 'Destination address:'),
                style: const pw.TextStyle(
                    fontSize: 14, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                _truncate(dest, 45),
                style: const pw.TextStyle(fontSize: 14),
              ),
              pw.SizedBox(height: 8),
              pw.RichText(
                text: pw.TextSpan(
                  style: const pw.TextStyle(fontSize: 14),
                  children: [
                    pw.TextSpan(
                      text: _translate(
                          'Hora de inicio del viaje: ', 'Ride Start Time: '),
                      style: const pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.TextSpan(text: horaText),
                  ],
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Divider(thickness: 1),
              pw.SizedBox(height: 16),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    _translate('Descripción', 'Description'),
                    style: pw.TextStyle(fontSize: 14),
                  ),
                  pw.Text(
                    esConductor
                        ? _translate('Ganancias del viaje', 'Trip earnings')
                        : _translate('Pago por viaje', 'Trip payment'),
                    style: pw.TextStyle(fontSize: 14),
                  ),
                ],
              ),
              pw.SizedBox(height: 12),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    _translate('Tarifa del viaje', 'Trip fare'),
                    style: pw.TextStyle(
                        fontSize: 14, fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text(
                    '${widget.currencySymbol}$formattedPrice',
                    style: const pw.TextStyle(
                        fontSize: 14, fontWeight: pw.FontWeight.bold),
                  ),
                ],
              ),
              pw.SizedBox(height: 24),
              pw.Divider(thickness: 1),
              pw.SizedBox(height: 16),
              pw.Text(
                _translate('Visite el viaje para más información',
                    'Visit the trip for more information'),
                style: const pw.TextStyle(fontSize: 14),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                _translate('Esta no es una factura de impuestos',
                    'This is not a tax invoice'),
                style: const pw.TextStyle(fontSize: 14),
              ),
            ],
          );
        },
      ),
    );

    return await pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    final dt = widget.servicio.times?.fechaAceptado ?? DateTime.now();
    final fechaText = _formatDate(dt);
    final horaText = _formatTime(dt);
    final rawID = widget.servicio.reference.id;
    final invoiceId = rawID.substring(0, min(10, rawID.length));

    final dc = widget.servicio.dataConductor;
    final conductorName = '${dc?.nombre ?? ''} ${dc?.apellido ?? ''}'.trim();
    final carDetails =
        '${dc?.marca ?? ''} ${dc?.modelo ?? ''} - ${dc?.placas ?? ''}'.trim();

    final si = widget.servicio.serviceInfo;
    final passengerName =
        '${si?.nombreUsuario ?? ''} ${si?.apellidoUsuario ?? ''}'.trim();
    final ori = si?.direccionOrigen ?? '';
    final dest = si?.direccionDestino ?? '';

    final priceValue = widget.servicio.precioBase ?? 0;
    final formattedPrice =
        NumberFormat('#,###', widget.idioma).format(priceValue);

    // Updated color scheme with darker background (#141414) and buttons (#262626)
    final backgroundColor = widget.darkMode ? Color(0xFF141414) : Colors.white;
    final textColor = widget.darkMode ? Color(0xFFFFFFFF) : Colors.black;
    final secondaryTextColor =
        widget.darkMode ? Color(0xFFC1C1C1) : Colors.black;
    final dividerColor =
        widget.darkMode ? Color(0xFF515C6D) : Color(0xFFF4F4F4);
    final buttonColor = widget.darkMode
        ? Color(0xFF262626)
        : Color(0xFFF4F4F4); // Updated to #262626
    final buttonIconColor =
        widget.darkMode ? Color(0xFFFFFFFF) : Color(0xFF57636C);
    final buttonTextColor =
        widget.darkMode ? Color(0xFFFFFFFF) : Color(0xFF57636C);
    final cardColor = widget.darkMode ? Color(0xFF2E3B4E) : Colors.white;

    return Container(
      color: backgroundColor,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 64, 24, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.network(
                          widget.logoUrl,
                          height: 24,
                          errorBuilder: (_, __, ___) => SizedBox.shrink(),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: Text(
                          _translate(
                              'Recibo de pago por su servicio de transporte',
                              'Payment receipt for your transportation service'),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(fontSize: 13, color: textColor),
                            children: [
                              TextSpan(
                                text: _translate(
                                    'Código de factura: ', 'Invoice code: '),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              TextSpan(text: invoiceId),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style:
                                    TextStyle(fontSize: 14, color: textColor),
                                children: [
                                  TextSpan(
                                    text: _translate('Para: ', 'To: '),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  TextSpan(
                                      text: esConductor
                                          ? conductorName
                                          : passengerName),
                                ],
                              ),
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(fontSize: 14, color: textColor),
                              children: [
                                TextSpan(
                                  text: _translate('Fecha: ', 'Date: '),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: fechaText),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(fontSize: 14, color: textColor),
                          children: [
                            TextSpan(
                              text: esConductor
                                  ? _translate('Nombre del pasajero: ',
                                      'Passenger name: ')
                                  : _translate('Nombre del conductor: ',
                                      'Driver name: '),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                                text: esConductor
                                    ? passengerName
                                    : conductorName),
                          ],
                        ),
                      ),
                      if (!esConductor) ...[
                        const SizedBox(height: 16),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(fontSize: 14, color: textColor),
                            children: [
                              TextSpan(
                                text: _translate(
                                    'Detalles del auto: ', 'Car details: '),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              TextSpan(text: carDetails),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      Text(
                        _translate('Dirección de origen:', 'Origin address:'),
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _truncate(ori, 45),
                        style: TextStyle(fontSize: 14, color: textColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _translate(
                            'Dirección de destino:', 'Destination address:'),
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: textColor),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _truncate(dest, 45),
                        style: TextStyle(fontSize: 14, color: textColor),
                      ),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(fontSize: 14, color: textColor),
                          children: [
                            TextSpan(
                              text: _translate('Hora de inicio del viaje: ',
                                  'Ride Start Time: '),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: horaText),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Divider(
                        color: dividerColor,
                        thickness: 1,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _translate('Descripción', 'Description'),
                            style: TextStyle(fontSize: 14, color: textColor),
                          ),
                          Text(
                            esConductor
                                ? _translate(
                                    'Ganancias del viaje', 'Trip earnings')
                                : _translate('Pago por viaje', 'Trip payment'),
                            style: TextStyle(fontSize: 14, color: textColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _translate('Tarifa del viaje', 'Trip fare'),
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: textColor),
                          ),
                          Text(
                            '${widget.currencySymbol}$formattedPrice',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: textColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Divider(
                        color: dividerColor,
                        thickness: 1,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _translate('Visite el viaje para más información',
                            'Visit the trip for more information'),
                        style: TextStyle(fontSize: 14, color: textColor),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _translate('Esta no es una factura de impuestos',
                            'This is not a tax invoice'),
                        style: TextStyle(fontSize: 14, color: textColor),
                      ),
                      const SizedBox(height: 8),
                      Divider(
                        color: dividerColor,
                        thickness: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              minimum: EdgeInsets.only(bottom: 24),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildActionButton(
                      icon: Icons.share_outlined,
                      label: _translate('Compartir', 'Share'),
                      isLoading: _isGeneratingShare,
                      onPressed: _generateAndSharePdf,
                      darkMode: widget.darkMode,
                    ),
                    _buildActionButton(
                      icon: Icons.email_outlined,
                      label: _translate('Correo', 'Email'),
                      isLoading: _isGeneratingEmail,
                      onPressed: _generateAndEmailPdf,
                      darkMode: widget.darkMode,
                    ),
                    _buildActionButton(
                      icon: Icons.download_outlined,
                      label: _translate('Descargar', 'Download'),
                      isLoading: _isGeneratingDownload,
                      onPressed: _generateAndSavePdf,
                      darkMode: widget.darkMode,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required bool isLoading,
    required VoidCallback onPressed,
    required bool darkMode,
  }) {
    final buttonColor =
        darkMode ? Color(0xFF262626) : Color(0xFFF4F4F4); // Updated to #262626
    final buttonIconColor = darkMode ? Color(0xFFFFFFFF) : Color(0xFF57636C);
    final buttonTextColor = darkMode ? Color(0xFFFFFFFF) : Color(0xFF57636C);

    return Column(
      children: [
        Material(
          color: buttonColor,
          shape: CircleBorder(),
          child: InkWell(
            customBorder: CircleBorder(),
            splashColor: Colors.black.withOpacity(0.2),
            highlightColor: Colors.black.withOpacity(0.1),
            onTap: isLoading ? null : onPressed,
            child: SizedBox(
              width: 48,
              height: 48,
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(buttonIconColor),
                        ),
                      )
                    : Icon(icon, color: buttonIconColor),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: buttonTextColor),
        ),
      ],
    );
  }
}
