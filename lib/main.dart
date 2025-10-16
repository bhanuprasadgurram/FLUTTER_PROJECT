/// Main entry point for N-Queens Puzzle Game
///
/// This file contains:
/// - App initialization and theme configuration
/// - Main game screen layout
/// - Victory dialog and user feedback

import 'package:flutter/material.dart';
import 'game_logic.dart';
import 'board_widget.dart';
import 'animations.dart';
import 'fonts.dart';

void main() {
  runApp(const NQueensApp());
}

/// Root application widget
class NQueensApp extends StatelessWidget {
  const NQueensApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'N-Queens Puzzle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        textTheme: AppTextTheme.getTextTheme(),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: AppTextStyles.button,
            elevation: 2,
          ),
        ),
      ),
      home: const GameScreen(),
    );
  }
}

/// Main game screen with board and controls
class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late NQueensGame _game;
  bool _showConfetti = false;
  bool _previousSolvedState = false;

  @override
  void initState() {
    super.initState();
    _game = NQueensGame();
    _game.addListener(_onGameStateChanged);
  }

  @override
  void dispose() {
    _game.removeListener(_onGameStateChanged);
    _game.dispose();
    super.dispose();
  }

  /// Listen to game state changes and trigger victory celebration
  void _onGameStateChanged() {
    setState(() {
      // Detect when puzzle is newly solved
      if (_game.isSolved && !_previousSolvedState) {
        _showConfetti = true;
        _showVictoryDialog();
      }
      _previousSolvedState = _game.isSolved;
    });
  }

  /// Show victory dialog when puzzle is solved
  void _showVictoryDialog() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Trophy icon
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.emoji_events,
                    size: 60,
                    color: Colors.amber.shade700,
                  ),
                ),
                const SizedBox(height: 24),

                // Victory message
                Text(
                  'Congratulations!',
                  style: AppTextStyles.dialogTitle,
                ),
                const SizedBox(height: 12),
                Text(
                  'You successfully solved the ${_game.boardSize}-Queens puzzle!',
                  style: AppTextStyles.dialogContent,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Continue'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          _resetGame();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('New Game'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  /// Reset the game board
  void _resetGame() {
    setState(() {
      _game.reset();
      _showConfetti = false;
      _previousSolvedState = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade50,
                  Colors.white,
                  Colors.green.shade50,
                ],
              ),
            ),
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWideScreen = constraints.maxWidth > 800;

                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Header
                          _buildHeader(),
                          const SizedBox(height: 32),

                          // Main game area
                          if (isWideScreen)
                            _buildWideLayout()
                          else
                            _buildNarrowLayout(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Confetti overlay
          if (_showConfetti)
            ConfettiOverlay(
              shouldPlay: _showConfetti,
              onComplete: () {
                setState(() {
                  _showConfetti = false;
                });
              },
            ),
        ],
      ),
    );
  }

  /// Build header with title and description
  Widget _buildHeader() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.castle,
              size: 40,
              color: Colors.deepPurple,
            ),
            const SizedBox(width: 12),
            Text(
              'N-Queens Puzzle',
              style: AppTextStyles.appTitle,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Place queens on the board so that no two queens threaten each other',
          style: AppTextStyles.subtitle,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Layout for wide screens (desktop/tablet landscape)
  Widget _buildWideLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side - Board
        Expanded(
          flex: 2,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: ChessBoard(game: _game),
            ),
          ),
        ),
        const SizedBox(width: 32),

        // Right side - Controls and Stats
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GameStats(game: _game),
              const SizedBox(height: 24),
              ControlPanel(
                game: _game,
                onReset: _resetGame,
              ),
              const SizedBox(height: 24),
              _buildInstructions(),
            ],
          ),
        ),
      ],
    );
  }

  /// Layout for narrow screens (mobile/tablet portrait)
  Widget _buildNarrowLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Stats
        GameStats(game: _game),
        const SizedBox(height: 24),

        // Board
        ChessBoard(game: _game),
        const SizedBox(height: 24),

        // Controls
        ControlPanel(
          game: _game,
          onReset: _resetGame,
        ),
        const SizedBox(height: 24),

        // Instructions
        _buildInstructions(),
      ],
    );
  }

  /// Build instructions card
  Widget _buildInstructions() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Colors.blue.shade700,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'How to Play',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInstructionItem('Tap any cell to place or remove a queen'),
          _buildInstructionItem(
              'No two queens can share the same row, column, or diagonal'),
          _buildInstructionItem('Conflicting queens are highlighted in red'),
          _buildInstructionItem('Use the hint button for suggestions'),
          _buildInstructionItem('Change board size for different challenges'),
        ],
      ),
    );
  }

  /// Build individual instruction item
  Widget _buildInstructionItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: Colors.blue.shade600,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: Colors.blue.shade900,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
