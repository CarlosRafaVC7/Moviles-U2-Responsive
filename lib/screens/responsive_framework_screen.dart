import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ResponsiveFrameworkScreen extends StatelessWidget {
  const ResponsiveFrameworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Framework Demo'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Información del framework
            _buildFrameworkInfo(context),
            const SizedBox(height: 20),
            
            // Ejemplo de ResponsiveValue
            _buildResponsiveValueExample(context),
            const SizedBox(height: 20),
            
            // Ejemplo de ResponsiveRowColumn
            _buildResponsiveRowColumnExample(context),
            const SizedBox(height: 20),
            
            // Ejemplo de ResponsiveVisibility
            _buildResponsiveVisibilityExample(context),
            const SizedBox(height: 20),
            
            // Ejemplo práctico de una tarjeta responsive
            _buildResponsiveCardExample(context),
          ],
        ),
      ),
    );
  }

  Widget _buildFrameworkInfo(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context).breakpoint;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Responsive Framework',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Un framework completo para crear interfaces responsive con:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            const Text(
              '• ResponsiveBreakpoints: Puntos de quiebre personalizables\n'
              '• ResponsiveValue: Valores condicionales por dispositivo\n'
              '• ResponsiveRowColumn: Layouts adaptativos\n'
              '• ResponsiveVisibility: Mostrar/ocultar por dispositivo\n'
              '• ResponsiveScaledBox: Escalado automático',
              style: TextStyle(height: 1.5),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Estado Actual:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Breakpoint: ${breakpoint.name}'),
                  Text('isMobile: ${ResponsiveBreakpoints.of(context).isMobile}'),
                  Text('isTablet: ${ResponsiveBreakpoints.of(context).isTablet}'),
                  Text('isDesktop: ${ResponsiveBreakpoints.of(context).isDesktop}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveValueExample(BuildContext context) {
    final columns = ResponsiveValue<int>(
      context,
      defaultValue: 1,
      conditionalValues: [
        const Condition.equals(name: TABLET, value: 2),
        const Condition.equals(name: DESKTOP, value: 3),
      ],
    ).value;

    final fontSize = ResponsiveValue<double>(
      context,
      defaultValue: 14.0,
      conditionalValues: [
        const Condition.equals(name: TABLET, value: 16.0),
        const Condition.equals(name: DESKTOP, value: 18.0),
      ],
    ).value;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ResponsiveValue Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Columnas actuales: $columns',
              style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500),
            ),
            Text(
              'Tamaño de fuente: ${fontSize.toInt()}px',
              style: TextStyle(fontSize: fontSize),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 2,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'Item ${index + 1}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: fontSize * 0.9,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveRowColumnExample(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ResponsiveRowColumn Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ResponsiveRowColumn(
              layout: ResponsiveRowColumnType.COLUMN,
              rowMainAxisAlignment: MainAxisAlignment.spaceEvenly,
              columnMainAxisAlignment: MainAxisAlignment.center,
              columnCrossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ResponsiveRowColumnItem(
                  rowFlex: 1,
                  child: _buildResponsiveCard('Card 1', Colors.purple, Icons.star),
                ),
                ResponsiveRowColumnItem(
                  rowFlex: 1,
                  child: _buildResponsiveCard('Card 2', Colors.green, Icons.favorite),
                ),
                ResponsiveRowColumnItem(
                  rowFlex: 1,
                  child: _buildResponsiveCard('Card 3', Colors.orange, Icons.thumb_up),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'ResponsiveRowColumn cambia automáticamente entre Row y Column',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveCard(String title, Color color, IconData icon) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveVisibilityExample(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ResponsiveVisibility Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // Solo visible en móvil
            if (ResponsiveBreakpoints.of(context).isMobile)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.phone_android, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Solo visible en móvil'),
                  ],
                ),
              ),
            
            // Solo visible en tablet
            if (ResponsiveBreakpoints.of(context).isTablet)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.tablet_mac, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Solo visible en tablet'),
                  ],
                ),
              ),
            
            // Solo visible en desktop
            if (ResponsiveBreakpoints.of(context).isDesktop)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.computer, color: Colors.orange),
                    SizedBox(width: 8),
                    Text('Solo visible en desktop'),
                  ],
                ),
              ),
            
            // Siempre visible
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.visibility, color: Colors.purple),
                  SizedBox(width: 8),
                  Text('Siempre visible'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveCardExample(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tarjeta de Producto Responsive',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            ResponsiveRowColumn(
              layout: ResponsiveValue<ResponsiveRowColumnType>(
                context,
                defaultValue: ResponsiveRowColumnType.COLUMN,
                conditionalValues: [
                  const Condition.largerThan(name: MOBILE, value: ResponsiveRowColumnType.ROW),
                ],
              ).value,
              children: [
                ResponsiveRowColumnItem(
                  rowFlex: 2,
                  child: Container(
                    height: ResponsiveValue<double>(
                      context,
                      defaultValue: 200,
                      conditionalValues: [
                        const Condition.largerThan(name: MOBILE, value: 150),
                      ],
                    ).value,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image, size: 64, color: Colors.grey),
                        Text('Imagen del Producto'),
                      ],
                    ),
                  ),
                ),
                ResponsiveRowColumnItem(
                  rowFlex: 3,
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: ResponsiveValue<double>(
                        context,
                        defaultValue: 0,
                        conditionalValues: [
                          const Condition.largerThan(name: MOBILE, value: 16),
                        ],
                      ).value,
                      top: ResponsiveValue<double>(
                        context,
                        defaultValue: 16,
                        conditionalValues: [
                          const Condition.largerThan(name: MOBILE, value: 0),
                        ],
                      ).value,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Producto Ejemplo',
                          style: TextStyle(
                            fontSize: ResponsiveValue<double>(
                              context,
                              defaultValue: 20,
                              conditionalValues: [
                                const Condition.equals(name: TABLET, value: 22),
                                const Condition.equals(name: DESKTOP, value: 24),
                              ],
                            ).value,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Descripción detallada del producto que se adapta '
                          'según el tamaño de pantalla disponible.',
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '\$99.99',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: ResponsiveValue<double>(
                            context,
                            defaultValue: double.infinity,
                            conditionalValues: [
                              const Condition.largerThan(name: MOBILE, value: 150),
                            ],
                          ).value,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Producto agregado al carrito')),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Agregar al Carrito'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}