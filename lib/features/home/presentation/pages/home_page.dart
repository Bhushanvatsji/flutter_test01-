import 'package:flutter/material.dart';
import '../widgets/scrolly_canvas.dart';
import '../widgets/project_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: const [
            SizedBox(
              height: 4000,
              child: ScrollyCanvas(),
            ),

            SizedBox(height: 100),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  ProjectCard(
                    title: "AI Interior App",
                    description:
                    "AI-powered Flutter app for room design visualization.",
                  ),
                  SizedBox(height: 30),
                  ProjectCard(
                    title: "E-Commerce App",
                    description:
                    "Full-stack Flutter commerce application.",
                  ),
                ],
              ),
            ),

            SizedBox(height: 200),
          ],
        ),
      ),
    );
  }
}