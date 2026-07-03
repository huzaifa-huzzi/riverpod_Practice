 // future provider used for the Apis helping

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

final futureProvider = FutureProvider<int>((ref) async{
  await Future.delayed(Duration(seconds: 2));
  throw("Internet is down today");
  return 3;
} );



class FutureProviderScreen extends ConsumerWidget {
  const FutureProviderScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final provider = ref.watch(futureProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Future Provider'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: provider.when(data: (value) => Text(value.toString()), error: (error,stack) => Text(error.toString()), loading: () => const CircularProgressIndicator()),
      ),
    );
  }
}
