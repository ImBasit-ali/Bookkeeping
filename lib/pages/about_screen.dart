import 'package:flutter/material.dart';

import '../colors/app_colors.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        color: AppColors.background,
        child: Column(
          children: [
            // Header
            SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.primary, AppColors.primaryDark],
                  ),
                ),
                padding: EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'About Us',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'about') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AboutScreen(),
                            ),
                          );
                        }
                      },
                      itemBuilder: (BuildContext context) => [
                        PopupMenuItem<String>(
                          value: 'about',
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppColors.textPrimary,
                              ),
                              SizedBox(width: 12),
                              Text(
                                'About',
                                style: TextStyle(color: AppColors.textPrimary),
                              ),
                            ],
                          ),
                        ),
                      ],
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.more_vert, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Bookkeeping Managing money doesn’t have to feel complicated or stressful.Bookkeeping was created with one clear purpose – to bring peace of mind and clarity to your financial life.This app is not about overwhelming charts or confusing tools.Instead, it’s about giving you a simple space where your finances finally make sense.Our purpose is to help you feel in control, whether you’re an individual keeping track of daily expenses or a small business owner managing growth.It’s about building confidence in the choices you make every day.We believe money should support your dreams, not control them.That’s why  Bookkeeping exists – to give you the clarity to focus on what matters most.With a clean and calming design, the app’s purpose is to remove noise and bring focus.It’s here to inspire better habits, steady progress, and lasting balance.More than just bookkeeping, it’s a guide toward stability, awareness, and freedom.Because when your money is organized, your mind is lighter. Bookkeeping is not only about numbers.It’s about helping you shape the future you want, one clear decision at a time.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

