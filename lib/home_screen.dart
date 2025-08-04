import 'package:flutter/material.dart';
import 'package:project/fire_base_auth/auth_screen.dart';
import 'bloc_counter/bloc_counter_screen.dart';
import 'weather/weather_screen.dart';
import 'package:project/provider/timer_page.dart';
import 'theme/theme_switcher.dart';
import 'image_picker/image_picker_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_Feature> features = [
      _Feature(
        "BLoC Counter",
        Icons.exposure_plus_1,
        const BlocCounterScreen(),
      ),
      _Feature("Weather App", Icons.cloud_outlined, const WeatherScreen()),
      _Feature(
        "Firebase Auth & Firestore",
        Icons.lock_outline,
        const AuthScreen(),
      ),
      _Feature("Provider Timer ⏱️", Icons.timer_outlined, TimerPage()),
      _Feature(
        "Theme Switcher",
        Icons.brightness_6_outlined,
        const ThemeSwitcher(),
      ),
      _Feature("Image Picker", Icons.image_outlined, const ImagePickerScreen()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Features'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: features.length,
          itemBuilder: (context, index) {
            final feature = features[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: Icon(
                  feature.icon,
                  size: 30,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  feature.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => feature.page),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Feature {
  final String title;
  final IconData icon;
  final Widget page;

  _Feature(this.title, this.icon, this.page);
}
