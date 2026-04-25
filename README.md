# Proyecto RETECH INVETORY
## Description:
Esto es un proyecto que simula el ingreso y asignacion de equipos de computo a miembros participantes del emprendimento.

> en este proyecto se esta colocando en practica los siguientes conceptos de widgets:
>  TextFormField, InputDecoration, IconButton, Card,CircleAvatar, Snackbar.
> tambien se coloca en practica el manejo de estados de formularios:  GlobalKey<FormState>

tambien se utilizo una estructura tipo MAPA para el proceso de almacenamiento de los datos traidos del formulario.

```txt
lib/
|-- config/
|   |-- menu/
|   |   └── menu_items.dart
|   └── themes/
|       └── app_theme.dart
|-- presentation/
|   |-- screens/
|   |   └── home_screen.dart
|   └── widgets/
|       └── inventory_form.dart
└── main.dart
```
>nota: para poder ejecutar correctamente en local, debe ejecutar las dependencias que no se han subido al repo con el comando: `flutter pub get`