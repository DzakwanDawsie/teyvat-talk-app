import 'package:flutter/material.dart';

/// App color palette based on design specifications
enum AppColors {
  // Primary
  primary("Primary", Color(0xFF2b8cee)),
  primaryDark("Primary Dark", Color(0xFF1d6bc4)),

  // Backgrounds
  backgroundLight("Background Light", Color(0xFFf3f4f6)),
  backgroundDark("Background Dark", Color(0xFF0f172a)),

  // Cards
  cardLight("Card Light", Color(0xFFffffff)),
  cardDark("Card Dark", Color(0xFF1e293b)),

  // Input fields
  inputLight("Input Light", Color(0xFFe5e7eb)),
  inputDark("Input Dark", Color(0xFF334155)),

  // Text - Main
  textMainLight("Text Main Light", Color(0xFF111827)),
  textMainDark("Text Main Dark", Color(0xFFf8fafc)),

  // Text - Sub
  textSubLight("Text Sub Light", Color(0xFF6b7280)),
  textSubDark("Text Sub Dark", Color(0xFF94a3b8)),

  // Surface
  surfaceLight("Surface Light", Color(0xFFFFFFFF)),
  surfaceDark("Surface Dark", Color(0xFF1e293b)),

  // Status
  success("Success", Color(0xFF22c55e)),
  warning("Warning", Color(0xFFf59e0b)),
  error("Error", Color(0xFFef4444)),

  // Element colors
  geoElement("Geo", Color(0xFFe5a845)),
  pyroElement("Pyro", Color(0xFFef7938)),
  hydroElement("Hydro", Color(0xFF4cc2f1)),
  electroElement("Electro", Color(0xFFa757cb)),
  dendroElement("Dendro", Color(0xFF8dc02e)),
  cryoElement("Cryo", Color(0xFF9fd6e3)),
  anemoElement("Anemo", Color(0xFF74c2a8));

  const AppColors(this.name, this.color);

  final String name;
  final Color color;
}
