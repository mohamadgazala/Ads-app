import 'package:flutter/material.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/repository/taskrepository.dart';
import 'package:Ads_app/data/model/apis/taskmodel.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  List<TodoModel> result = [];
  late TodoRepository _repository;

  @override
  void initState() {
    super.initState();
    _repository = TodoRepository();
  }

  Future<List<TodoModel>>? getTodos() async {
    await _repository.getTodos().then((value) {
      value.fold(
        (l) {
          print(l);
        },
        (r) {
          result = r;
        },
      );
    });

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<TodoModel>>(
          future: getTodos(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('${snapshot.error}'));
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text(translation('general_all')));
            }

            final result = snapshot.data!;
            return ListView.builder(
              itemCount: result.length,
              itemBuilder: (context, i) {
                return Column(
                  children: [
                    Text(result[i].id.toString()),
                    Text(result[i].title.toString()),
                    Text(result[i].userId.toString()),
                    Text(result[i].completed.toString()),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
