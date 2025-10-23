import 'package:flutter/material.dart';

class LayoutBuilderScreen extends StatelessWidget {
  const LayoutBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LayoutBuilder Demo'),
        backgroundColor: const Color(0xFFF8A800),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Información sobre LayoutBuilder
              _buildInfoCard(context),
              const SizedBox(height: 20),
              
              // Ejemplo de contenido adaptativo
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: _buildAdaptiveLayout(),
              ),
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
              'LayoutBuilder vs MediaQuery',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFFF8A800),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '• MediaQuery: Información del dispositivo completo\n'
              '• LayoutBuilder: Restricciones del widget padre\n'
              '• Útil para widgets reutilizables y adaptativos',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdaptiveLayout() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determinar el tipo de layout basado en las restricciones
        final availableWidth = constraints.maxWidth;
        final availableHeight = constraints.maxHeight;
        
        return Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header con información de restricciones
                _buildConstraintsInfo(context, constraints),
                const SizedBox(height: 20),
                
                // Contenido adaptativo
                Expanded(
                  child: _buildResponsiveContent(availableWidth, availableHeight),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildConstraintsInfo(BuildContext context, BoxConstraints constraints) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Restricciones Actuales:',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          Text('Ancho disponible: ${constraints.maxWidth.toStringAsFixed(1)} px'),
          Text('Alto disponible: ${constraints.maxHeight.toStringAsFixed(1)} px'),
          Text('Layout elegido: ${_getLayoutType(constraints.maxWidth)}'),
        ],
      ),
    );
  }

  String _getLayoutType(double width) {
    if (width < 600) return 'Móvil (Vertical)';
    return 'Horizontal (Fila)';
  }

  Widget _buildResponsiveContent(double width, double height) {
    if (width < 600) {
      // Layout móvil: todo en vertical
      return _buildMobileLayout();
    } else {
      // Layout horizontal para pantallas grandes
      return _buildTabletLayout();
    }
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildSectionTitle('Layout Móvil', const Color(0xFF003865)),
        const SizedBox(height: 12),
        _buildCard('Imagen', Icons.image, const Color(0xFF003865), true),
        const SizedBox(height: 8),
        _buildCard('Título', Icons.title, const Color(0xFFF8A800), true),
        const SizedBox(height: 8),
        _buildCard('Descripción', Icons.description, Colors.grey, true),
        const SizedBox(height: 8),
        _buildCard('Botones', Icons.touch_app, Colors.green, true),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Column(
      children: [
        _buildSectionTitle('Layout Horizontal', const Color(0xFFF8A800)),
        const SizedBox(height: 12),
        Expanded(
          child: Row(
            children: [
              // Columna izquierda
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    Expanded(child: _buildCard('Imagen', Icons.image, const Color(0xFF003865), false)),
                    const SizedBox(height: 8),
                    Expanded(child: _buildCard('Info', Icons.info, Colors.grey, false)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Columna derecha
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    Expanded(child: _buildCard('Título', Icons.title, const Color(0xFFF8A800), false)),
                    const SizedBox(height: 8),
                    Expanded(child: _buildCard('Botones', Icons.touch_app, Colors.green, false)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }



  Widget _buildSectionTitle(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCard(String title, IconData icon, Color color, bool isFullWidth) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 32,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}