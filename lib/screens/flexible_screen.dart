import 'package:flutter/material.dart';

class FlexibleScreen extends StatelessWidget {
  const FlexibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flexible & Expanded Demo'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Información sobre Flexible y Expanded
              _buildInfoCard(context),
            const SizedBox(height: 20),
            
            // Ejemplo 1: Flexible vs Expanded
            _buildFlexibleVsExpandedExample(),
            const SizedBox(height: 20),
            
            // Ejemplo 2: Diferentes flex values
            _buildFlexValuesExample(),
            const SizedBox(height: 20),
            
            // Ejemplo 3: FractionallySizedBox
            _buildFractionallySizedBoxExample(),
            const SizedBox(height: 20),
            
              // Ejemplo 4: Combinación práctica
              _buildPracticalExample(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Flexible vs Expanded vs FractionallySizedBox',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '• Flexible: Ocupa espacio disponible, pero puede ser menor\n'
              '• Expanded: Debe ocupar todo el espacio disponible\n'
              '• FractionallySizedBox: Usa un porcentaje del espacio padre\n'
              '• Flex: Controla la proporción de espacio distribuido',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlexibleVsExpandedExample() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ejemplo 1: Flexible vs Expanded',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Fila con Flexible
            Container(
              height: 60,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    color: Colors.red.withOpacity(0.3),
                    child: const Center(child: Text('Fijo')),
                  ),
                  Flexible(
                    child: Container(
                      color: Colors.blue.withOpacity(0.3),
                      child: const Center(child: Text('Flexible')),
                    ),
                  ),
                  Container(
                    width: 80,
                    color: Colors.red.withOpacity(0.3),
                    child: const Center(child: Text('Fijo')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text('↑ Con Flexible (puede ser más pequeño)', style: TextStyle(fontSize: 12)),
            
            const SizedBox(height: 16),
            
            // Fila con Expanded
            Container(
              height: 60,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    color: Colors.red.withOpacity(0.3),
                    child: const Center(child: Text('Fijo')),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.green.withOpacity(0.3),
                      child: const Center(child: Text('Expanded')),
                    ),
                  ),
                  Container(
                    width: 80,
                    color: Colors.red.withOpacity(0.3),
                    child: const Center(child: Text('Fijo')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text('↑ Con Expanded (ocupa todo el espacio)', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildFlexValuesExample() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ejemplo 2: Diferentes valores de Flex',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            Container(
              height: 60,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.red.withOpacity(0.5),
                      child: const Center(child: Text('Flex: 1')),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.green.withOpacity(0.5),
                      child: const Center(child: Text('Flex: 2')),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: Colors.blue.withOpacity(0.5),
                      child: const Center(child: Text('Flex: 3')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text('↑ Proporción 1:2:3 (total = 6 partes)', style: TextStyle(fontSize: 12)),
            
            const SizedBox(height: 16),
            
            Container(
              height: 60,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.orange.withOpacity(0.5),
                      child: const Center(child: Text('Flex: 2')),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.purple.withOpacity(0.5),
                      child: const Center(child: Text('Flex: 1')),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.teal.withOpacity(0.5),
                      child: const Center(child: Text('Flex: 2')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text('↑ Proporción 2:1:2 (total = 5 partes)', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildFractionallySizedBoxExample() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ejemplo 3: FractionallySizedBox',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Contenedor padre para demostrar FractionallySizedBox
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 2),
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.withOpacity(0.1),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FractionallySizedBox(
                    widthFactor: 0.8,
                    child: Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Text('80% del ancho', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.6,
                    child: Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Text('60% del ancho', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.4,
                    child: Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Text('40% del ancho', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text('↑ FractionallySizedBox con diferentes widthFactor', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildPracticalExample() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ejemplo 4: Layout de Aplicación Práctica',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Simulación de una app con header, content y footer
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  // Header fijo
                  Container(
                    height: 60,
                    color: Colors.blue.withOpacity(0.3),
                    child: const Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Center(child: Text('Menu')),
                        ),
                        Expanded(
                          flex: 3,
                          child: Center(child: Text('Título de la App')),
                        ),
                        Expanded(
                          flex: 1,
                          child: Center(child: Text('Perfil')),
                        ),
                      ],
                    ),
                  ),
                  
                  // Contenido principal (expansible)
                  Expanded(
                    child: Container(
                      color: Colors.green.withOpacity(0.1),
                      child: Row(
                        children: [
                          // Sidebar
                          Flexible(
                            flex: 1,
                            child: Container(
                              color: Colors.purple.withOpacity(0.3),
                              child: const Center(child: Text('Sidebar\n(Flexible)')),
                            ),
                          ),
                          
                          // Contenido principal
                          Expanded(
                            flex: 3,
                            child: Container(
                              color: Colors.green.withOpacity(0.3),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('Contenido Principal'),
                                  const SizedBox(height: 16),
                                  FractionallySizedBox(
                                    widthFactor: 0.7,
                                    child: Container(
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withOpacity(0.7),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Center(child: Text('Botón (70% ancho)')),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Footer fijo
                  Container(
                    height: 50,
                    color: Colors.orange.withOpacity(0.3),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text('Home'),
                        Text('Search'),
                        Text('Favorites'),
                        Text('Profile'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '↑ Layout combinando Flexible, Expanded y FractionallySizedBox',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}