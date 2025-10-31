import 'package:flutter/material.dart';

/// Elegant reusable circular avatar.
/// - imageUrl: alamat gambar (jika null -> tampil inisial)
/// - initials: fallback inisial (jika imageUrl null atau gagal)
/// - size: diameter avatar
/// - borderWidth / borderColor: optional border
/// - gradient: optional background gradient (dipakai ketika gambar null)
/// - elevation: bayangan
/// - statusColor & showStatus: kecil titik status di pojok kanan bawah
/// - showEditIcon: ikon pensil kecil di pojok kiri bawah
class ElegantCircleAvatar extends StatelessWidget {
  final String? imageUrl;
  final String initials;
  final double size;
  final double borderWidth;
  final Color borderColor;
  final Gradient? gradient;
  final double elevation;
  final bool showStatus;
  final Color statusColor;
  final bool showEditIcon;
  final VoidCallback? onTap;

  const ElegantCircleAvatar({
    Key? key,
    this.imageUrl,
    required this.initials,
    this.size = 72,
    this.borderWidth = 2,
    this.borderColor = Colors.white,
    this.gradient,
    this.elevation = 6,
    this.showStatus = false,
    this.statusColor = Colors.green,
    this.showEditIcon = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double badgeSize = size * 0.26;
    final double editSize = size * 0.28;

    Widget avatarContent() {
      final border = BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: elevation,
            offset: const Offset(0, 3),
          ),
        ],
        gradient: gradient ??
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blueGrey.shade700,
                Colors.blueGrey.shade400,
              ],
            ),
      );

      // If imageUrl provided, try show network image; otherwise show initials
      if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
        return Container(
          width: size,
          height: size,
          decoration: border,
          child: ClipOval(
            child: Material(
              // Material so splash shows when tapped
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                child: Image.network(
                  imageUrl!,
                  width: size,
                  height: size,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return _fallbackInitialsContainer(avatarDecoration: border);
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return _fallbackInitialsContainer(avatarDecoration: border);
                  },
                ),
              ),
            ),
          ),
        );
      }

      // No image -> initials on gradient
      return _fallbackInitialsContainer(avatarDecoration: border);
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main avatar
        avatarContent(),

        // Status badge (bottom-right)
        if (showStatus)
          Positioned(
            right: -borderWidth + (size * 0.02),
            bottom: -borderWidth + (size * 0.02),
            child: Container(
              width: badgeSize,
              height: badgeSize,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Center(
                child: Container(
                  width: badgeSize * 0.72,
                  height: badgeSize * 0.72,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),

        // Edit icon (bottom-left)
        if (showEditIcon)
          Positioned(
            left: -borderWidth + (size * 0.02),
            bottom: -borderWidth + (size * 0.02),
            child: Container(
              width: editSize,
              height: editSize,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.edit,
                  size: editSize * 0.5,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _fallbackInitialsContainer({required BoxDecoration avatarDecoration}) {
    return Container(
      width: size,
      height: size,
      decoration: avatarDecoration,
      child: ClipOval(
        child: Container(
          alignment: Alignment.center,
          // overlay gradient for depth
          child: Container(
            alignment: Alignment.center,
            child: Text(
              _shortInitials(initials),
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.36,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.25),
                    offset: Offset(0, 1),
                    blurRadius: 2,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _shortInitials(String text) {
    final parts = text.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    } else {
      final a = parts[0].isNotEmpty ? parts[0][0] : '';
      final b = parts[1].isNotEmpty ? parts[1][0] : '';
      return (a + b).toUpperCase();
    }
  }
}
