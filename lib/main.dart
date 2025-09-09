import 'package:flutter/material.dart';
import 'package:fm_app/ui/components/mainappber.dart';
import 'package:fm_app/ui/item/view/top_view.dart';
import 'package:fm_app/ui/mypage/view/mypage_top_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MyApp()));
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner:false,
        home: DefaultTabController(
            length: 3,
            child: Scaffold(
              appBar: MainAppBer(),
              body: TabBarView(
                children: <Widget>[
                  Center(child: SininFormView()),
                  Center(child: MyPageTopView()),
                  Center(child: Text('未定', style: TextStyle(fontSize: 50))),
                ],
              ),
            )));
  }
}
