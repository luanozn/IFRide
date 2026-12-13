import 'package:flutter/material.dart';

class RequestRideBottomSheet extends StatefulWidget {
  const RequestRideBottomSheet({super.key, required this.pickupPoints});

  final List<String> pickupPoints;

  @override
  State<RequestRideBottomSheet> createState() => _RequestRideBottomSheetState();
}

class _RequestRideBottomSheetState extends State<RequestRideBottomSheet> {
  String? _selectedPoint;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final points = widget.pickupPoints.toSet().toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          12,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Escolha o ponto de embarque',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 6),
            const Text(
              'Selecione onde prefere encontrar o motorista',
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _selectedPoint,
              decoration: InputDecoration(
                labelText: 'Ponto de embarque',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              items: points
                  .map(
                    (point) => DropdownMenuItem(
                      value: point,
                      child: Text(point, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (point) => setState(() => _selectedPoint = point),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: primaryColor.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _selectedPoint == null
                    ? null
                    : () => Navigator.of(context).pop(_selectedPoint),
                child: const Text(
                  'Confirmar',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
