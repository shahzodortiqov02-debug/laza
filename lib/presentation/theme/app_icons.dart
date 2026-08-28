import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

abstract final class AppIcons {
  static const String _path = 'assets/icon';

  static const String Frame = '$_path/frame_2.svg';
  static const String search = '$_path/search.svg';
  static const String logo = '$_path/logo.svg';
  static const String adidas = '$_path/adidas.svg';
  static const String nike = '$_path/nike.svg';
  static const String fila = '$_path/fila.svg';
  static const String puma = '$_path/puma.svg';
  
  static SvgPicture svg(String path, {Color? color, double? size}) {
    return SvgPicture.asset(
      path,
      width: size,
      height: size,
      colorFilter: color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null,
    );
  }
}
