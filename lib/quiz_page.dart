import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;

  // قائمة الأسئلة مع خيارات متعددة
  final List<Map<String, dynamic>> questions = const [
    {
      "question": "البتراء تُعرف باسم المدينة الوردية، وهي من عجائب الدنيا السبع. ما لون صخورها الأساسي؟",
      "options": ["أحمر", "أصفر", "أبيض"],
      "answer": "أحمر",
    },
    {
      "question": "جرش مدينة رومانية قديمة، ما الذي تشتهر به؟",
      "options": ["المسارح والأعمدة", "الشواطئ", "الحدائق المائية"],
      "answer": "المسارح والأعمدة",
    },
    {
      "question": "العقبة تقع على البحر الأحمر، وهي مشهورة بـ:",
      "options": ["الغوص والشواطئ", "الجبال الشاهقة", "الآثار الرومانية"],
      "answer": "الغوص والشواطئ",
    },
    {
      "question": "مادبا مشهورة بـ:",
      "options": ["الفسيفساء القديمة", "البازارات التقليدية", "المتاحف العلمية"],
      "answer": "الفسيفساء القديمة",
    },
    {
      "question": "دير علا موقع أثري معروف بـ:",
      "options": ["النقوش والآثار التاريخية", "الشلالات", "المتاحف الحديثة"],
      "answer": "النقوش والآثار التاريخية",
    },
  ];

  void checkAnswer(String selectedOption) {
    if (selectedOption == questions[currentQuestion]["answer"]) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      // عرض النتيجة النهائية بعد آخر سؤال
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("النتيجة النهائية"),
          content: Text("لقد حصلت على $score من ${questions.length}"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  score = 0;
                  currentQuestion = 0; // إعادة الكويز
                });
              },
              child: const Text("إعادة المحاولة"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[currentQuestion];
    return Scaffold(
      appBar: AppBar(
        title: const Text("اختبر معلوماتك"),
        backgroundColor: const Color.fromARGB(255, 243, 158, 1),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              q["question"],
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ...List.generate(
              q["options"].length,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 241, 137, 1),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () => checkAnswer(q["options"][index]),
                  child: Text(q["options"][index],
                      style: const TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
