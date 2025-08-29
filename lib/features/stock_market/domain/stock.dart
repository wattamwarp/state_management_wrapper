class Stock {
  final String symbol;
  final double price;
  final double change;
  final int volume;

  Stock({
    required this.symbol,
    required this.price,
    required this.change,
    required this.volume,
  });

  Stock copyWith({
    String? symbol,
    double? price,
    double? change,
    int? volume,
  }) {
    return Stock(
      symbol: symbol ?? this.symbol,
      price: price ?? this.price,
      change: change ?? this.change,
      volume: volume ?? this.volume,
    );
  }

  @override
  String toString() {
    return 'Stock(symbol: $symbol, price: $price, change: $change, volume: $volume)';
  }
}
