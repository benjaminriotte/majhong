import 'package:flutter/material.dart';

@immutable
class TileModel {
  const TileModel({
    required this.id,
    required this.symbol,
    required this.row,
    required this.column,
    this.layer = 0,
    this.isRemoved = false,
  });

  final String id;
  final String symbol;
  final int row;
  final int column;
  final int layer;
  final bool isRemoved;

  TileModel copyWith({
    String? id,
    String? symbol,
    int? row,
    int? column,
    int? layer,
    bool? isRemoved,
  }) {
    return TileModel(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      row: row ?? this.row,
      column: column ?? this.column,
      layer: layer ?? this.layer,
      isRemoved: isRemoved ?? this.isRemoved,
    );
  }
}
