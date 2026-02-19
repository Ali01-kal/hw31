import 'package:flutter/material.dart';
import 'package:hw_lesson30_getit/domain/useCases/get_user_usecase.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.useCase});

  final GetUserUsecase useCase;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? name;
  bool loading = false;

  Future<void> load() async {
    setState(() => loading = true);
    final result = await widget.useCase();
    setState(() {
      name = result;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DI + get_it HW")),
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : Text(name ?? "No data"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: load,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
