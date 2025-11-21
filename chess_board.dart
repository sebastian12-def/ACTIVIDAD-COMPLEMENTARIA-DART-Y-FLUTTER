class ChessBoard {
  int size;
  List<String> pieces;
  List<String> colors;
  Map<String, String> boardPositions = {};

  ChessBoard({
    required this.size,
    required this.pieces,
    required this.colors,
  });

  void addPiece(String piece, String position) {
    boardPositions[position] = piece;
    pieces.add(piece);
  }

  void removePiece(String position) {
    boardPositions.remove(position);
  }

  void displayBoard() {
    print("Estado del tablero:");
    boardPositions.forEach((pos, piece) {
      print("$pos → $piece");
    });
  }
}
