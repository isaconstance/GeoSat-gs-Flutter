import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int currentPage = 0;

  final List<Map<String, String>> introData = [
    {
      'image': 'images/intro_1.png',
      'title': 'Receba alertas clímaticos da sua região',
      'description':
          'Informações em tempo real para proteger você e sua família',
    },

    {
      'image': 'images/intro_2.png',
      'title': 'Monitoramento em tempo real',
      'description': 'Acompanhe riscos e eventos climáticos próximos a você',
    },

    {
      'image': 'images/intro_3.png',
      'title': 'Alertas instantâneos.',
      'description':
          'Seja notificado imediatamente sobre situações de emergência',
    },
  ];

  void nextPage() {
    setState(() {
      if (currentPage < introData.length - 1) {
        currentPage++;
      }
    });
  }

  void previousPage() {
    setState(() {
      if (currentPage > 0) {
        currentPage--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  child: Text(
                    'Pular',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  onTap: () {
                    Navigator.pushReplacementNamed(context, "/home");
                  },
                ),
              ),

              const Spacer(),

              Image.asset(introData[currentPage]['image']!, height: 180),

              const SizedBox(height: 40),

              Text(
                introData[currentPage]['title']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0B163F),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                introData[currentPage]['description']!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  introData.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: currentPage == index ? 20 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? Colors.blue
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: currentPage == 0 ? null : previousPage,
                      child: const Text(
                        'Voltar',
                        style: TextStyle(color: Color(0xFF2563EB)),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        if (currentPage == introData.length - 1) {
                          Navigator.pushNamed(context, '/home');
                        } else {
                          nextPage();
                        }
                      },

                      child: Text(
                        currentPage == introData.length - 1
                            ? 'Começar'
                            : 'Próximo',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
