import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sprint3_assignment2/core/widgets/home_page/application_type_dialog.dart';
import 'package:sprint3_assignment2/core/widgets/home_page/avatar_widget.dart';
import 'package:sprint3_assignment2/core/widgets/home_page/home_form_fields.dart';
import 'package:sprint3_assignment2/core/widgets/styled_button.dart';
import 'package:sprint3_assignment2/core/widgets/styled_text.dart';
import 'package:sprint3_assignment2/core/widgets/home_page/footer_links.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

//Functions Section
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login submitted")),
      );
    }
  }

//Application Dialog Section
  void _showApplicationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const ApplicationTypeDialog(),
    );
  }

//Header Section
  Widget _buildHeader() {
    return const Column(
      children: [
        AvatarWidget(),
        SizedBox(height: 24),
        PrimaryText(text: "Welcome!"),
        SizedBox(height: 4),
        SecondaryText(text: "Log in to your Borrower Portal"),
      ],
    );
  }

//Fields Section
  Widget _buildFormFields() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeFormFields(
            controller: _emailController,
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Password',
                style: TextStyle(
                  color: Theme.of(context).iconTheme.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("Forgot Password?"),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: _passwordController,
            obscureText: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }
              return null;
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

//Home Buttons Section
  Widget _buildButtons() {
    return Column(
      children: [
        PrimaryButton(
          text: "Log In",
          onPressed: _handleLogin,
        ),
        const SizedBox(height: 12),
        OutlinedButtonWidget(
          text: "Apply Now",
          onPressed: () => _showApplicationDialog(context),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: _mainBodySection(),
    );
  }

//Main Body Section
  Widget _mainBodySection() {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Align(
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildFormFields(),
                  const SizedBox(height: 24),
                  _buildButtons(),
                  const SizedBox(height: 32),
                  const FooterLinks(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
