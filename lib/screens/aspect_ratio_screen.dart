import 'package:flutter/material.dart';

class AspectRatioScreen extends StatelessWidget {
  const AspectRatioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AspectRatio Demo'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Información sobre AspectRatio
              _buildInfoCard(context),
              const SizedBox(height: 20),
              
              // Ejemplos de diferentes AspectRatio
              _buildAspectRatioExamples(context),
              const SizedBox(height: 20),
              
              // AspectRatio responsive
              _buildResponsiveAspectRatio(context),
              const SizedBox(height: 20),
              
              // Comparación con otros widgets
              _buildComparisonExample(context),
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
              'AspectRatio Widget',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'AspectRatio mantiene una proporción constante entre ancho y alto:\n\n'
              '• aspectRatio: 1.0 = Cuadrado (1:1)\n'
              '• aspectRatio: 16/9 = Widescreen (16:9)\n'
              '• aspectRatio: 4/3 = Tradicional (4:3)\n'
              '• aspectRatio: 0.75 = Vertical (3:4)\n\n'
              'Útil para videos, imágenes y cards consistentes.',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAspectRatioExamples(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Diferentes Proporciones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Grid de diferentes aspectRatios
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildAspectRatioCard('1:1\nCuadrado', 1.0, const Color(0xFF003865)),
                _buildAspectRatioCard('16:9\nWidescreen', 16/9, const Color(0xFFF8A800)),
                _buildAspectRatioCard('4:3\nTradicional', 4/3, Colors.green),
                _buildAspectRatioCard('3:4\nVertical', 3/4, Colors.deepOrange),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAspectRatioCard(String title, double aspectRatio, Color color) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color, width: 2),
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveAspectRatio(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final orientation = MediaQuery.of(context).orientation;
    
    // Cambiar aspectRatio según el dispositivo
    double aspectRatio;
    String description;
    Color color;
    
    if (screenWidth < 600) {
      aspectRatio = 1.0; // Cuadrado en móvil
      description = 'Móvil: AspectRatio 1:1 (Cuadrado)';
      color = const Color(0xFF003865);
    } else if (orientation == Orientation.landscape) {
      aspectRatio = 21/9; // Ultra wide en landscape
      description = 'Landscape: AspectRatio 21:9 (Ultra Wide)';
      color = const Color(0xFFF8A800);
    } else {
      aspectRatio = 16/9; // Widescreen en portrait tablet
      description = 'Tablet Portrait: AspectRatio 16:9';
      color = Colors.green;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AspectRatio Responsive',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            Text(
              'Ancho: ${screenWidth.toInt()}px | Orientación: ${orientation.name}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            
            AspectRatio(
              aspectRatio: aspectRatio,
              child: Container(
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color, width: 3),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.aspect_ratio,
                      size: 48,
                      color: color,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'AspectRatio\n${aspectRatio.toStringAsFixed(2)}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonExample(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Comparación: AspectRatio vs Container',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                // Sin AspectRatio - se deforma
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Sin AspectRatio',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red),
                        ),
                        child: const Center(
                          child: Text(
                            'Se deforma\nsegún el espacio\ndisponible',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Con AspectRatio - mantiene proporción
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Con AspectRatio',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      AspectRatio(
                        aspectRatio: 1.0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green),
                          ),
                          child: const Center(
                            child: Text(
                              'Mantiene\nproporción\n1:1',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '💡 Tip: AspectRatio es perfecto para elementos que deben mantener su proporción '
                'sin importar el tamaño del contenedor padre, como videos, thumbnails, o cards.',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}