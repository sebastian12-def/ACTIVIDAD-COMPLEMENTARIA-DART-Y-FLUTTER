import 'chess_board.dart';

void main() {
  ChessBoard board = ChessBoard(
    size: 8,
    pieces: [],
    colors: ["white", "black"],
  );

  board.addPiece("Rey Blanco", "E1");
  board.addPiece("Reina Negra", "D8");

  board.displayBoard();

  board.removePiece("D8");

  print("\nLuego de eliminar una pieza:\n");
  board.displayBoard();
}