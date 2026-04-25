import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
/// Widget de formulario para la creación de nuevos registros de inventario.
/// 
/// Requiere un callback [onSave] que se dispara cuando el formulario es válido.

class InventoryForm extends StatefulWidget {
  /// Función callback que recibe el mapa de datos procesado.
  final Function(Map<String, String>) onSave;
  const InventoryForm({super.key, required this.onSave});
  @override
  State<InventoryForm> createState() => _InventoryFormState();
}

class _InventoryFormState extends State<InventoryForm> {
  /// Llave global que identifica de forma única el formulario y permite validarlo.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  /// Estructura de datos tipo Mapa para almacenar temporalmente la entrada del usuario.  
  final Map<String, String> _formData = {'nombre': '', 'equipo': ''};

/// Valida el formulario y, si es correcto, guarda los datos y cierra el modal.
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Envía los datos al widget padre
      widget.onSave(_formData);
      Navigator.pop(context);
      
      // Implementación de Snackbar para feedback al usuario(notificamos si fue exitoso el registro)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registro agregado con éxito a RETECH'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey, // Asignación de la GlobalKey
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Implementación de TextFormField con su respectiva decoración
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Nombre del Empleado',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(), // Uso de InputDecoration
              ),
              // BLOQUEO PROACTIVO: No deja escribir números ni símbolos
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]')),
              ],
              // VALIDACIÓN PASIVA: Revisa al presionar "Guardar"
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Campo requerido';
                }
                // Expresión regular que solo permite letras y espacios
                final nameRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$');
                
                if (!nameRegExp.hasMatch(value)) {
                  return 'Ingrese un nombre válido (solo letras)';
                }
                return null;
              },
              //validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              onSaved: (value) => _formData['nombre'] = value!,
            ),
            const SizedBox(height: 15),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Equipo Asignado (Laptop, PC, etc)',
                prefixIcon: Icon(Icons.devices),
                border: OutlineInputBorder(),
              ),
              validator: (value) => value!.length < 3 ? 'Especifique mejor el equipo' : null,
              onSaved: (value) => _formData['equipo'] = value!,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _submitForm,
              icon: const Icon(Icons.save),
              label: const Text('Guardar en Inventario'),
            )
          ],
        ),
      ),
    );
  }
}