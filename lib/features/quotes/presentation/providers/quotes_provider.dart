import 'package:flutter/cupertino.dart';
import 'package:wellness_app/common/dummy_data/quotes_dummy_data.dart';
import 'package:wellness_app/features/quotes/domain/dao/quotes_dao.dart';

class QuotesProvider extends ChangeNotifier {
  final List<QuotesDao> _quotes = [];

  List<QuotesDao> get quotes => _quotes;

  (int?, QuotesDao?) _selectedQuotes = (null, null);

  (int?, QuotesDao?) get selectedQuotes => _selectedQuotes;

  void fetchQuotes() {
    _quotes.addAll(quotesDummyList.map((e) => QuotesDao.fromJson(e)));
    if (_quotes.isNotEmpty) {
      _selectedQuotes = (0, _quotes.first);
    }
    notifyListeners();
  }

  void updateQuotes({required int currentIndex, required QuotesDao quote}) {
    _selectedQuotes = (currentIndex, quote);
    notifyListeners();
  }
}
