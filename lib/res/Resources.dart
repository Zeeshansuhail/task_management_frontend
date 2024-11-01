import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color/app.color.dart';
import 'dimension/app_dimension.dart';

class Resources {
  // ignore: unused_field
  final BuildContext _context;

  Resources(this._context);

  AppColor get color {
    return AppColor();
  }

  AppDimension get dimension {
    return AppDimension();
  }

  double get screenHeight {
    return MediaQuery.of(_context).size.height;
  }

  double get screenWidth {
    return MediaQuery.of(_context).size.width;
  }

  //font
  TextStyle get font => GoogleFonts.lato();

  static Resources of(BuildContext context) {
    return Resources(context);
  }
}
