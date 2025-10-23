import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'media_query_screen.dart';
import 'layout_builder_screen.dart';
import 'orientation_builder_screen.dart';
import 'flexible_screen.dart';
import 'responsive_framework_screen.dart';
import 'aspect_ratio_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Responsiveness in Flutter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF003865),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header con información del dispositivo
              _buildDeviceInfoCard(context),
              const SizedBox(height: 24),
              
              // Grid de botones responsivos
              _buildResponsiveGrid(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceInfoCard(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    final breakpoint = ResponsiveBreakpoints.of(context).breakpoint;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información del Dispositivo',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003865),
              ),
            ),
            const SizedBox(height: 12),
            Text('Dimensiones: ${size.width.toInt()} x ${size.height.toInt()}'),
            Text('Orientación: ${orientation.name}'),
            Text('Breakpoint: ${breakpoint.name}'),
            Text('Tipo: ${_getDeviceType(context)}'),
          ],
        ),
      ),
    );
  }

  String _getDeviceType(BuildContext context) {
    if (ResponsiveBreakpoints.of(context).isMobile) return 'Móvil';
    if (ResponsiveBreakpoints.of(context).isTablet) return 'Tablet';
    if (ResponsiveBreakpoints.of(context).isDesktop) return 'Desktop';
    return 'Desconocido';
  }

  Widget _buildResponsiveGrid(BuildContext context) {
    final crossAxisCount = ResponsiveValue<int>(
      context,
      defaultValue: 1, // Mobile: 1 columna
      conditionalValues: [
        const Condition.equals(name: TABLET, value: 2), // Tablet: 2 columnas
        const Condition.equals(name: DESKTOP, value: 3), // Desktop: 3 columnas
      ],
    ).value;

    final buttons = [
      _ResponsiveButton(
        title: 'Media Query',
        subtitle: 'Consultas de medios CSS-like',
        icon: Icons.phone_android,
        color: const Color(0xFF003865),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MediaQueryScreen()),
        ),
      ),
      _ResponsiveButton(
        title: 'LayoutBuilder',
        subtitle: 'Construcción basada en restricciones',
        icon: Icons.view_module,
        color: const Color(0xFFF8A800),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LayoutBuilderScreen()),
        ),
      ),
      _ResponsiveButton(
        title: 'OrientationBuilder',
        subtitle: 'Adaptación por orientación',
        icon: Icons.screen_rotation,
        color: Colors.deepOrange,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const OrientationBuilderScreen()),
        ),
      ),
      _ResponsiveButton(
        title: 'Flexible & Expanded',
        subtitle: 'Widgets flexibles y expandidos',
        icon: Icons.fit_screen,
        color: Colors.green,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const FlexibleScreen()),
        ),
      ),
      _ResponsiveButton(
        title: 'Responsive Framework',
        subtitle: 'Framework completo responsive',
        icon: Icons.dashboard,
        color: Colors.purple,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ResponsiveFrameworkScreen()),
        ),
      ),
      _ResponsiveButton(
        title: 'FractionallySizedBox',
        subtitle: 'Tamaños proporcionales',
        icon: Icons.crop_free,
        color: const Color(0xFFF8A800), // Color secundario
        onTap: () => _showFractionallyDemo(context),
      ),
      _ResponsiveButton(
        title: 'AspectRatio',
        subtitle: 'Proporciones constantes',
        icon: Icons.aspect_ratio,
        color: Colors.indigo,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AspectRatioScreen()),
        ),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: ResponsiveValue<double>(
          context,
          defaultValue: 1.0, // Mobile
          conditionalValues: [
            const Condition.equals(name: TABLET, value: 1.1),
            const Condition.equals(name: DESKTOP, value: 1.2),
          ],
        ).value,
      ),
      itemCount: buttons.length,
      itemBuilder: (context, index) => buttons[index],
    );
  }

  void _showFractionallyDemo(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('FractionallySizedBox Demo'),
          content: SizedBox(
            width: screenWidth * 0.8,
            height: 300,
            child: Column(
              children: [
                Text('Pantalla: ${screenWidth.toInt()}px de ancho'),
                const SizedBox(height: 8),
                const Text('Contenedores usando FractionallySizedBox:'),
                const SizedBox(height: 16),
                Expanded(
                  child: Column(
                    children: [
                      FractionallySizedBox(
                        widthFactor: 1.0, // 100% del ancho disponible
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xFF003865).withOpacity(0.3),
                            border: Border.all(color: const Color(0xFF003865), width: 2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Center(
                            child: Text(
                              '100% del ancho',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF003865)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      FractionallySizedBox(
                        widthFactor: 0.8, // 80% del ancho disponible
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8A800).withOpacity(0.3),
                            border: Border.all(color: const Color(0xFFF8A800), width: 2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Center(
                            child: Text(
                              '80% del ancho',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFF8A800)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      FractionallySizedBox(
                        widthFactor: 0.5, // 50% del ancho disponible
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.3),
                            border: Border.all(color: Colors.green, width: 2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Center(
                            child: Text(
                              '50% del ancho',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      FractionallySizedBox(
                        widthFactor: 0.3, // 30% del ancho disponible
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.deepOrange.withOpacity(0.3),
                            border: Border.all(color: Colors.deepOrange, width: 2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Center(
                            child: Text(
                              '30%',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepOrange),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }


}

class _ResponsiveButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ResponsiveButton({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: ResponsiveValue<double>(
                  context,
                  defaultValue: 32, // Mobile
                  conditionalValues: [
                    const Condition.equals(name: TABLET, value: 40), // Tablet
                    const Condition.equals(name: DESKTOP, value: 48), // Desktop
                  ],
                ).value,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}