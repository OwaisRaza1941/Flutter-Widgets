import 'dart:async';

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SkeletonePage extends StatefulWidget {
  const SkeletonePage({super.key});

  @override
  State<SkeletonePage> createState() => _SkeletonePageState();
}

class _SkeletonePageState extends State<SkeletonePage> {
  bool isLoading = false;

  @override
  void initState() {
    setState(() {
      Future.delayed(Duration(seconds: 10), () {
        isLoading = false;  
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text('Skeletone Page'),
        centerTitle: true,
      ),
      body: Skeletonizer(
        enabled: isLoading,
        child: ListView.builder(
          itemCount: 15,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text('Item number $index as title'),
                subtitle: Text('Subtitle here'),
                trailing: Icon(Icons.ac_unit),
              ),
            );
          },
        ),
      ),
    );
  }
}
