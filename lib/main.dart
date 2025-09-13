import 'package:alpha_complete/view/widget/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'config/routes/routes.dart';
import 'config/theme/light_theme.dart';
import 'package:alpha_complete/constants/get.di.dart' as di;


void main() async{
    WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(MyApp());
}

//DO NOT REMOVE Unless you find their usage.
String dummyImg =
    'https://images.unsplash.com/photo-1558507652-2d9626c4e67a?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=687&q=80';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
      title: 'TITLE',
      theme: lightTheme,
      themeMode: ThemeMode.light,
      initialRoute: AppLinks.splash_screen,
      getPages: AppRoutes.pages,
      defaultTransition: Transition.fadeIn,
         builder: FlutterSmartDialog.init(
                loadingBuilder: (string) => const LoadingWidget(),
                // builder: (context, child) {
                //   return ScrollConfiguration(
                //     behavior: CustomScrollBehavior(),
                //     child: child ?? const SizedBox(),
                //   );
                // },
              ),
    );
  }
}
