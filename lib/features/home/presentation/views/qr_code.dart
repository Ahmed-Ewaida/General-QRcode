import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

import 'package:final_project/features/home/data/cubit/home_cubit.dart';
import 'package:final_project/features/home/presentation/widgets/qr_animated_view.dart';
import 'package:final_project/features/home/presentation/widgets/qr_settings.dart';

/// Helper function to extract decoration from HomeState.
PrettyQrDecoration _getDecorationFromState(HomeState state) {
  if (state is HomeInitial) {
    return state.qrDecoration;
  } else if (state is HomeSuccess) {
    return state.qrDecoration;
  } else if (state is HomeFailure) {
    return state.qrDecoration;
  }
  return const PrettyQrDecoration(
    shape: PrettyQrSmoothSymbol(
      color: QrSettings.kDefaultQrDecorationBrush,
    ),
    image: QrSettings.kDefaultQrDecorationImage,
    background: Colors.transparent,
    quietZone: PrettyQrQuietZone.zero,
  );
}

class QrView extends StatefulWidget {
  final String? data;

  const QrView({
    super.key,
    this.data,
  });

  @override
  State<QrView> createState() => _QrViewState();
}

class _QrViewState extends State<QrView> {
  late final QrCode _qrCode;
  late final QrImage _qrImage;

  @override
  void initState() {
    super.initState();
    final qrData = widget.data ?? '';
    _qrCode = QrCode.fromData(
      data: qrData,
      errorCorrectLevel: QrErrorCorrectLevel.H,
    );
    _qrImage = QrImage(_qrCode);

    // Initialize cubit with the QR data if not already set
    final cubit = context.read<HomeCubit>();
    final currentState = cubit.state;
    if (currentState is HomeInitial && currentState.qrData.isEmpty) {
      cubit.setQrData(qrData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final decoration = _getDecorationFromState(state);

        return Scaffold(
          body: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1024),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final safePadding = MediaQuery.of(context).padding;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (constraints.maxWidth >= 720)
                        Flexible(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: safePadding.left + 24,
                              right: safePadding.right + 24,
                              bottom: 24,
                            ),
                            child: QrAnimatedView(
                              qrImage: _qrImage,
                              decoration: decoration,
                            ),
                          ),
                        ),
                      Flexible(
                        flex: 2,
                        child: Column(
                          children: [
                            if (constraints.maxWidth < 720)
                              Padding(
                                padding: safePadding.copyWith(top: 0, bottom: 0),
                                child: QrAnimatedView(
                                  qrImage: _qrImage,
                                  decoration: decoration,
                                ),
                              ),
                            Expanded(
                              child: SingleChildScrollView(
                                padding: safePadding.copyWith(top: 0),
                                child: QrSettings(
                                  decoration: decoration,
                                  onChanged: (value) {
                                    context.read<HomeCubit>().updateQrDecoration(value);
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
