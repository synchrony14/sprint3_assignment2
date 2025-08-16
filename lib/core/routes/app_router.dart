import 'package:go_router/go_router.dart';
import 'package:sprint3_assignment2/presentation/pages/demographics_page.dart';
import 'package:sprint3_assignment2/presentation/pages/property_information_page.dart';
import 'package:sprint3_assignment2/presentation/pages/financial_page.dart';
import 'package:sprint3_assignment2/presentation/pages/declarations_page.dart';
import '../../presentation/screens/home_page.dart';
import '../../presentation/pages/personal_form_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: '/personal',
        builder: (context, state) {
          final isMulti = state.extra as bool? ?? false;
          return PersonalFormPage(isMultipleBorrower: isMulti);
        },
      ),
      GoRoute(
        path: '/property',
        builder: (_, __) => const PropertyInformationPage(),
      ),
      GoRoute(
        path: '/financial',
        builder: (_, __) => const FinancialPage(),
      ),
      GoRoute(
        path: '/declarations',
        builder: (_, __) => const DeclarationsPage(),
      ),
      GoRoute(
        path: '/demographics',
        builder: (_, __) => const DemographicsPage(),
      ),
    ],
  );
}
