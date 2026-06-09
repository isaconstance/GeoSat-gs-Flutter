import 'package:flutter/material.dart';
import '../widgets/alert_card.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() =>
      _AlertsScreenState();
}

class _AlertsScreenState
    extends State<AlertsScreen> {

  String filtro = 'Todos';

  Widget filtroButton(String nome) {
    final bool ativo = filtro == nome;

    return GestureDetector(
      onTap: () {
        setState(() {
          filtro = nome;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: ativo
              ? const Color(0xFF2563EB)
              : Colors.grey.shade200,
          borderRadius:
              BorderRadius.circular(12),
        ),

        child: Text(
          nome,
          style: TextStyle(
            color:
                ativo ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alertas"),
        centerTitle: true,
      ),
      backgroundColor:
          const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [

              // Row(
              //   children: [

              //     const Icon(Icons.arrow_back),

              //     const Expanded(
              //       child: Center(
              //         child: Text(
              //           'Alertas',
              //           style: TextStyle(
              //             fontSize: 20,
              //             fontWeight:
              //                 FontWeight.bold,
              //           ),
              //         ),
              //       ),
              //     ),

              //     const SizedBox(width: 20),
              //   ],
              // ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 8,
                alignment: WrapAlignment.center,
                children: [

                  filtroButton('Todos'),
                  filtroButton('Alto'),
                  filtroButton('Médio'),
                  filtroButton('Baixo'),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: ListView(
                  children: const [

                    AlertCard(
                      icon: Icons.cloud,
                      iconColor: Colors.blue,
                      title: 'Chuva Forte',
                      level: 'Alto',
                      levelColor: Colors.red,
                      time: 'Hoje, 10:30',
                    ),

                    AlertCard(
                      icon: Icons.air,
                      iconColor: Colors.orange,
                      title: 'Rajadas de vento',
                      level: 'Médio',
                      levelColor: Colors.orange,
                      time: 'Hoje, 09:15',
                    ),

                    AlertCard(
                      icon:
                          Icons.thermostat,
                      iconColor: Colors.red,
                      title: 'Calor Extremo',
                      level: 'Alto',
                      levelColor: Colors.red,
                      time: 'Hoje, 08:45',
                    ),

                    AlertCard(
                      icon: Icons.flood,
                      iconColor: Colors.green,
                      title:
                          'Risco de alagamento',
                      level: 'Médio',
                      levelColor:
                          Colors.orange,
                      time: 'Hoje, 18:20',
                    ),

                    AlertCard(
                      icon: Icons.water_drop,
                      iconColor: Colors.blue,
                      title:
                          'Baixa Umidade',
                      level: 'Baixo',
                      levelColor:
                          Colors.green,
                      time: 'Hoje, 16:10',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}