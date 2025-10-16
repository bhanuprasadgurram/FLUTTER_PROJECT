/// Game logic for N-Queens puzzle
///
/// This file contains the core logic for:
/// - Managing board state
/// - Detecting conflicts between queens
/// - Checking if the puzzle is solved
/// - Generating hints for valid placements

import 'package:flutter/foundation.dart';

/// Represents a position on the chessboard
class Position {
  final int row;
  final int col;

  Position(this.row, this.col);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Position &&
          runtimeType == other.runtimeType &&
          row == other.row &&
          col == other.col;

  @override
  int get hashCode => row.hashCode ^ col.hashCode;
}

/// Main game controller for N-Queens puzzle
class NQueensGame extends ChangeNotifier {
  int _boardSize = 4;
  Set<Position> _queens = {};
  Set<Position> _conflictingQueens = {};
  Position? _hintPosition;

  /// Current board size (4-8 queens supported)
  int get boardSize => _boardSize;

  /// Positions where queens are placed
  Set<Position> get queens => _queens;

  /// Queens that are in conflict with others
  Set<Position> get conflictingQueens => _conflictingQueens;

  /// Suggested position for next queen (hint)
  Position? get hintPosition => _hintPosition;

  /// Whether the puzzle is successfully solved
  bool get isSolved =>
      _queens.length == _boardSize && _conflictingQueens.isEmpty;

  /// Change the board size (resets the game)
  void setBoardSize(int size) {
    if (size < 4 || size > 8) return;
    _boardSize = size;
    reset();
  }

  /// Reset the game board
  void reset() {
    _queens.clear();
    _conflictingQueens.clear();
    _hintPosition = null;
    notifyListeners();
  }

  /// Toggle a queen at the specified position
  void toggleQueen(int row, int col) {
    final position = Position(row, col);

    if (_queens.contains(position)) {
      _queens.remove(position);
    } else {
      _queens.add(position);
    }

    _hintPosition = null;
    _updateConflicts();
    notifyListeners();
  }

  /// Check if a queen exists at the given position
  bool hasQueen(int row, int col) {
    return _queens.any((q) => q.row == row && q.col == col);
  }

  /// Check if a queen at given position is in conflict
  bool isConflicting(int row, int col) {
    return _conflictingQueens.any((q) => q.row == row && q.col == col);
  }

  /// Generate a hint for the next valid queen placement
  void generateHint() {
    // Find rows that don't have queens yet
    Set<int> occupiedRows = _queens.map((q) => q.row).toSet();
    List<int> availableRows = List.generate(_boardSize, (i) => i)
        .where((row) => !occupiedRows.contains(row))
        .toList();

    if (availableRows.isEmpty) {
      _hintPosition = null;
      notifyListeners();
      return;
    }

    // Try to find a valid position
    for (int row in availableRows) {
      for (int col = 0; col < _boardSize; col++) {
        if (_isValidPlacement(row, col)) {
          _hintPosition = Position(row, col);
          notifyListeners();
          return;
        }
      }
    }

    _hintPosition = null;
    notifyListeners();
  }

  /// Clear the current hint
  void clearHint() {
    _hintPosition = null;
    notifyListeners();
  }

  /// Check if placing a queen at (row, col) would be valid
  bool _isValidPlacement(int row, int col) {
    for (var queen in _queens) {
      if (_areInConflict(queen.row, queen.col, row, col)) {
        return false;
      }
    }
    return true;
  }

  /// Update the set of conflicting queens
  void _updateConflicts() {
    _conflictingQueens.clear();

    List<Position> queenList = _queens.toList();

    for (int i = 0; i < queenList.length; i++) {
      for (int j = i + 1; j < queenList.length; j++) {
        if (_areInConflict(
          queenList[i].row,
          queenList[i].col,
          queenList[j].row,
          queenList[j].col,
        )) {
          _conflictingQueens.add(queenList[i]);
          _conflictingQueens.add(queenList[j]);
        }
      }
    }
  }

  /// Check if two queens are in conflict (same row, column, or diagonal)
  bool _areInConflict(int row1, int col1, int row2, int col2) {
    // Same row
    if (row1 == row2) return true;

    // Same column
    if (col1 == col2) return true;

    // Same diagonal
    if ((row1 - col1) == (row2 - col2)) return true;

    // Same anti-diagonal
    if ((row1 + col1) == (row2 + col2)) return true;

    return false;
  }
}
