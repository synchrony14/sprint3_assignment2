import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../home_page/application_type_card.dart';
import '../styled_text.dart';

class ApplicationTypeDialog extends StatelessWidget {
  const ApplicationTypeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(height: 8),
            const PrimaryText(
              text: "What type of application are you applying for?",
              align: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const DialogSubText(
              text:
                  "Select an application type below to start your application process",
            ),
            const SizedBox(height: 24),
            ApplicationTypeCard(
              icon: Icons.person_outline,
              title: "Individual",
              subtitle: "I’m applying on my own",
              onTap: () async {
                Navigator.of(context).pop();

                final rootCtx =
                    Navigator.of(context, rootNavigator: true).context;
                showDialog(
                  context: rootCtx,
                  barrierDismissible: false,
                  builder: (_) =>
                      const Center(child: CircularProgressIndicator()),
                );
                await Future.delayed(const Duration(seconds: 1));

                if (rootCtx.mounted) {
                  Navigator.of(rootCtx, rootNavigator: true).pop();
                  GoRouter.of(rootCtx).push('/personal', extra: false);
                }
              },
            ),
            const SizedBox(height: 16),
            ApplicationTypeCard(
              icon: Icons.groups_2_outlined,
              title: "Multiple Borrower",
              subtitle: "I’m applying with a co-borrower",
              onTap: () {
                Navigator.of(context).pop();
                context.push('/personal', extra: true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
