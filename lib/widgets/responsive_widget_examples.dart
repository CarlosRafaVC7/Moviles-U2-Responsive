import 'package:flutter/material.dart';

class ResponsiveWidgetExamples extends StatelessWidget {
  const ResponsiveWidgetExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejemplos Adicionales Responsive'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildResponsiveCard(context),
            const SizedBox(height: 20),
            _buildResponsiveList(context),
            const SizedBox(height: 20),
            _buildResponsiveForm(context),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveCard(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tarjeta Responsive con FractionallySizedBox',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            if (isSmallScreen)
              // Layout vertical para pantallas pequeñas
              Column(
                children: [
                  FractionallySizedBox(
                    widthFactor: 0.8,
                    child: Container(
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text('Imagen\n80% del ancho'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCardContent(),
                ],
              )
            else
              // Layout horizontal para pantallas grandes
              Row(
                children: [
                  FractionallySizedBox(
                    widthFactor: 0.4,
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text('Imagen\n40% del ancho'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: _buildCardContent()),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Título del Contenido',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'Esta es una descripción que se adapta según el espacio disponible en la pantalla.',
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Acción'),
        ),
      ],
    );
  }

  Widget _buildResponsiveList(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth < 600 ? 1 : screenWidth < 900 ? 2 : 3;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lista Responsive ($crossAxisCount columnas)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.5)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.star,
                        size: 32,
                        color: Colors.green[700],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Item ${index + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveForm(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 600;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Formulario Responsive',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            if (isWideScreen)
              // Formulario en dos columnas para pantallas anchas
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _buildTextField('Nombre'),
                        const SizedBox(height: 12),
                        _buildTextField('Email'),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        _buildTextField('Teléfono'),
                        const SizedBox(height: 12),
                        _buildTextField('Ciudad'),
                      ],
                    ),
                  ),
                ],
              )
            else
              // Formulario en una columna para pantallas estrechas
              Column(
                children: [
                  _buildTextField('Nombre'),
                  const SizedBox(height: 12),
                  _buildTextField('Email'),
                  const SizedBox(height: 12),
                  _buildTextField('Teléfono'),
                  const SizedBox(height: 12),
                  _buildTextField('Ciudad'),
                ],
              ),
            
            const SizedBox(height: 20),
            
            // Botón que se adapta al ancho
            FractionallySizedBox(
              widthFactor: isWideScreen ? 0.5 : 1.0,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Formulario enviado')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  isWideScreen ? 'Enviar Formulario' : 'Enviar',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }
}