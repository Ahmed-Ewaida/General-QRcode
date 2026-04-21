part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {
  final String qrData;
  final PrettyQrDecoration qrDecoration;

  HomeInitial({
    this.qrData = '',
    PrettyQrDecoration? qrDecoration,
  }) : qrDecoration = qrDecoration ??
            const PrettyQrDecoration(
              shape: PrettyQrSmoothSymbol(
                color: QrSettings.kDefaultQrDecorationBrush,
              ),
              image: QrSettings.kDefaultQrDecorationImage,
              background: Colors.transparent,
              quietZone: PrettyQrQuietZone.zero,
            );
}

final class HomeLoading extends HomeState {
  final String qrData;
  final PrettyQrDecoration qrDecoration;

  HomeLoading({
    required this.qrData,
    required this.qrDecoration,
  });
}

final class HomeSuccess extends HomeState {
  final String qrData;
  final PrettyQrDecoration qrDecoration;

  HomeSuccess({
    required this.qrData,
    required this.qrDecoration,
  });
}

final class HomeFailure extends HomeState {
  final String message;
  final String qrData;
  final PrettyQrDecoration qrDecoration;

  HomeFailure({
    required this.message,
    required this.qrData,
    required this.qrDecoration,
  });
}
