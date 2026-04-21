import 'dart:math';

import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrSettings extends StatefulWidget {
  final PrettyQrDecoration decoration;
  final ValueChanged<PrettyQrDecoration>? onChanged;
  const QrSettings({
    super.key,
    required this.decoration,
    this.onChanged,
  });

  @visibleForTesting
  static const kDefaultQrDecorationImage = PrettyQrDecorationImage(
    image: AssetImage('images/flutter.png'),
    position: PrettyQrDecorationImagePosition.embedded,
  );

  @visibleForTesting
  static const kDefaultQrDecorationBrush = Color(0xFF74565F);

  @override
  State<QrSettings> createState() => _QrSettingsState();
}

class _QrSettingsState extends State<QrSettings> {
  Color _brush = QrSettings.kDefaultQrDecorationBrush;
  final _random = Random(DateTime.now().microsecondsSinceEpoch);

  bool? get _isRoundedBorders {
    var shape = widget.decoration.shape;
    if (shape is PrettyQrDotsSymbol) {
      return null;
    } else if (shape is PrettyQrCustomShape) {
      return null;
    } else if (shape is PrettyQrSmoothSymbol) {
      return shape.roundFactor > 0;
    } else if (shape is PrettyQrSquaresSymbol) {
      return shape.rounding > 0;
    }
    return false;
  }

  String get _shapeName {
    var shape = widget.decoration.shape;
    if (shape is PrettyQrDotsSymbol) {
      return 'Dots';
    } else if (shape is PrettyQrCustomShape) {
      return 'Custom';
    } else if (shape is PrettyQrSmoothSymbol) {
      return 'Smooth';
    } else if (shape is PrettyQrSquaresSymbol) {
      return 'Squares';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile.adaptive(
          value: widget.decoration.quietZone != PrettyQrQuietZone.zero,
          onChanged: (value) => _toggleQuietZone(),
          secondary: const Icon(Icons.border_outer),
          title: const Text('Quiet Zone'),
        ),
        const Divider(),
        _buildShapeSelector(),
        if (widget.decoration.shape is! PrettyQrCustomShape)
          _buildBrushSelector(),
        SwitchListTile.adaptive(
          value: widget.decoration.background != Colors.transparent,
          onChanged: (value) => _toggleBackground(),
          secondary: const Icon(Icons.format_color_fill),
          title: const Text('Background'),
        ),
        if (_isRoundedBorders != null)
          SwitchListTile.adaptive(
            value: _isRoundedBorders ?? true,
            onChanged: _isRoundedBorders == null
                ? null
                : (value) => _toggleRoundedCorners(),
            secondary: const Icon(Icons.rounded_corner),
            title: const Text('Rounded corners'),
          ),
        const Divider(),
        SwitchListTile.adaptive(
          value: widget.decoration.image != null,
          onChanged: (value) => _toggleImage(),
          secondary: Icon(
            widget.decoration.image != null
                ? Icons.image_outlined
                : Icons.hide_image_outlined,
          ),
          title: const Text('Image'),
        ),
        if (widget.decoration.image != null) _buildImagePositionSelector(),
      ],
    );
  }

  Widget _buildShapeSelector() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return PopupMenuButton(
          onSelected: _changeShape,
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          initialValue: widget.decoration.shape.runtimeType,
          itemBuilder: (context) {
            return [
              const PopupMenuItem(
                value: PrettyQrDotsSymbol,
                child: Text('Dots'),
              ),
              const PopupMenuItem(
                value: PrettyQrSmoothSymbol,
                child: Text('Smooth'),
              ),
              const PopupMenuItem(
                value: PrettyQrSquaresSymbol,
                child: Text('Squares'),
              ),
              const PopupMenuItem(
                value: PrettyQrCustomShape,
                child: Text('Custom'),
              ),
            ];
          },
          child: ListTile(
            leading: const Icon(Icons.format_paint_outlined),
            title: const Text('Style'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.decoration.shape is PrettyQrCustomShape) ...[
                  OutlinedButton(
                    onPressed: () {
                      _changeShape(PrettyQrCustomShape);
                    },
                    child: Row(
                      children: [
                        Text(_shapeName),
                        const SizedBox(width: 8),
                        const Icon(Icons.refresh),
                      ],
                    ),
                  ),
                ] else
                  Text(
                    _shapeName,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBrushSelector() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return PopupMenuButton(
          onSelected: _toggleColor,
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          initialValue: _brush == QrSettings.kDefaultQrDecorationBrush,
          itemBuilder: (context) {
            return [
              const PopupMenuItem(value: true, child: Text('Color')),
              const PopupMenuItem(value: false, child: Text('Gradient')),
            ];
          },
          child: ListTile(
            leading: const Icon(Icons.color_lens_outlined),
            title: const Text('Brush'),
            trailing: Text(
              _brush is! PrettyQrGradientBrush ? 'Color' : 'Gradient',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        );
      },
    );
  }

  Widget _buildImagePositionSelector() {
    return ListTile(
      enabled: widget.decoration.image != null,
      leading: const Icon(Icons.layers_outlined),
      title: const Text('Image position'),
      trailing: PopupMenuButton(
        onSelected: _changeImagePosition,
        initialValue: widget.decoration.image?.position,
        itemBuilder: (context) {
          return [
            const PopupMenuItem(
              value: PrettyQrDecorationImagePosition.embedded,
              child: Text('Embedded'),
            ),
            const PopupMenuItem(
              value: PrettyQrDecorationImagePosition.foreground,
              child: Text('Foreground'),
            ),
            const PopupMenuItem(
              value: PrettyQrDecorationImagePosition.background,
              child: Text('Background'),
            ),
          ];
        },
      ),
    );
  }

  void _changeShape(final Type type) {
    var shape = widget.decoration.shape;
    switch (type) {
      case PrettyQrDotsSymbol:
        shape = PrettyQrDotsSymbol(color: _brush);
        break;
      case PrettyQrSmoothSymbol:
        shape = PrettyQrSmoothSymbol(color: _brush);
        break;
      case PrettyQrSquaresSymbol:
        shape = PrettyQrSquaresSymbol(
          color: _brush,
          density: 0.86,
          rounding: 0.5,
        );
        break;
      case PrettyQrCustomShape:
        shape = _randomShape();
        break;
      default:
    }
    widget.onChanged?.call(widget.decoration.copyWith(shape: shape));
  }

  void _toggleColor(bool value) {
    _brush = value
        ? QrSettings.kDefaultQrDecorationBrush
        : PrettyQrBrush.gradient(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.teal[200]!, Colors.blue[200]!, Colors.red[200]!],
            ),
          );

    var shape = widget.decoration.shape;
    if (shape is PrettyQrDotsSymbol) {
      shape = PrettyQrDotsSymbol(color: _brush);
    } else if (shape is PrettyQrSmoothSymbol) {
      shape = PrettyQrSmoothSymbol(
        color: _brush,
        roundFactor: shape.roundFactor,
      );
    } else if (shape is PrettyQrSquaresSymbol) {
      shape = PrettyQrSquaresSymbol(
        color: _brush,
        density: shape.density,
        rounding: shape.rounding,
      );
    }

    widget.onChanged?.call(widget.decoration.copyWith(shape: shape));
  }

  void _toggleQuietZone() {
    widget.onChanged?.call(
      widget.decoration.copyWith(
        quietZone: widget.decoration.quietZone != PrettyQrQuietZone.zero
            ? PrettyQrQuietZone.zero
            : PrettyQrQuietZone.standart,
      ),
    );
  }

  void _toggleBackground() {
    widget.onChanged?.call(
      widget.decoration.copyWith(
        background: widget.decoration.background != Colors.transparent
            ? Colors.transparent
            : QrSettings.kDefaultQrDecorationBrush.withOpacity(0.1),
      ),
    );
  }

  void _toggleRoundedCorners() {
    var shape = widget.decoration.shape;

    if (shape is PrettyQrSmoothSymbol) {
      shape = PrettyQrSmoothSymbol(
        color: shape.color,
        roundFactor: _isRoundedBorders! ? 0 : 1,
      );
    } else if (shape is PrettyQrSquaresSymbol) {
      shape = PrettyQrSquaresSymbol(
        color: shape.color,
        density: shape.density,
        rounding: _isRoundedBorders! ? 0 : 0.5,
      );
    }

    widget.onChanged?.call(widget.decoration.copyWith(shape: shape));
  }

  void _toggleImage() {
    const defaultImage = QrSettings.kDefaultQrDecorationImage;
    final image = widget.decoration.image != null ? null : defaultImage;

    widget.onChanged?.call(
      PrettyQrDecoration(
        image: image,
        shape: widget.decoration.shape,
        quietZone: widget.decoration.quietZone,
        background: widget.decoration.background,
      ),
    );
  }

  void _changeImagePosition(final PrettyQrDecorationImagePosition value) {
    final image = widget.decoration.image?.copyWith(position: value);
    widget.onChanged?.call(widget.decoration.copyWith(image: image));
  }

  PrettyQrShape _randomShape() {
    const colors = [
      Color(0xFF90CAF9),
      Color(0xFFEF9A9A),
      Color(0xFF8C9EFF),
      Color(0xFFB39DDB),
      Color(0xFF9FA8DA),
      Color(0xFF80CBC4),
      Color(0xFFF06292),
      Color(0xFF4DB6AC),
      PrettyQrBrush.gradient(
        gradient: LinearGradient(
          colors: [Color(0xFF90CAF9), Color(0xFF80CBC4)],
        ),
      ),
    ];

    final types = [
      PrettyQrDotsSymbol(
        color: colors[_random.nextInt(colors.length)],
        unifiedFinderPattern: _random.nextBool(),
        unifiedAlignmentPatterns: _random.nextBool(),
      ),
      PrettyQrSmoothSymbol(color: colors[_random.nextInt(colors.length)]),
      PrettyQrSquaresSymbol(
        color: colors[_random.nextInt(colors.length)],
        density: 0.86,
        unifiedFinderPattern: _random.nextBool(),
      ),
    ];

    return PrettyQrShape.custom(
      types[_random.nextInt(types.length)],
      finderPattern: types[_random.nextInt(types.length)],
      alignmentPatterns: types[_random.nextInt(types.length)],
      timingPatterns: types[_random.nextInt(types.length)],
    );
  }
}
