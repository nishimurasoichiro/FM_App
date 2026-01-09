import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'firebase_options.dart';
import 'ui/components/mainappber.dart';
import 'ui/item/view/top_view.dart';
import 'ui/mypage/view/mypage_top_view.dart';
import 'ui/mypage/provider/mypage_userrofile_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    _initUser();
  }

  /// ログイン済みならユーザー情報を取得してキャッシュに保存
  Future<void> _initUser() async {
    final fbUser = FirebaseAuth.instance.currentUser;

    if (fbUser != null) {
      debugPrint('Firebaseログイン中: uid=${fbUser.uid}, email=${fbUser.email}');
      await ref.read(currentUserProvider.notifier).fetchUser();
    } else {
      debugPrint('Firebase未ログイン');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MainTabScaffold(),
    );
  }
}

class MainTabScaffold extends ConsumerWidget {
  const MainTabScaffold({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fbUser = FirebaseAuth.instance.currentUser;
    final isLoggedIn = fbUser != null;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: const MainAppBer(),
        body: TabBarView(
          children: <Widget>[
            const Center(child: TopView()),

            // 🔒 MyPage
            isLoggedIn
                ? const MyPageTopView()
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.lock, size: 50, color: Colors.grey),
                        SizedBox(height: 8),
                        Text(
                          'ログインが必要です',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    ),
                  ),

            const Center(child: Text('未定', style: TextStyle(fontSize: 50))),
          ],
        ),
      ),
    );
  }
}
