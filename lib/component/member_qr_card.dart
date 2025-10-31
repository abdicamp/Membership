import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class MemberQRCard extends StatelessWidget {
  final String memberName;
  final String memberId;
  final String qrData;

  const MemberQRCard({
    super.key,
    required this.memberName,
    required this.memberId,
    required this.qrData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white, // ganti dari gradient ke putih bersih
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Nama Member
          Text(
            memberName,
            style: TextStyle(
              color: Colors.blueGrey.shade800,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),

          // ID Member
          Text(
            "ID Member: $memberId",
            style: TextStyle(
              color: Colors.blueGrey.shade500,
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 25),

          // QR Code besar di tengah
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFB2FEFA), Color(0xFF0ED2F7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: QrImageView(
              data: qrData,
              version: QrVersions.auto,
              size: 200,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 25),

          // Keterangan bawah QR
          Text(
            "Tunjukkan QR ini saat bertransaksi",
            style: TextStyle(
              color: Colors.blueGrey.shade400,
              fontSize: 13,
              fontFamily: 'Poppins',
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
