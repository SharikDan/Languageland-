import 'package:flutter/material.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';
import 'package:ayas_languageland/models/card_progress.dart';
// import 'package:ayas_languageland/localization/app_loc.dart'; // Раскомментируй, если используешь AppLoc

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({Key? key}) : super(key: key);

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  List<CardProgress> _dueCards = [];

  @override
  void initState() {
    super.initState();
    _loadDueCards();
  }

  void _loadDueCards() {
    setState(() {
      // ✅ ИСПРАВЛЕНИЕ 1: Используем новый метод AppState вместо c.isDue
      _dueCards = AppState.getCardsForToday();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subTextColor = theme.textTheme.bodySmall?.color ?? Colors.grey;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Повторение'),
      ),
      body: _dueCards.isEmpty
          ? const Center(
              child: Text('На сегодня карточек для повторения нет! 🎉'),
            )
          : ListView.builder(
              itemCount: _dueCards.length,
              itemBuilder: (context, index) {
                final card = _dueCards[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(card.cardId), // Здесь можно вывести само слово/иероглиф
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ✅ ИСПРАВЛЕНИЕ 2: Используем interval и repetitions вместо box
                        Text(
                          'Интервал: ${card.interval} дн. | Повторений: ${card.repetitions}',
                          style: TextStyle(
                            color: subTextColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Следующее повторение: ${card.nextReview.day}.${card.nextReview.month}.${card.nextReview.year}',
                          style: TextStyle(color: subTextColor),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.play_arrow),
                      onPressed: () {
                        // TODO: Логика начала повторения конкретной карточки
                        // Например: Navigator.push(context, MaterialPageRoute(...))
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadDueCards,
        tooltip: 'Обновить список',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}