/// quote : "The only way to do great work is to love what you do."
/// author : "Steve Jobs"

class QuotesDao {
  QuotesDao({this.quote, this.author});

  QuotesDao.fromJson(dynamic json) {
    quote = json['quote'];
    author = json['author'];
  }

  String? quote;
  String? author;

  QuotesDao copyWith({String? quote, String? author}) =>
      QuotesDao(quote: quote ?? this.quote, author: author ?? this.author);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['quote'] = quote;
    map['author'] = author;
    return map;
  }
}
