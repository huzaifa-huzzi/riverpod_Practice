import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math';


final StockProvider = StreamProvider<double>((ref) async*{
  final random = Random();
  double currentPrice = 100.0;

  while(true){
    await Future.delayed( Duration(seconds: 1));

    currentPrice += random.nextDouble() * 4-2;

    yield double.parse(currentPrice.toStringAsFixed(2));

  }
});


class StreamProviderScreen extends ConsumerWidget {
  const StreamProviderScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('StreamProvider'),backgroundColor: Colors.teal,),
      body: Consumer(builder: (context,ref,child){
        final provider = ref.watch(StockProvider);
        return Center(
          child: provider.when(
              data:(price) => Text(price.toStringAsFixed(2).toString()) ,
              error: (error,stack) => Text(error.toString()) ,
              loading: ()=> CircularProgressIndicator(color: Colors.blue,)),
        );
      }),
    );
  }
}
