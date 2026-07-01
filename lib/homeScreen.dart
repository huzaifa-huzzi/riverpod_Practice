import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final name = Provider<String>((ref){
   return "Huzaifa" ;
});

final age = Provider<int>((ref){
  return 19;
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final Myname = ref.watch(name);
    final myAge = ref.watch(age);
    return Scaffold(
      body: Center(child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(Myname  ),
          SizedBox(width: 20,),
          Text("$myAge"),
        ],
      ),),
    );
  }
}
