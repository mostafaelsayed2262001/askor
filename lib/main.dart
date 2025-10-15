import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:askor/core/const/constants.dart';
import 'package:askor/core/di/dependency_injection.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  var supabaseUrl = dotenv.env["API_URL"];
  var supabaseKey = dotenv.env["SUPABASE_KEY"];
  await Supabase.initialize(url: supabaseUrl!, anonKey: supabaseKey!);
  setupLocator();


  runApp(const EvCharger());
}

class EvCharger extends StatelessWidget {
  const EvCharger({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(

      builder: (context, orientation, screenType) {
        return MultiBlocProvider(
          providers: [BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>())],
          child: MaterialApp.router(
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
            theme: ThemeData.light().copyWith(
              scaffoldBackgroundColor: kWhiteColor,
              textTheme: GoogleFonts.montserratTextTheme(
                ThemeData.dark().textTheme,
              ),
            ),
          ),
        );
      },
    );
  }
}
