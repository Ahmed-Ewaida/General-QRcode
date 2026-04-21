import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

import '../../presentation/widgets/qr_settings.dart';

part 'home_state.dart';

/// Cubit for handling home feature state management.
/// Manages QR code data input, decoration, and generation.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  /// Sets the QR code data input.
  void setQrData(String data) {
    final currentState = state;
    if (currentState is HomeInitial) {
      emit(HomeInitial(
        qrData: data,
        qrDecoration: currentState.qrDecoration,
      ));
    } else if (currentState is HomeSuccess) {
      emit(HomeSuccess(
        qrData: data,
        qrDecoration: currentState.qrDecoration,
      ));
    } else if (currentState is HomeFailure) {
      emit(HomeFailure(
        message: currentState.message,
        qrData: data,
        qrDecoration: currentState.qrDecoration,
      ));
    }
  }

  /// Updates the QR code decoration.
  void updateQrDecoration(PrettyQrDecoration decoration) {
    final currentState = state;
    if (currentState is HomeInitial) {
      emit(HomeInitial(
        qrData: currentState.qrData,
        qrDecoration: decoration,
      ));
    } else if (currentState is HomeSuccess) {
      emit(HomeSuccess(
        qrData: currentState.qrData,
        qrDecoration: decoration,
      ));
    } else if (currentState is HomeFailure) {
      emit(HomeFailure(
        message: currentState.message,
        qrData: currentState.qrData,
        qrDecoration: decoration,
      ));
    }
  }

  /// Generates QR code from the current data.
  /// Validates the input and emits appropriate state.
  void generateQrCode(String data) {
    final trimmedData = data.trim();
    if (trimmedData.isEmpty) {
      final currentState = state;
      emit(HomeFailure(
        message: 'Please enter data to generate QR code.',
        qrData: '',
        qrDecoration: currentState is HomeInitial
            ? currentState.qrDecoration
            : const PrettyQrDecoration(
                shape: PrettyQrSmoothSymbol(
                  color: QrSettings.kDefaultQrDecorationBrush,
                ),
                image: QrSettings.kDefaultQrDecorationImage,
                background: Colors.transparent,
                quietZone: PrettyQrQuietZone.zero,
              ),
      ));
      return;
    }

    emit(HomeLoading(qrData: trimmedData, qrDecoration: _getCurrentDecoration()));
    emit(HomeSuccess(qrData: trimmedData, qrDecoration: _getCurrentDecoration()));
  }

  /// Gets the current decoration from state.
  PrettyQrDecoration _getCurrentDecoration() {
    return _getDecorationFromState(state);
  }

  /// Helper method to extract decoration from any state.
  static PrettyQrDecoration _getDecorationFromState(HomeState state) {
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

  /// Gets the current QR decoration from the state.
  /// Useful for accessing decoration from UI.
  PrettyQrDecoration getCurrentDecoration() {
    return _getDecorationFromState(state);
  }

  /// Resets the home state to initial.
  void reset() {
    emit(HomeInitial());
  }
}
