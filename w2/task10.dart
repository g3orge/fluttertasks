import 'dart:io';

void main() {
  final ChessEngine engine = ChessEngine();
  engine.displayBoard();
  
  while (true) {
    print('\n${engine.isWhiteTurn ? "Белые" : "Черные"} ходят');
    print('Введите ход (например: e2-e4 или e2e4): ');
    final String? input = stdin.readLineSync();
    
    if (input == null || input.toLowerCase() == 'exit') {
      break;
    }
    
    final bool isValid = engine.processMove(input);
    if (isValid) {
      engine.displayBoard();
    } else {
      print('Неверный ход');
    }
  }
}

class Position {
  final int row;
  final int col;
  
  Position(this.row, this.col);
  
  bool isValid() {
    return row >= 0 && row < 8 && col >= 0 && col < 8;
  }
  
  @override
  bool operator ==(Object other) {
    if (other is Position) {
      return row == other.row && col == other.col;
    }
    return false;
  }
  
  @override
  int get hashCode => row * 8 + col;
}

class Move {
  final Position from;
  final Position to;
  
  Move(this.from, this.to);
}

abstract class Piece {
  final bool isWhite;
  
  Piece(this.isWhite);
  
  String getSymbol();
  bool isValidMove(Position from, Position to, Board board);
  bool isPathClear(Position from, Position to, Board board);
}

class Pawn extends Piece {
  Pawn(super.isWhite);
  
  @override
  String getSymbol() => isWhite ? 'P' : 'p';
  
  @override
  bool isValidMove(Position from, Position to, Board board) {
    final int direction = isWhite ? -1 : 1;
    final int startRow = isWhite ? 6 : 1;
    
    if (to.col != from.col) {
      final Piece? target = board.getPiece(to);
      if (target == null || target.isWhite == isWhite) {
        return false;
      }
      return (to.row == from.row + direction) && 
             (to.col == from.col - 1 || to.col == from.col + 1);
    }
    
    if (board.getPiece(to) != null) {
      return false;
    }
    
    if (from.row == startRow) {
      return to.row == from.row + direction || 
             to.row == from.row + 2 * direction;
    }
    
    return to.row == from.row + direction;
  }
  
  @override
  bool isPathClear(Position from, Position to, Board board) {
    return true;
  }
}

class Rook extends Piece {
  Rook(super.isWhite);
  
  @override
  String getSymbol() => isWhite ? 'R' : 'r';
  
  @override
  bool isValidMove(Position from, Position to, Board board) {
    return (from.row == to.row || from.col == to.col) && 
           isPathClear(from, to, board);
  }
  
  @override
  bool isPathClear(Position from, Position to, Board board) {
    if (from.row == to.row) {
      final int start = from.col < to.col ? from.col + 1 : to.col + 1;
      final int end = from.col < to.col ? to.col : from.col;
      for (int col = start; col < end; col++) {
        if (board.getPiece(Position(from.row, col)) != null) {
          return false;
        }
      }
    } else {
      final int start = from.row < to.row ? from.row + 1 : to.row + 1;
      final int end = from.row < to.row ? to.row : from.row;
      for (int row = start; row < end; row++) {
        if (board.getPiece(Position(row, from.col)) != null) {
          return false;
        }
      }
    }
    return true;
  }
}

class Knight extends Piece {
  Knight(super.isWhite);
  
  @override
  String getSymbol() => isWhite ? 'N' : 'n';
  
  @override
  bool isValidMove(Position from, Position to, Board board) {
    final int rowDiff = (to.row - from.row).abs();
    final int colDiff = (to.col - from.col).abs();
    return (rowDiff == 2 && colDiff == 1) || (rowDiff == 1 && colDiff == 2);
  }
  
  @override
  bool isPathClear(Position from, Position to, Board board) {
    return true;
  }
}

class Bishop extends Piece {
  Bishop(super.isWhite);
  
  @override
  String getSymbol() => isWhite ? 'B' : 'b';
  
  @override
  bool isValidMove(Position from, Position to, Board board) {
    final int rowDiff = (to.row - from.row).abs();
    final int colDiff = (to.col - from.col).abs();
    return rowDiff == colDiff && isPathClear(from, to, board);
  }
  
  @override
  bool isPathClear(Position from, Position to, Board board) {
    final int rowStep = to.row > from.row ? 1 : -1;
    final int colStep = to.col > from.col ? 1 : -1;
    
    int row = from.row + rowStep;
    int col = from.col + colStep;
    
    while (row != to.row && col != to.col) {
      if (board.getPiece(Position(row, col)) != null) {
        return false;
      }
      row += rowStep;
      col += colStep;
    }
    return true;
  }
}

class Queen extends Piece {
  Queen(super.isWhite);
  
  @override
  String getSymbol() => isWhite ? 'Q' : 'q';
  
  @override
  bool isValidMove(Position from, Position to, Board board) {
    final int rowDiff = (to.row - from.row).abs();
    final int colDiff = (to.col - from.col).abs();
    return ((from.row == to.row || from.col == to.col) || 
            (rowDiff == colDiff)) && isPathClear(from, to, board);
  }
  
  @override
  bool isPathClear(Position from, Position to, Board board) {
    if (from.row == to.row || from.col == to.col) {
      return Rook(isWhite).isPathClear(from, to, board);
    } else {
      return Bishop(isWhite).isPathClear(from, to, board);
    }
  }
}

class King extends Piece {
  King(super.isWhite);
  
  @override
  String getSymbol() => isWhite ? 'K' : 'k';
  
  @override
  bool isValidMove(Position from, Position to, Board board) {
    final int rowDiff = (to.row - from.row).abs();
    final int colDiff = (to.col - from.col).abs();
    return rowDiff <= 1 && colDiff <= 1;
  }
  
  @override
  bool isPathClear(Position from, Position to, Board board) {
    return true;
  }
}

class Board {
  final List<List<Piece?>> squares = List.generate(8, (_) => List.filled(8, null));
  
  void initialize() {
    for (int col = 0; col < 8; col++) {
      squares[1][col] = Pawn(false);
      squares[6][col] = Pawn(true);
    }
    
    squares[0][0] = Rook(false);
    squares[0][7] = Rook(false);
    squares[7][0] = Rook(true);
    squares[7][7] = Rook(true);
    
    squares[0][1] = Knight(false);
    squares[0][6] = Knight(false);
    squares[7][1] = Knight(true);
    squares[7][6] = Knight(true);
    
    squares[0][2] = Bishop(false);
    squares[0][5] = Bishop(false);
    squares[7][2] = Bishop(true);
    squares[7][5] = Bishop(true);
    
    squares[0][3] = Queen(false);
    squares[0][4] = King(false);
    squares[7][3] = Queen(true);
    squares[7][4] = King(true);
  }
  
  Piece? getPiece(Position pos) {
    if (!pos.isValid()) return null;
    return squares[pos.row][pos.col];
  }
  
  void setPiece(Position pos, Piece? piece) {
    if (pos.isValid()) {
      squares[pos.row][pos.col] = piece;
    }
  }
  
  void display() {
    print('  a b c d e f g h');
    for (int row = 0; row < 8; row++) {
      String line = '${8 - row} ';
      for (int col = 0; col < 8; col++) {
        final Piece? piece = squares[row][col];
        line += piece != null ? piece.getSymbol() : '.';
        line += ' ';
      }
      line += '${8 - row}';
      print(line);
    }
    print('  a b c d e f g h');
  }
}

class ChessEngine {
  final Board board = Board();
  bool isWhiteTurn = true;
  
  ChessEngine() {
    board.initialize();
  }
  
  Position? parsePosition(String notation) {
    if (notation.length != 2) return null;
    
    final int col = notation[0].codeUnitAt(0) - 'a'.codeUnitAt(0);
    final int? row = int.tryParse(notation[1]);
    
    if (row == null || col < 0 || col > 7) return null;
    
    return Position(8 - row, col);
  }
  
  bool processMove(String moveNotation) {
    final String cleanMove = moveNotation.replaceAll('-', '').replaceAll(' ', '');
    if (cleanMove.length != 4) return false;
    
    final Position? from = parsePosition(cleanMove.substring(0, 2));
    final Position? to = parsePosition(cleanMove.substring(2, 4));
    
    if (from == null || to == null || !from.isValid() || !to.isValid()) {
      return false;
    }
    
    final Piece? piece = board.getPiece(from);
    if (piece == null || piece.isWhite != isWhiteTurn) {
      return false;
    }
    
    final Piece? target = board.getPiece(to);
    if (target != null && target.isWhite == piece.isWhite) {
      return false;
    }
    
    if (!piece.isValidMove(from, to, board)) {
      return false;
    }
    
    board.setPiece(to, piece);
    board.setPiece(from, null);
    isWhiteTurn = !isWhiteTurn;
    
    return true;
  }
  
  void displayBoard() {
    board.display();
  }
}
