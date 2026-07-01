 // Slider Provider with multiple states



 import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter/material.dart';

final slideProvider = StateProvider<AppState>((ref) {

   return AppState(slider:1,showPassword:false,);

});

 class AppState {
   final double slider;
   final bool showPassword;

   AppState({
     required this.slider,
     required this.showPassword,
   });

   AppState copyWith({
     double? slider,
     bool? showPassword,
   }) {
     return AppState(
       slider: slider ?? this.slider,
       showPassword: showPassword ?? this.showPassword,
     );
   }
 }
 
 
 class SliderExampleScreen extends ConsumerWidget {
   const SliderExampleScreen({super.key});
 
   @override
   Widget build(BuildContext context,WidgetRef ref) {
     return Scaffold(
       appBar: AppBar(
         title: Text("SliderExample"),
         centerTitle: true,
         backgroundColor: Colors.red,
       ),
       body: Column(
         children: [
           Consumer(
             builder: (context,ref,child){
               final slider = ref.watch(slideProvider);
               return Container(
                 height: 200,
                 width: 200,
                 color: Colors.pinkAccent.withOpacity(slider.slider),
               );
             },
           ),
            SizedBox(height: 20,),
           Consumer(builder: (context,ref,child){
              final slider = ref.watch(slideProvider);
              return Slider(value: slider.slider, onChanged: (value){
                final stateProvider = ref.read(slideProvider.notifier);
                stateProvider.state = stateProvider.state.copyWith(slider: value);
              });
           })
         ],
       ),
     );
   }
 }
 