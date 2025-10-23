import 'package:flutter/material.dart';

class OrientationBuilderScreen extends StatelessWidget {
  const OrientationBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OrientationBuilder Demo'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header con información de orientación
                  _buildOrientationInfo(context, orientation),
                  const SizedBox(height: 20),
                  
                  // Contenido que cambia según orientación
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: _buildOrientationContent(orientation),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrientationInfo(BuildContext context, Orientation orientation) {
    final isPortrait = orientation == Orientation.portrait;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isPortrait ? Icons.stay_current_portrait : Icons.stay_current_landscape,
                  color: Colors.deepOrange,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  'Orientación: ${isPortrait ? 'Vertical' : 'Horizontal'}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Rota tu dispositivo para ver cómo cambia el layout automáticamente.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrientationContent(Orientation orientation) {
    final isPortrait = orientation == Orientation.portrait;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: isPortrait ? _buildPortraitLayout() : _buildLandscapeLayout(),
      ),
    );
  }

  Widget _buildPortraitLayout() {
    return Column(
      children: [
        // Header para modo vertical
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF003865).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF003865).withOpacity(0.3)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.smartphone, color: Color(0xFF003865), size: 20),
              SizedBox(width: 8),
              Text(
                'Modo Vertical',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003865),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        
        // Contenido simple en columna
        _buildContentCard('Imagen', Icons.image, const Color(0xFF003865), 80),
        const SizedBox(height: 8),
        _buildContentCard('Título', Icons.title, const Color(0xFFF8A800), 60),
        const SizedBox(height: 8),
        _buildContentCard('Descripción', Icons.description, Colors.grey, 60),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _buildContentCard('Like', Icons.thumb_up, Colors.green, 40)),
            const SizedBox(width: 4),
            Expanded(child: _buildContentCard('Share', Icons.share, Colors.blue, 40)),
            const SizedBox(width: 4),
            Expanded(child: _buildContentCard('Save', Icons.bookmark, Colors.red, 40)),
          ],
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout() {
    return Column(
      children: [
        // Header para modo horizontal
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF8A800).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFF8A800).withOpacity(0.3)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.tablet_mac, color: Color(0xFFF8A800), size: 20),
              SizedBox(width: 8),
              Text(
                'Modo Horizontal',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF8A800),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        
        // Contenido simple en fila
        Expanded(
          child: Row(
            children: [
              // Panel izquierdo
              Expanded(
                flex: 1,
                child: _buildContentCard('Imagen', Icons.image, const Color(0xFF003865), null),
              ),
              const SizedBox(width: 8),
              
              // Panel derecho
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Expanded(child: _buildContentCard('Título', Icons.title, const Color(0xFFF8A800), null)),
                    const SizedBox(height: 4),
                    Expanded(child: _buildContentCard('Descripción', Icons.description, Colors.grey, null)),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _buildContentCard('Like', Icons.thumb_up, Colors.green, null)),
                          const SizedBox(width: 4),
                          Expanded(child: _buildContentCard('Share', Icons.share, Colors.blue, null)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContentCard(String title, IconData icon, Color color, double? height) {
    return Container(
      height: height,
      width: double.infinity,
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
            size: height != null ? (height * 0.3).clamp(20, 50) : 32,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: height != null ? (height * 0.1).clamp(10, 16) : 14,
            ),
          ),
        ],
      ),
    );
  }
}