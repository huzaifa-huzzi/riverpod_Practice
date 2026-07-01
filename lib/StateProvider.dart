import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';


final counter = StateProvider<int>((ref) => 0);

class StateProviderScreen extends ConsumerWidget {
  const StateProviderScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter App"),
      ),
      body: Column(
        children: [
          Consumer(
            builder: (context, ref, child) {
              final count = ref.watch(counter);

              return Center(
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    fontSize: 35,
                    color: Colors.black,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 40,),
          IconButton(onPressed: (){
             ref.read(counter.notifier).state++;
          }, icon:Icon(Icons.add))
        ],
      ),
    );
  }
}
