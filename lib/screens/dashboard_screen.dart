
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 900;

            return Column(
              children: [
                _buildHeader(compact),
                Expanded(
                  child: Row(
                    children: [
                      _buildSidebar(compact),
                      Expanded(
                        child: _buildWorkspace(compact),
                      ),
                    ],
                  ),
                ),
                _buildFooter(),
              ],
            );
          },
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(bool compact) {
    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 22,
      ),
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
            size: 27,
          ),
          const SizedBox(width: 10),
          const Flexible(
            child: Text(
              'VrtualPh Manager',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: 14),
            const Flexible(
              child: Text(
                'ANDROID MULTI-INSTANCE',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.muted,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ],
          const Spacer(),
          if (!compact) ...[
            _statusChip('Runtime not started'),
            const SizedBox(width: 10),
          ],
          IconButton(
            onPressed: () {},
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // SIDEBAR
  // --------------------------------------------------

  Widget _buildSidebar(bool compact) {
    return Container(
      width: compact ? 64 : 195,
      color: AppTheme.surface,
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 14,
        ),
        children: [
          if (!compact)
            const Padding(
              padding: EdgeInsets.only(
                left: 8,
                bottom: 14,
                top: 8,
              ),
              child: Text(
                'WORKSPACE',
                style: TextStyle(
                  color: AppTheme.muted,
                  fontSize: 10,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          _navItem(
            Icons.dashboard_outlined,
            'Dashboard',
            true,
            compact,
          ),
          _navItem(
            Icons.devices_outlined,
            'Instances',
            false,
            compact,
          ),
          _navItem(
            Icons.grid_view_rounded,
            'Live Workspace',
            false,
            compact,
          ),
          _navItem(
            Icons.android_rounded,
            'APK Manager',
            false,
            compact,
          ),
          if (!compact) ...[
            const SizedBox(height: 22),
            const Padding(
              padding: EdgeInsets.only(left: 8, bottom: 14),
              child: Text(
                'MANAGEMENT',
                style: TextStyle(
                  color: AppTheme.muted,
                  fontSize: 10,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          ],
          _navItem(
            Icons.memory_rounded,
            'Resources',
            false,
            compact,
          ),
          _navItem(
            Icons.backup_outlined,
            'Backups',
            false,
            compact,
          ),
          _navItem(
            Icons.settings_outlined,
            'Settings',
            false,
            compact,
          ),
          if (!compact) ...[
            const SizedBox(height: 24),
            const Divider(color: Colors.white12),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                'VrtualPh Manager\nPhase 1 - Foundation',
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.muted,
                  height: 1.8,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    String label,
    bool selected,
    bool compact,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Tooltip(
        message: label,
        child: Container(
          decoration: BoxDecoration(
            color: selected
                ? AppTheme.accent.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: compact
              ? IconButton(
                  onPressed: () {},
                  tooltip: label,
                  icon: Icon(
                    icon,
                    size: 19,
                    color: selected
                        ? AppTheme.accent
                        : AppTheme.muted,
                  ),
                )
              : ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  leading: Icon(
                    icon,
                    size: 18,
                    color: selected
                        ? AppTheme.accent
                        : AppTheme.muted,
                  ),
                  title: Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: selected
                          ? Colors.white
                          : AppTheme.muted,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // MAIN WORKSPACE
  // --------------------------------------------------

  Widget _buildWorkspace(bool compact) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = compact ? 14.0 : 24.0;

        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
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
              const SizedBox(height: 22),

              // Statistics
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _statCard(
                    'Configured instances',
                    '0',
                    Icons.devices,
                  ),
                  _statCard(
                    'Running instances',
                    '0',
                    Icons.play_circle_outline,
                  ),
                  _statCard(
                    'Available resources',
                    '--',
                    Icons.memory,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Android workspace
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(
                  minHeight: 300,
                ),
                padding: const EdgeInsets.all(20),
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
                        Icon(
                          Icons.grid_view,
                          color: AppTheme.accent,
                        ),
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
                    const SizedBox(height: 45),
                    const Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.smartphone_rounded,
                            size: 60,
                            color: AppTheme.muted,
                          ),
                          SizedBox(height: 14),
                          Text(
                            'No Android instances created',
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'Android runtime integration is coming in Phase 2.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 35),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --------------------------------------------------
  // STATISTICS CARD
  // --------------------------------------------------

  Widget _statCard(
    String label,
    String value,
    IconData icon,
  ) {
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
          Icon(
            icon,
            color: AppTheme.accent,
            size: 20,
          ),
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

  // --------------------------------------------------
  // STATUS
  // --------------------------------------------------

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

  // --------------------------------------------------
  // FOOTER
  // --------------------------------------------------

  Widget _buildFooter() {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white10),
        ),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.circle,
            color: AppTheme.success,
            size: 8,
          ),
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
