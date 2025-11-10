// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// App principal (estructura base del proyecto)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Proyecto Flutter - 6 Pantallas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(),
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

/// Enum con todos los estados posibles
enum AppState {
  principal,
  pantalla1,
  pantalla2,
  pantalla3,
  pantalla4,
  pantalla5,
  pantalla6,
}

/// Widget con estado que controla la navegación entre pantallas
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  AppState estado = AppState.principal;

  // cambia el estado actual
  void cambiarEstado(AppState nuevo) {
    setState(() {
      estado = nuevo;
    });
  }

  // regresa al inicio
  void volver() {
    cambiarEstado(AppState.principal);
  }

  @override
  Widget build(BuildContext context) {
    // AnimatedSwitcher hace animación al cambiar de pantallas
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      transitionBuilder: (child, anim) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeInOut)),
        child: FadeTransition(opacity: anim, child: child),
      ),
      child: switch (estado) {
        AppState.principal => _pantallaPrincipal(),
        AppState.pantalla1 => Pantalla1(volver),
        AppState.pantalla2 => Pantalla2(volver),
        AppState.pantalla3 => Pantalla3(volver),
        AppState.pantalla4 => Pantalla4(volver),
        AppState.pantalla5 => Pantalla5(volver),
        AppState.pantalla6 => Pantalla6(volver),
      },
    );
  }

  /// Pantalla principal con los 6 botones
  Widget _pantallaPrincipal() {
    return Scaffold(
      key: const ValueKey('principal'),
      appBar: AppBar(
        title: const Text('Pantalla Principal (Isa)'),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Menú Principal',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 30),
            // botones para navegar entre  cada pantalla
            Center(child: _boton('Pantalla 1', Colors.pink, () => cambiarEstado(AppState.pantalla1))),
            Center(child: _boton('Pantalla 2', Colors.pinkAccent, () => cambiarEstado(AppState.pantalla2))),
            Center(child: _boton('Pantalla 3', Colors.deepPurple, () => cambiarEstado(AppState.pantalla3))),
            Center(child: _boton('Pantalla 4 (Formulario)', Colors.orange, () => cambiarEstado(AppState.pantalla4))),
            Center(child: _boton('Pantalla 5 (Formulario)', Colors.redAccent, () => cambiarEstado(AppState.pantalla5))),
            Center(child: _boton('Pantalla 6 (Formulario)', Colors.teal, () => cambiarEstado(AppState.pantalla6))),
          ],
        ),
      ),
    );
  }

  /// widget reutilizable para los botones
  Widget _boton(String texto, Color color, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
        ),
        child: Text(texto, style: const TextStyle(color: Colors.white, fontSize: 18)),
      ),
    );
  }
}

// ======================
//  PANTALLA 1
// ======================
class Pantalla1 extends StatelessWidget {
  final VoidCallback volver;
  const Pantalla1(this.volver, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('p1'),
      appBar: AppBar(
        title: const Text('Pantalla 1'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a la pantalla 1', style: TextStyle(fontSize: 22, color: Colors.white)),
            const SizedBox(height: 20),
            Image.network('data:image/jpeg;base64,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', height: 150, errorBuilder: (_, __, ___) => const FlutterLogo(size: 100)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: volver, child: const Text('Volver')),
          ],
        ),
      ),
    );
  }
}

// ======================
//  PANTALLA 2
// ======================
class Pantalla2 extends StatelessWidget {
  final VoidCallback volver;
  const Pantalla2(this.volver, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('p2'),
      appBar: AppBar(
        title: const Text('Pantalla 2'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text(
            'Container decorado',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pinkAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.pinkAccent, width: 2),
            ),
            child: const Text(
              'Este Container muestra el uso de padding, borderRadius y color.',
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(onPressed: volver, child: const Text('Volver')),
        ]),
      ),
    );
  }
}

// ======================
//  PANTALLA 3
// ======================
class Pantalla3 extends StatefulWidget {
  final VoidCallback volver;
  const Pantalla3(this.volver, {super.key});

  @override
  State<Pantalla3> createState() => _Pantalla3State();
}

class _Pantalla3State extends State<Pantalla3> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('p3'),
      appBar: AppBar(
        title: const Text('Pantalla 3'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Contador: $contador', style: const TextStyle(fontSize: 22, color: Colors.white)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => contador++),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: const Text('Aumentar'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: widget.volver, child: const Text('Volver')),
          ],
        ),
      ),
    );
  }
}

// ======================
//  PANTALLA 4 (Formulario)
// ======================
class Pantalla4 extends StatelessWidget {
  final VoidCallback volver;
  const Pantalla4(this.volver, {super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String nombre = '';

    return Scaffold(
      key: const ValueKey('p4'),
      appBar: AppBar(
        title: const Text('Pantalla 4 (Formulario)'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Formulario básico', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 20),
          Image.network('data:image/jpeg;base64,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', height: 120, errorBuilder: (_, __, ___) => const FlutterLogo(size: 100)),
          const SizedBox(height: 20),
          Form(
            key: formKey,
            child: TextFormField(
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Escriba su nombre',
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white70),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
              validator: (value) => value!.isEmpty ? 'Campo vacío' : null,
              onSaved: (value) => nombre = value!,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Guardado: $nombre')),
                );
              }
            },
            child: const Text('Guardar'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: volver, child: const Text('Volver')),
        ]),
      ),
    );
  }
}

// ======================
//  PANTALLA 5 (Formulario con correo)
// ======================
class Pantalla5 extends StatelessWidget {
  final VoidCallback volver;
  const Pantalla5(this.volver, {super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String correo = '';

    return Scaffold(
      key: const ValueKey('p5'),
      appBar: AppBar(
        title: const Text('Pantalla 5 - Correo'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Formulario (validación de correo)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 20),
          Form(
            key: formKey,
            child: TextFormField(
              decoration: const InputDecoration(labelText: 'Correo electrónico'),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Campo vacío';
                if (!value.contains('@')) return 'Correo inválido';
                return null;
              },
              onSaved: (value) => correo = value!,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Correo: $correo')),
                );
              }
            },
            child: const Text('Guardar'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: volver, child: const Text('Volver')),
        ]),
      ),
    );
  }
}

// ======================
//  PANTALLA 6 (Mensaje)
// ======================
class Pantalla6 extends StatelessWidget {
  final VoidCallback volver;
  const Pantalla6(this.volver, {super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String mensaje = '';

    return Scaffold(
      key: const ValueKey('p6'),
      appBar: AppBar(
        title: const Text('Pantalla (Mensaje)'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Escriba un mensaje corto', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 20),
          Form(
            key: formKey,
            child: TextFormField(
              decoration: const InputDecoration(labelText: 'Mensaje'),
              validator: (value) => value!.isEmpty ? 'Campo vacío' : null,
              onSaved: (value) => mensaje = value!,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Mensaje: $mensaje')),
                );
              }
            },
            child: const Text('Guardar'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: volver, child: const Text('Volver')),
        ]),
      ),
    );
  }
}
