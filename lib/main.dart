import 'package:flutter/material.dart';

void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegistroEstudiantes (), 
    ); 
  }
}

class RegistroEstudiantes extends StatefulWidget {
  const RegistroEstudiantes({super.key});

@override
State<RegistroEstudiantes> createState() => 
_RegistrosEstudiantesState();

}

class _RegistrosEstudiantesState
extends State<RegistrosEstudiantes> {

  final txtNombre = TextEditingController();
  final txtCuenta = TextEditingController();
  final txtCarrera = TextEditingController();

List<Map<String, String>> estudiantes = [];

void agregarEstudiante() {

  setState(() {

   estudiantes.add({
    "nombre": txtNombre.text,
    "cuenta": txtCuenta.text, 
    "carrera": txtCarrera.text,

   });

   txtNombre.clear();
   txtCuenta.Clear();
   txtCarrera.Clear();

  });
}

@override 
Widget build(BuildContext context) {
  return Scaffold (
    appBar: AppBar( 
      title: const Text(  
        "Registro de Estudiantes", 
      )
    ),

    body: Padding(   
      padding: const EdgeInsets.all(10),

      child: Column(  
        children: [   
          TextField( 
            controller: txtNombre, 
            decoration: const InputDecoration(  
              labelText: "Nombre Completo", 
            ), 

           
          ),
          TextField( 
            controller: txtCuenta, 
            decoration: const InputDecoration(  
              labelText: "Número de Cuenta", 
            ), 

           
          ),
          TextField( 
            controller: txtCarrera, 
            decoration: const InputDecoration(  
              labelText: "Carrera", 
            ), 
          ),
          const SizedBox(height: 20),

          Expanded(  
            child: SingleChildScrollView( 
              child: DataTable(
                colums: [
                  dataColumn(context
                  Label: Text("Nombre Completo"))
                  ,
                  ),
                  DataColumn(
                    label:Text(cUENTA),
                     )
                ] 

                ); 
              }, 
            ), 
          ),
        ]
      ),
    ),
  );
}
}