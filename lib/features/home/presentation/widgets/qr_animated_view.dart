import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrAnimatedView extends StatefulWidget {
  final QrImage qrImage;
  final PrettyQrDecoration decoration;
  const QrAnimatedView({
    super.key,
    required this.qrImage,
    required this.decoration,
  });

  @override
  State<QrAnimatedView> createState() => _QrAnimatedViewState();
}

class _QrAnimatedViewState extends State<QrAnimatedView> {
  late PrettyQrDecoration _previousDecoration;

  @override
  void initState() {
    super.initState();
    _previousDecoration = widget.decoration;
  }

  @override
  void didUpdateWidget(covariant QrAnimatedView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.decoration != oldWidget.decoration) {
      _previousDecoration = oldWidget.decoration;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TweenAnimationBuilder<PrettyQrDecoration>(
        tween: PrettyQrDecorationTween(
          begin: _previousDecoration,
          end: widget.decoration,
        ),
        curve: Curves.ease,
        duration: const Duration(milliseconds: 240),
        builder: (context, decoration, child) {
          return PrettyQrView(
            qrImage: widget.qrImage,
            decoration: decoration,
          );
        },
      ),
    );
  }
}
