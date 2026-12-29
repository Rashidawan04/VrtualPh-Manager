
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Row(
                children: [
                  _buildSidebar(),
                  Expanded(
                    child: _buildWorkspace(),
                  ),
                ],
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white10),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.smartphone_rounded,
            color: AppTheme.accent,
            size: 29,
          ),
          const SizedBox(width: 12),
          const Text(
            'VrtualPh Manager',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'ANDROID MULTI-INSTANCE',
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.muted,
              letterSpacing: 1.3,
            ),
          ),
          const Spacer(),
          _statusChip('Runtime not started'),
          const SizedBox(width: 12),
          IconButton(
            onPressed: () {},
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 205,
      color: AppTheme.surface,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15),
          const Text(
            'WORKSPACE',
            style: TextStyle(
              color: AppTheme.muted,
              fontSize: 10,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          _navItem(Icons.dashboard_outlined, 'Dashboard', true),
          _navItem(Icons.devices_outlined, 'Instances', false),
          _navItem(Icons.grid_view_rounded, 'Live Workspace', false),
          _navItem(Icons.android_rounded, 'APK Manager', false),
          const SizedBox(height: 25),
          const Text(
            'MANAGEMENT',
            style: TextStyle(
              color: AppTheme.muted,
              fontSize: 10,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          _navItem(Icons.memory_rounded, 'Resources', false),
          _navItem(Icons.backup_outlined, 'Backups', false),
          _navItem(Icons.settings_outlined, 'Settings', false),
          const Spacer(),
          const Divider(color: Colors.white12),
          const Text(
            'VrtualPh Manager',
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.muted,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Phase 1 - Foundation',
            style: TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool selected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: selected
            ? AppTheme.accent.withValues(alpha: 0.16)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        leading: Icon(
          icon,
          size: 18,
          color: selected ? AppTheme.accent : AppTheme.muted,
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: selected ? Colors.white : AppTheme.muted,
          ),
        ),
      ),
    );
  }

  Widget _buildWorkspace() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dashboard',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Manage independent Android environments from one window.',
            style: TextStyle(
              color: AppTheme.muted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 25),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _statCard('Configured instances', '0', Icons.devices),
              _statCard('Running instances', '0', Icons.play_circle_outline),
              _statCard('Available resources', '--', Icons.memory),
            ],
          ),
          const SizedBox(height: 28),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.grid_view, color: AppTheme.accent),
                      SizedBox(width: 10),
                      Text(
                        'Android Workspace',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your independent Android environments will appear here.',
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 12,
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.smartphone_rounded,
                            size: 65,
                            color: AppTheme.muted,
                          ),
                          SizedBox(height: 14),
                          Text(
                            'No Android instances created',
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Android runtime integration is coming in Phase 2.',
                            style: TextStyle(
                              color: AppTheme.muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.accent, size: 20),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppTheme.muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: AppTheme.secondarySurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          color: AppTheme.muted,
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      height: 35,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white10),
        ),
      ),
      child: const Row(
        children: [
          Icon(Icons.circle, color: AppTheme.success, size: 8),
          SizedBox(width: 8),
          Text(
            'Management service ready',
            style: TextStyle(
              color: AppTheme.muted,
              fontSize: 10,
            ),
          ),
          Spacer(),
          Text(
            'V1.0.0',
            style: TextStyle(
              color: AppTheme.muted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
