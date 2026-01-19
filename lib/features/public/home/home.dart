import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../about/about_section.dart';
import 'widgets/header.dart';
import 'widgets/hero_section.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      endDrawer: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (var item in [
              'About',
              'Services',
              'Work',
              'Contact',
              'Hire Me',
            ])
              ListTile(
                title: Text(item, style: const TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(context).pop();
                  // scroll to section
                },
              ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [const Header(), const HeroSection(), AboutSection()],
        ),
      ),
    );
  }
}
