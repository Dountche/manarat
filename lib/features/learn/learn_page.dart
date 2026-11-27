import 'package:flutter/material.dart';
import 'package:manarat/core/theme/app_colors.dart';
import 'package:manarat/l10n/app_localizations.dart';

class LearnPage extends StatelessWidget {
  const LearnPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final manaraColors = Theme.of(context).extension<ManaraColors>()!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school_outlined,
                size: 64,
                color: manaraColors.gold,
              ),
              const SizedBox(height: 16),
              Text(
                s.navLearn,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
