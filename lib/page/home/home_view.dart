import 'package:berkah_jaya/component/circle_avatar.dart';
import 'package:berkah_jaya/component/member_qr_card.dart';
import 'package:flutter/material.dart';

import '../../component/curve_header.dart';
import '../../component/header_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Column(
          children: [
            Expanded(
              flex: 2,
              child: CurvedHeader(),
            ),
            Expanded(
              flex: 5,
              child: Container(
                color: Colors.white,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
          child: Column(
            children: [
              // Versi kecil
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ElegantCircleAvatar(
                        imageUrl: "https://picsum.photos/200",
                        initials: 'Abdi Camp',
                        size: 56,
                        borderWidth: 2,
                        borderColor: Colors.white,
                        gradient: LinearGradient(
                          colors: [Colors.deepPurple, Colors.pinkAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        showStatus: true,
                        statusColor: Colors.blue,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, Abdi !',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey.shade800,
                              fontFamily: 'Poppins',
                              letterSpacing: 1.2,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: Offset(1, 1),
                                  blurRadius: 2,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'ID : 00122459',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.blueGrey.shade800,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(50),
                    onTap: () {
                      // Aksi logout di sini
                    },
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF00C6FF),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 0, 153, 195).withOpacity(0.5),
                            blurRadius: 12,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.power_settings_new_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              PointInfoCard(
                point: '2,450',
                level: 'Gold Member',
                nextReward: 'Voucher Rp50.000',
                onTap: () {
                  // Misal ke halaman detail poin
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Menuju detail poin...')),
                  );
                },
              ),
              SizedBox(
                height: 20,
              ),
              MemberQRCard(
                memberName: 'Abdi Camp',
                memberId: 'MBR-000245',
                qrData: 'https://member.berkahjaya.com/MBR-000245',
              ),
            ],
          ),
        ),
      ],
    ));
  }
}
