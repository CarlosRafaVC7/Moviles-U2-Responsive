import 'package:flutter/material.dart';

class MediaQueryScreen extends StatelessWidget {
  const MediaQueryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Media Query Demo'),
        backgroundColor: const Color(0xFF003865),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Información del dispositivo
              _buildInfoCard(context, mediaQuery),
              const SizedBox(height: 20),
              
              // Ejemplo de imagen responsive
              _buildResponsiveImage(context),
              const SizedBox(height: 20),
              
              // Texto adaptive
              _buildResponsiveText(context),
              const SizedBox(height: 20),
              
              // Botón que cambia según el tamaño
              _buildResponsiveButton(context),
              
              // Ejemplo con AspectRatio
              const SizedBox(height: 20),
              _buildAspectRatioExample(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, MediaQueryData mediaQuery) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MediaQuery Information',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003865),
              ),
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Ancho:', '${mediaQuery.size.width.toStringAsFixed(1)} px'),
            _buildInfoRow('Alto:', '${mediaQuery.size.height.toStringAsFixed(1)} px'),
            _buildInfoRow('Orientación:', mediaQuery.orientation.name),
            _buildInfoRow('Pixel Ratio:', mediaQuery.devicePixelRatio.toStringAsFixed(2)),
            _buildInfoRow('Top Padding:', '${mediaQuery.padding.top.toStringAsFixed(1)} px'),
            _buildInfoRow('Bottom Padding:', '${mediaQuery.padding.bottom.toStringAsFixed(1)} px'),
            _buildInfoRow('Tipo de Pantalla:', _getScreenType(mediaQuery.size.width)),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  String _getScreenType(double width) {
    if (width < 600) return 'Móvil';
    if (width < 1024) return 'Tablet';
    return 'Desktop';
  }

  Widget _buildResponsiveImage(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final imageSize = screenWidth < 600 ? screenWidth * 0.8 : 200.0;
    
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Imagen Responsive',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: imageSize,
              height: imageSize,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                border: Border.all(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image,
                    size: imageSize * 0.3,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${imageSize.toInt()}x${imageSize.toInt()}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Text(
                    screenWidth < 600 ? '80% del ancho' : 'Tamaño fijo',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveText(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final fontSize = screenWidth < 600 ? 14.0 : screenWidth < 1024 ? 16.0 : 18.0;
    final columns = screenWidth < 600 ? 1 : 2;
    
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Texto Adaptativo',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tamaño de fuente: ${fontSize.toInt()}px',
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 8),
            if (columns == 1)
              Text(
                'Este texto se muestra en una columna en pantallas pequeñas. El tamaño de fuente se ajusta automáticamente según el ancho de la pantalla.',
                style: TextStyle(fontSize: fontSize),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'En pantallas más grandes, el texto se divide en dos columnas para una mejor legibilidad.',
                      style: TextStyle(fontSize: fontSize),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Esta es la segunda columna que solo aparece en tablets y desktops.',
                      style: TextStyle(fontSize: fontSize),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveButton(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Botón Responsive',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (isSmallScreen)
              // En móviles: botón que ocupa todo el ancho
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showMessage(context, 'Botón móvil presionado'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: const Icon(Icons.touch_app),
                  label: const Text('Botón Móvil (Ancho Completo)'),
                ),
              )
            else
              // En tablets/desktop: botones en fila
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _showMessage(context, 'Botón 1 presionado'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.thumb_up),
                    label: const Text('Botón 1'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _showMessage(context, 'Botón 2 presionado'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.star),
                    label: const Text('Botón 2'),
                  ),
                ],
              ),
            const SizedBox(height: 8),
            Text(
              isSmallScreen 
                  ? 'Pantalla pequeña: 1 botón ancho'
                  : 'Pantalla grande: 2 botones en fila',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAspectRatioExample(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AspectRatio con MediaQuery',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text('Ancho de pantalla: ${screenWidth.toInt()}px'),
            const SizedBox(height: 16),
            if (screenWidth < 600)
              // En móvil: AspectRatio 4:3
              AspectRatio(
                aspectRatio: 4/3,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF003865).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF003865)),
                  ),
                  child: const Center(
                    child: Text(
                      'AspectRatio 4:3\n(Móvil)',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              )
            else
              // En tablet/desktop: AspectRatio 16:9
              AspectRatio(
                aspectRatio: 16/9,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8A800).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFF8A800)),
                  ),
                  child: const Center(
                    child: Text(
                      'AspectRatio 16:9\n(Tablet/Desktop)',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}