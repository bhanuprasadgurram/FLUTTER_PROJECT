/// Interactive chessboard widget for N-Queens puzzle
///
/// This file contains:
/// - Chessboard rendering with alternating colors
/// - Interactive cells that respond to taps
/// - Visual feedback for queens, conflicts, and hints

import 'package:flutter/material.dart';
import 'game_logic.dart';
import 'animations.dart';

/// Main board widget that displays the N-Queens chessboard
class ChessBoard extends StatelessWidget {
  final NQueensGame game;

  const ChessBoard({
    Key? key,
    required this.game,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BoardSizeTransition(
      boardSize: game.boardSize,
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade800,
              width: 3,
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: game.boardSize,
              ),
              itemCount: game.boardSize * game.boardSize,
              itemBuilder: (context, index) {
                final row = index ~/ game.boardSize;
                final col = index % game.boardSize;
                return BoardCell(
                  row: row,
                  col: col,
                  game: game,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Individual cell on the chessboard
class BoardCell extends StatefulWidget {
  final int row;
  final int col;
  final NQueensGame game;

  const BoardCell({
    Key? key,
    required this.row,
    required this.col,
    required this.game,
  }) : super(key: key);

  @override
  State<BoardCell> createState() => _BoardCellState();
}

class _BoardCellState extends State<BoardCell> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final hasQueen = widget.game.hasQueen(widget.row, widget.col);
    final isConflicting = widget.game.isConflicting(widget.row, widget.col);
    final isHint = widget.game.hintPosition?.row == widget.row &&
        widget.game.hintPosition?.col == widget.col;

    // Determine cell color (alternating pattern)
    final isLightCell = (widget.row + widget.col) % 2 == 0;
    Color cellColor = isLightCell
        ? Colors.grey.shade200
        : Colors.grey.shade400;

    // Highlight conflicting cells
    if (isConflicting) {
      cellColor = Colors.red.shade100;
    }

    // Hover effect
    if (_isHovered && !hasQueen) {
      cellColor = cellColor.withOpacity(0.7);
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          widget.game.toggleQueen(widget.row, widget.col);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: cellColor,
            border: Border.all(
              color: Colors.grey.shade300,
              width: 0.5,
            ),
          ),
          child: Stack(
            children: [
              // Hint indicator
              if (isHint && !hasQueen)
                const Center(child: PulsingHint()),

              // Queen piece
              if (hasQueen)
                Center(
                  child: AnimatedQueen(
                    isConflicting: isConflicting,
                  ),
                ),

              // Hover indicator
              if (_isHovered && !hasQueen)
                Center(
                  child: Icon(
                    Icons.castle_outlined,
                    size: 35,
                    color: Colors.black26,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Stats panel showing game information
class GameStats extends StatelessWidget {
  final NQueensGame game;

  const GameStats({
    Key? key,
    required this.game,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            icon: Icons.castle,
            label: 'Queens',
            value: '${game.queens.length}/${game.boardSize}',
            color: Colors.blue,
          ),
          _StatItem(
            icon: Icons.warning_rounded,
            label: 'Conflicts',
            value: '${game.conflictingQueens.length}',
            color: game.conflictingQueens.isEmpty
                ? Colors.green
                : Colors.red,
          ),
          _StatItem(
            icon: Icons.grid_4x4,
            label: 'Board Size',
            value: '${game.boardSize}x${game.boardSize}',
            color: Colors.deepPurple,
          ),
        ],
      ),
    );
  }
}

/// Individual stat item widget
class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

/// Control panel with action buttons
class ControlPanel extends StatelessWidget {
  final NQueensGame game;
  final VoidCallback onReset;

  const ControlPanel({
    Key? key,
    required this.game,
    required this.onReset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Board size selector
          Text(
            'Board Size',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(5, (index) {
              final size = index + 4;
              return _SizeButton(
                size: size,
                isSelected: game.boardSize == size,
                onTap: () => game.setBoardSize(size),
              );
            }),
          ),
          const SizedBox(height: 20),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: game.queens.isEmpty ? null : onReset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: game.queens.length < game.boardSize
                      ? () => game.generateHint()
                      : null,
                  icon: const Icon(Icons.lightbulb_outline),
                  label: const Text('Hint'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Size selection button
class _SizeButton extends StatelessWidget {
  final int size;
  final bool isSelected;
  final VoidCallback onTap;

  const _SizeButton({
    Key? key,
    required this.size,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurple : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.deepPurple.shade700 : Colors.grey.shade400,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            '$size',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey.shade700,
            ),
          ),
        ),
      ),
    );
  }
}
