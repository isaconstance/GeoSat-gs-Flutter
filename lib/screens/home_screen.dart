import 'package:flutter/material.dart';
import '../widgets/action_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  bool alertaAtivo = true;

  void alterarStatus() {
    setState(() {
      alertaAtivo = !alertaAtivo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF001B44),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

            
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  const Row(
                    children: [

                      Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 20,
                      ),

                      SizedBox(width: 4),

                      Text(
                        'São Paulo - SP',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  IconButton(
                    onPressed: alterarStatus,
                    icon: const Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE8A3),
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Row(
                  children: [

                    const Icon(
                      Icons.warning_amber_rounded,
                      color: Colors.orange,
                      size: 40,
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          const Text(
                            'Status da região',
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            alertaAtivo
                                ? 'Atenção'
                                : 'Seguro',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          Text(
                            alertaAtivo
                                ? 'Chance de chuva forte hoje.'
                                : 'Nenhum risco detectado.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              const Text(
                'Acesse as funções',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              /// CARDS
              GestureDetector(
                child: const ActionCard(
                  icon: Icons.notifications,
                  iconColor: Colors.blue,
                  title: 'Ver Alertas',
                  subtitle:
                      'Veja os alertas ativos',
                ),
                onTap: () {
                  Navigator.pushNamed(
                    context, 
                    '/alertas'
                  );
                },
              ),

              GestureDetector(
                child: const ActionCard(
                  icon: Icons.shield,
                  iconColor: Colors.green,
                  title: 'Dicas de Prevenção',
                  subtitle:
                      'Orientações de segurança',
                ),
                onTap: () {
                  Navigator.pushNamed(
                    context, 
                    '/dicas'
                  );
                },
              ),

              GestureDetector(
                child: const ActionCard(
                  icon: Icons.call,
                  iconColor: Colors.red,
                  title: 'Emergência',
                  subtitle:
                      'Peça ajuda rapidamente',
                ),
                onTap: () {
                  Navigator.pushNamed(
                    context, 
                    '/emergencia'
                  );
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Último alerta',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: const Row(
                  children: [

                    Icon(
                      Icons.cloud,
                      color: Colors.blue,
                      size: 36,
                    ),

                    SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Text(
                            'Chuva Forte',
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          Text(
                            'Nível: Alto',
                            style: TextStyle(
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Text('Hoje, 10:30'),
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