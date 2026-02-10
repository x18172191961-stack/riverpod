import 'package:flutter/material.dart';
import 'package:my_app/pages/network/index.dart';
import 'package:my_app/todo/index.dart';
import 'start/index.dart';

class IndexPage extends StatelessWidget {
  const IndexPage({super.key});

  Widget _buildView(BuildContext context) {
    return Center(
      child: Column(
        children: <Widget>[
          _buildBtn(context, '01 HelloWord', const StartPage()),

          _buildBtn(context, '02 net', const NetworkPage()),
          
           _buildBtn(context, '03 TODO 列表', const TodoPage()),

           
        ],
      ),
    );
  }

  Widget _buildBtn(BuildContext context, String title, Widget page) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Text(title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('reverpod 实例')),
      body: _buildView(context),
    );
  }
}
