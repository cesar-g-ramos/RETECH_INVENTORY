import 'package:flutter/material.dart';
import 'package:retech_inventory/presentation/widgets/inventory_from.dart';


/// Clase que crea la pantalla principal que muestra el listado de empleados y equipos.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  //Lista de empleados predefinidos
  final List<Map<String, String>> employees = [
    {'nombre': 'Juan Pérez', 'equipo': 'Dell Latitude (Reacondicionada)'},
    {'nombre': 'Ana Bolivar', 'equipo': 'ThinkPad T480'},
  ];

  /// Agrega una nueva entrada al inventario y refresca la interfaz.
  /// 
  /// [entry] Mapa con la información del nuevo empleado y su equipo.
  void _addNewEntry(Map<String, String> entry) {
    setState(() {
      employees.add(entry);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RETECH Inventory')),
      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final item = employees[index];
          // Uso de Card para estructurar cada elemento de la lista
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            elevation: 2,
            child: ListTile(
              // Uso de CircleAvatar para la identidad visual del ítem
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(item['nombre']![0], style: const TextStyle(color: Colors.white)),
              ),
              title: Text(item['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item['equipo']!),
              // Uso de IconButton para acciones secundarias
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => setState(() => employees.removeAt(index)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Despliega el formulario en la parte inferior
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: InventoryForm(onSave: _addNewEntry),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}