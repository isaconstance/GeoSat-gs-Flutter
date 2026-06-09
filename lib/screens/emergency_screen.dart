import 'package:flutter/material.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() =>
      _EmergencyScreenState();
}

class _EmergencyScreenState
    extends State<EmergencyScreen> {

  bool ajudaSolicitada = false;

  void solicitarAjuda() {
    setState(() {
      ajudaSolicitada = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Emergência"),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFF001B44),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [

             
              /*Row(
                children: [

                  const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        'Emergência',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 24),
                ],
              ),*/

              const SizedBox(height: 40),

              Icon(
                ajudaSolicitada
                    ? Icons.check_circle
                    : Icons.warning_amber_rounded,
                size: 100,
                color: ajudaSolicitada
                    ? Colors.green
                    : Colors.redAccent,
              ),

              const SizedBox(height: 20),

              Text(
                ajudaSolicitada
                    ? 'Ajuda solicitada!'
                    : 'Precisa de ajuda?',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                ajudaSolicitada
                    ? 'As equipes foram notificadas.'
                    : 'Solicite suporte rapidamente em caso de emergência.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ajudaSolicitada
                      ? null
                      : solicitarAjuda,

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.red,
                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 18,
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),

                  child: Text(
                    ajudaSolicitada
                        ? 'Ajuda Enviada'
                        : 'Solicitar Ajuda',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Contatos úteis',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              contatoTile(
                Icons.local_police,
                'Polícia',
                '190',
              ),

              contatoTile(
                Icons.local_fire_department,
                'Bombeiros',
                '193',
              ),

              contatoTile(
                Icons.local_hospital,
                'SAMU',
                '192',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget contatoTile(
    IconData icon,
    String nome,
    String numero,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.red,
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              nome,
              style: const TextStyle(
                fontWeight:
                    FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          Text(
            numero,
            style: const TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}