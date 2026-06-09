import 'package:flutter/material.dart';
import '../widgets/section_card.dart';

class PreventionScreen extends StatelessWidget {
  const PreventionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dicas de Prevenção"),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [

              /*Row(
                children: [

                  const Icon(Icons.arrow_back),

                  const Expanded(
                    child: Center(
                      child: Text(
                        'Dicas de Prevenção',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 24),
                ],
              ),*/

              const SizedBox(height: 22),

              const Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      SectionCard(
                        icon: Icons.thunderstorm,
                        iconColor: Colors.orange,
                        title: 'Chuvas Fortes',
                        description:
                            'Evite áreas alagadas e permaneça em local seguro.',
                      ),

                      SectionCard(
                        icon: Icons.air,
                        iconColor: Colors.blue,
                        title: 'Ventos Fortes',
                        description:
                            'Evite árvores, postes e estruturas frágeis.',
                      ),

                      SectionCard(
                        icon: Icons.thermostat,
                        iconColor: Colors.red,
                        title: 'Calor Extremo',
                        description:
                            'Beba bastante água e evite exposição ao sol.',
                      ),

                      SectionCard(
                        icon: Icons.flood,
                        iconColor: Colors.green,
                        title: 'Alagamentos',
                        description:
                            'Procure regiões altas e evite atravessar enchentes.',
                      ),

                      SectionCard(
                        icon: Icons.water_drop,
                        iconColor: Colors.lightBlue,
                        title: 'Baixa Umidade',
                        description:
                            'Mantenha-se hidratado e evite exercícios intensos.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}