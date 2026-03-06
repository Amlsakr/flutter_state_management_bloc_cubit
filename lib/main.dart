// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hydrated_bloc/hydrated_bloc.dart';
// import 'package:flutter_state_management_bloc_cubit/controllers/bloc/counter_bloc.dart';
// import 'package:flutter_state_management_bloc_cubit/models/User_model.dart';
// import 'package:path_provider/path_provider.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   HydratedBloc.storage = await HydratedStorage.build(
//     storageDirectory: HydratedStorageDirectory(
//       (await getTemporaryDirectory()).path,
//     ),
//   );
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
//       home: MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyHomePage extends StatelessWidget {
//   MyHomePage({super.key, required this.title});
//
//   final String title;
//   UserModel user1 = UserModel(1, "aml");
//   UserModel user2 = UserModel(1, "aml");
//
//   @override
//   Widget build(BuildContext context) {
//     print(user1 == user2);
//     return BlocProvider(
//       create: (context) => CounterBloc(),
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//           title: Text(title),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: .center,
//             children: [
//               const Text('You have pushed the button this many times:'),
//               BlocBuilder<CounterBloc, CounterState>(
//                 builder: (context, state) {
//                   return Text(
//                     state.count.toString(),
//                     style: Theme.of(context).textTheme.headlineMedium,
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//         floatingActionButton: BlocBuilder<CounterBloc, CounterState>(
//           builder: (context, state) {
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 FloatingActionButton(
//                   onPressed: () {
//                     context.read<CounterBloc>().add(IncrementEvent());
//                   },
//                   tooltip: 'Increment',
//                   child: const Icon(Icons.add),
//                 ),
//                 const SizedBox(height: 10),
//                 FloatingActionButton(
//                   onPressed: () {
//                     context.read<CounterBloc>().add(DecrementEvent());
//                   },
//                   tooltip: 'Decrement',
//                   child: const Icon(Icons.minimize),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
