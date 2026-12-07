import 'package:flutter/material.dart';
import 'package:nile_pocket/core/widgets/app_bar_title.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/sos/sos_controller.dart';
import 'package:nile_pocket/features/sos/widgets/contacts_tab.dart';
import 'package:nile_pocket/features/sos/widgets/emergency_tab.dart';
import 'package:nile_pocket/features/sos/widgets/hotel_tab.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  final _controller = SosController();

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const AppBarTitle('SOS'),
          bottom: const TabBar(
            labelColor: AppColors.darkBrown,
            unselectedLabelColor: AppColors.brown,
            indicatorColor: AppColors.darkBrown,
            tabs: [
              Tab(icon: Icon(Icons.emergency), text: 'Emergency'),
              Tab(icon: Icon(Icons.contacts), text: 'My contacts'),
              Tab(icon: Icon(Icons.hotel), text: 'My hotel'),
            ],
          ),
        ),
        body: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            if (!_controller.isLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            return TabBarView(
              children: [
                const EmergencyTab(),
                ContactsTab(controller: _controller),
                HotelTab(controller: _controller),
              ],
            );
          },
        ),
      ),
    );
  }
}
