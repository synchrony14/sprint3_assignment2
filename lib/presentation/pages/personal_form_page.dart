import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/bottom_navigation_bar.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/stepper_section.dart';
import 'package:sprint3_assignment2/presentation/bloc/personal_form_page/user_bloc.dart';
import 'package:sprint3_assignment2/presentation/bloc/personal_form_page/user_event.dart';
import 'package:sprint3_assignment2/presentation/bloc/personal_form_page/user_state.dart';
import 'package:sprint3_assignment2/data/model/application_models/application_model.dart';
import 'package:sprint3_assignment2/presentation/pages/declarations_page.dart';
import 'package:sprint3_assignment2/presentation/pages/demographics_page.dart';
import 'package:sprint3_assignment2/presentation/pages/financial_page.dart';
import 'package:sprint3_assignment2/presentation/pages/property_information_page.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/contact_info_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/current_address_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/dependent_age_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/housing_expenses_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/mailing_address_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/military_service_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/personal_info_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/previous_address_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/personal_page/va_toggle_switch.dart';

class PersonalFormPage extends StatefulWidget {
  final bool isMultipleBorrower;
  const PersonalFormPage({super.key, required this.isMultipleBorrower});

  @override
  State<PersonalFormPage> createState() => _PersonalFormPageState();
}

class _PersonalFormPageState extends State<PersonalFormPage> {
  int _currentStep = 1;
  bool _usingVASurvivingSpouseBenefits = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserBloc, UserState>(
      listener: (context, state) {
        if (state is UserErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
        if (state is UserSuccessState) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showSuccessDialog(context);
          });
        }
      },
      builder: (context, state) {
        if (state is UserLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }
        final draftApplication = (state is UserInitialState)
            ? state.draftApplication
            : ApplicationModel.empty();

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Column(
              children: [
                SafeArea(
                  child: Container(
                    width: double.infinity,
                    color: const Color.fromARGB(255, 13, 28, 167),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          _getStepTitle(),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Step $_currentStep of 5 - ${(_currentStep / 5 * 100).round()}% Complete",
                          style: const TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        StepperSection(
                          currentStep: _currentStep,
                          activeStepColor: Theme.of(context).primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (_currentStep == 1) ...[
                          _wrapInCard(PersonalInfoSection()),
                          const SizedBox(height: 16),
                          DependentAgeSection(),
                          const SizedBox(height: 16),
                          VaToggleSwitch(
                            usingVASurvivingSpouseBenefits: _usingVASurvivingSpouseBenefits,
                            onChanged: (bool value) {
                              setState(() {
                                _usingVASurvivingSpouseBenefits = value;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          _wrapInCard(MilitaryServiceSection()),
                          const SizedBox(height: 16),
                          _wrapInCard(ContactInfoSection()),
                          const SizedBox(height: 16),
                          _wrapInCard(CurrentAddressSection()),
                          const SizedBox(height: 16),
                          _wrapInCard(PreviousAddressSection()),
                          const SizedBox(height: 16),
                          _wrapInCard(MailingAddressSection()),
                          const SizedBox(height: 16),
                          MonthlyHousingExpensesSection(),
                        ],
                        if (_currentStep == 2) PropertyInformationPage(),
                        if (_currentStep == 3) _wrapInCard(FinancialPage()),
                        if (_currentStep == 4) DeclarationsPage(),
                        if (_currentStep == 5) DemographicsPage(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

//Bottom Navigation Bar Section
          bottomNavigationBar: BottomNavigationBarWidget(
            onCancel: () => context.pop(),
            onNext: () {
              if (_currentStep == 5) {
                context.read<UserBloc>().add(SubmitApplicationEvent(application: draftApplication));
              } else {
                setState(() {
                  _currentStep++;
                });
              }
            },
            onPrevious: () {
              setState(() {
                if (_currentStep > 1) _currentStep--;
              });
            },
          ),
        );
      },
    );
  }

//Card Wrapper Section
  Widget _wrapInCard(Widget child) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: child,
      ),
    );
  }

  String _getStepTitle() {
    switch (_currentStep) {
      case 1:
        return "Personal Information";
      case 2:
        return "Property Information";
      case 3:
        return "Financial Information";
      case 4:
        return "Declarations";
      case 5:
        return "Demographics";
      default:
        return "Borrower";
    }
  }

//Success Dialog Section
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Success'),
          content: const Text('Application submitted successfully!'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); 
                context.pop(); 
              },
            ),
          ],
        );
      },
    );
  }
}
