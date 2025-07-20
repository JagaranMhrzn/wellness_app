import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:wellness_app/common/widget/swipe_up_hint_widget.dart';
import 'package:wellness_app/core/constants/default_values.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';
import 'package:wellness_app/features/quotes/presentation/providers/quotes_provider.dart';
import 'package:wellness_app/features/quotes/presentation/widget/quote_bottom_sheet_widget.dart';
import 'package:wellness_app/features/quotes/presentation/widget/quotes_item_widget.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  @override
  void initState() {
    _loadQuotes();
    super.initState();
  }

  Future<void> _loadQuotes() async {
    context.read<QuotesProvider>().fetchQuotes();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: Icon(Icons.arrow_back_ios, color: Colors.white).onTap(() {
            Navigator.of(context).pop();
          }),
          title: Text('Motivation'),
          actions: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: kDefault16HorizontalSpace,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Consumer<QuotesProvider>(
                builder: (_, state, __) {
                  int totalLen = state.quotes.length;
                  int currentIndex = (state.selectedQuotes.$1 ?? 0) + 1;
                  return Text(
                    '$currentIndex/$totalLen',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      // fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        body: Consumer<QuotesProvider>(
          builder: (_, state, __) {
            bool isAtIndex3 = (state.selectedQuotes.$1 ?? 0) < 2;
            return Stack(
              children: [
                PageView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: state.quotes.length,
                  onPageChanged: (index) {
                    context.read<QuotesProvider>().updateQuotes(
                      currentIndex: index,
                      quote: state.quotes[index],
                    );
                  },
                  itemBuilder: (ctx, index) {
                    return QuotesItemWidget(quotesDao: state.quotes[index]);
                  },
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SwipeUpHintWidget(
                    visible: isAtIndex3,
                  ).padBottom(bottom: 80.h),
                ),
              ],
            );
          },
        ),
        bottomSheet: const QuoteBottomSheetWidget(),
      ),
    );
  }
}
