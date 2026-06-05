import 'package:flutter/material.dart';

void main() {
  runApp(const VocabularyStudioApp());
}

class VocabularyStudioApp extends StatelessWidget {
  const VocabularyStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '吴宣萱的单词记忆卡片',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          primary: const Color(0xFF0F766E),
          secondary: const Color(0xFFE76F51),
          tertiary: const Color(0xFFF2C94C),
        ),
        scaffoldBackgroundColor: const Color(0xFFF6FAF8),
        useMaterial3: true,
      ),
      home: const VocabularyHomePage(),
    );
  }
}

class StudyWord {
  const StudyWord({
    required this.word,
    required this.phonetic,
    required this.meaning,
    required this.example,
    required this.tag,
    required this.icon,
    required this.accentColor,
  });

  final String word;
  final String phonetic;
  final String meaning;
  final String example;
  final String tag;
  final IconData icon;
  final Color accentColor;
}

const List<StudyWord> studyWords = [
  StudyWord(
    word: 'innovation',
    phonetic: '/ˌɪnəˈveɪʃn/',
    meaning: '创新；新方法',
    example: 'Innovation begins with a small idea.',
    tag: '课堂',
    icon: Icons.lightbulb,
    accentColor: Color(0xFF0F766E),
  ),
  StudyWord(
    word: 'experiment',
    phonetic: '/ɪkˈsperɪmənt/',
    meaning: '实验；尝试',
    example: 'We learned Flutter through a simple experiment.',
    tag: '课堂',
    icon: Icons.science,
    accentColor: Color(0xFFE76F51),
  ),
  StudyWord(
    word: 'flutter',
    phonetic: '/ˈflʌtər/',
    meaning: 'Flutter；快速振动',
    example: 'Flutter helps us build beautiful apps.',
    tag: '开发',
    icon: Icons.flutter_dash,
    accentColor: Color(0xFF2563EB),
  ),
  StudyWord(
    word: 'widget',
    phonetic: '/ˈwɪdʒɪt/',
    meaning: '组件；界面元素',
    example: 'Every visible part in Flutter is a widget.',
    tag: '开发',
    icon: Icons.widgets,
    accentColor: Color(0xFF7C3AED),
  ),
  StudyWord(
    word: 'state',
    phonetic: '/steɪt/',
    meaning: '状态；情况',
    example: 'The counter changes when the app state updates.',
    tag: '开发',
    icon: Icons.toggle_on,
    accentColor: Color(0xFF16A34A),
  ),
  StudyWord(
    word: 'commit',
    phonetic: '/kəˈmɪt/',
    meaning: '提交；承诺',
    example: 'Each teammate should make a GitHub commit.',
    tag: '协作',
    icon: Icons.commit,
    accentColor: Color(0xFFEA580C),
  ),
  StudyWord(
    word: 'teamwork',
    phonetic: '/ˈtiːmwɜːrk/',
    meaning: '团队合作',
    example: 'Good teamwork makes the project easier.',
    tag: '协作',
    icon: Icons.groups,
    accentColor: Color(0xFF0891B2),
  ),
  StudyWord(
    word: 'screenshot',
    phonetic: '/ˈskriːnʃɑːt/',
    meaning: '截图',
    example: 'Take a screenshot after the app runs in Chrome.',
    tag: '提交',
    icon: Icons.photo_camera,
    accentColor: Color(0xFFDB2777),
  ),
];

class VocabularyHomePage extends StatefulWidget {
  const VocabularyHomePage({super.key});

  @override
  State<VocabularyHomePage> createState() => _VocabularyHomePageState();
}

class _VocabularyHomePageState extends State<VocabularyHomePage> {
  int selectedIndex = 0;
  bool showMeaning = false;
  String selectedTag = '全部';
  final Set<String> masteredWords = {};

  List<String> get tags => const ['全部', '课堂', '开发', '协作', '提交'];

  List<StudyWord> get visibleWords {
    if (selectedTag == '全部') {
      return studyWords;
    }
    return studyWords.where((word) => word.tag == selectedTag).toList();
  }

  StudyWord get currentWord => visibleWords[selectedIndex];

  void selectTag(String tag) {
    setState(() {
      selectedTag = tag;
      selectedIndex = 0;
      showMeaning = false;
    });
  }

  void selectWord(int index) {
    setState(() {
      selectedIndex = index;
      showMeaning = false;
    });
  }

  void toggleMeaning() {
    setState(() {
      showMeaning = !showMeaning;
    });
  }

  void toggleMastered() {
    setState(() {
      if (masteredWords.contains(currentWord.word)) {
        masteredWords.remove(currentWord.word);
      } else {
        masteredWords.add(currentWord.word);
      }
    });
  }

  void previousWord() {
    setState(() {
      selectedIndex =
          (selectedIndex - 1 + visibleWords.length) % visibleWords.length;
      showMeaning = false;
    });
  }

  void nextWord() {
    setState(() {
      selectedIndex = (selectedIndex + 1) % visibleWords.length;
      showMeaning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final masteredCount = masteredWords.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('吴宣萱的单词记忆卡片'),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 860;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _HeroPanel(
                        masteredCount: masteredCount,
                        totalCount: studyWords.length,
                      ),
                      const SizedBox(height: 18),
                      _FilterBar(
                        tags: tags,
                        selectedTag: selectedTag,
                        onSelected: selectTag,
                      ),
                      const SizedBox(height: 18),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: _FlashcardSection(
                                word: currentWord,
                                showMeaning: showMeaning,
                                isMastered: masteredWords.contains(
                                  currentWord.word,
                                ),
                                onToggleMeaning: toggleMeaning,
                                onToggleMastered: toggleMastered,
                                onPrevious: previousWord,
                                onNext: nextWord,
                              ),
                            ),
                            const SizedBox(width: 18),
                            Expanded(
                              flex: 4,
                              child: _WordTray(
                                words: visibleWords,
                                selectedIndex: selectedIndex,
                                masteredWords: masteredWords,
                                onSelected: selectWord,
                              ),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _FlashcardSection(
                              word: currentWord,
                              showMeaning: showMeaning,
                              isMastered: masteredWords.contains(
                                currentWord.word,
                              ),
                              onToggleMeaning: toggleMeaning,
                              onToggleMastered: toggleMastered,
                              onPrevious: previousWord,
                              onNext: nextWord,
                            ),
                            const SizedBox(height: 18),
                            _WordTray(
                              words: visibleWords,
                              selectedIndex: selectedIndex,
                              masteredWords: masteredWords,
                              onSelected: selectWord,
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.masteredCount, required this.totalCount});

  final int masteredCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final progress = totalCount == 0 ? 0.0 : masteredCount / totalCount;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_stories, color: colorScheme.onPrimaryContainer),
              const SizedBox(width: 10),
              Text(
                '第14周 Flutter 单词工作室',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            '用卡片翻面记住课堂关键词',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '吴宣萱｜学号后四位：0024｜第1组',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: progress,
              backgroundColor: colorScheme.surface.withValues(alpha: 0.55),
              color: colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '已掌握：$masteredCount/$totalCount',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.tags,
    required this.selectedTag,
    required this.onSelected,
  });

  final List<String> tags;
  final String selectedTag;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final tag in tags)
          ChoiceChip(
            selected: selectedTag == tag,
            label: Text(tag),
            avatar: selectedTag == tag
                ? const Icon(Icons.check, size: 18)
                : null,
            onSelected: (_) => onSelected(tag),
          ),
      ],
    );
  }
}

class _FlashcardSection extends StatelessWidget {
  const _FlashcardSection({
    required this.word,
    required this.showMeaning,
    required this.isMastered,
    required this.onToggleMeaning,
    required this.onToggleMastered,
    required this.onPrevious,
    required this.onNext,
  });

  final StudyWord word;
  final bool showMeaning;
  final bool isMastered;
  final VoidCallback onToggleMeaning;
  final VoidCallback onToggleMastered;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MemoryCard(
              word: word,
              showMeaning: showMeaning,
              onTap: onToggleMeaning,
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                IconButton.filledTonal(
                  tooltip: '上一张',
                  onPressed: onPrevious,
                  icon: const Icon(Icons.arrow_back),
                ),
                FilledButton.icon(
                  onPressed: onToggleMeaning,
                  icon: Icon(
                    showMeaning ? Icons.visibility_off : Icons.visibility,
                  ),
                  label: Text(showMeaning ? '隐藏释义' : '查看释义'),
                ),
                OutlinedButton.icon(
                  onPressed: onToggleMastered,
                  icon: Icon(
                    isMastered
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),
                  label: Text(isMastered ? '取消掌握' : '标记掌握'),
                ),
                IconButton.filledTonal(
                  tooltip: '下一张',
                  onPressed: onNext,
                  icon: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  const _MemoryCard({
    required this.word,
    required this.showMeaning,
    required this.onTap,
  });

  final StudyWord word;
  final bool showMeaning;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1).animate(animation),
              child: child,
            ),
          );
        },
        child: Container(
          key: ValueKey('${word.word}-$showMeaning'),
          constraints: const BoxConstraints(minHeight: 320),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: showMeaning
                ? colorScheme.secondaryContainer
                : word.accentColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: showMeaning ? _MeaningFace(word: word) : _WordFace(word: word),
        ),
      ),
    );
  }
}

class _WordFace extends StatelessWidget {
  const _WordFace({required this.word});

  final StudyWord word;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(word.icon, size: 64, color: Colors.white),
        const SizedBox(height: 18),
        Text(
          word.word,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          word.phonetic,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          '点击卡片或按钮查看中文释义',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _MeaningFace extends StatelessWidget {
  const _MeaningFace({required this.word});

  final StudyWord word;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(word.icon, color: colorScheme.secondary),
            const SizedBox(width: 10),
            Text(
              word.tag,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colorScheme.secondary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Text(
          word.meaning,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: colorScheme.onSecondaryContainer,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          word.example,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: colorScheme.onSecondaryContainer,
          ),
        ),
      ],
    );
  }
}

class _WordTray extends StatelessWidget {
  const _WordTray({
    required this.words,
    required this.selectedIndex,
    required this.masteredWords,
    required this.onSelected,
  });

  final List<StudyWord> words;
  final int selectedIndex;
  final Set<String> masteredWords;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '单词清单',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            for (var index = 0; index < words.length; index++)
              _WordListItem(
                word: words[index],
                isSelected: selectedIndex == index,
                isMastered: masteredWords.contains(words[index].word),
                onTap: () => onSelected(index),
              ),
          ],
        ),
      ),
    );
  }
}

class _WordListItem extends StatelessWidget {
  const _WordListItem({
    required this.word,
    required this.isSelected,
    required this.isMastered,
    required this.onTap,
  });

  final StudyWord word;
  final bool isSelected;
  final bool isMastered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected
                ? colorScheme.primaryContainer
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: word.accentColor,
                foregroundColor: Colors.white,
                child: Icon(word.icon, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      word.word,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      word.tag,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                isMastered ? Icons.check_circle : Icons.chevron_right,
                color: isMastered ? colorScheme.primary : colorScheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
