import 'package:flutter/material.dart';

import '../data/mock_activities.dart';
import '../models/activity.dart';
import '../widgets/activity_card.dart';
import '../widgets/activity_detail_sheet.dart';
import '../widgets/summary_stats_row.dart';

enum _ActivityFilter {
  all,
  registered,
  academic,
  workshop,
  volunteer,
  sports,
  culture;

  String get label {
    switch (this) {
      case _ActivityFilter.all:
        return 'ทั้งหมด';
      case _ActivityFilter.registered:
        return 'ลงทะเบียนแล้ว';
      case _ActivityFilter.academic:
        return 'วิชาการ';
      case _ActivityFilter.workshop:
        return 'เวิร์กชอป';
      case _ActivityFilter.volunteer:
        return 'จิตอาสา';
      case _ActivityFilter.sports:
        return 'กีฬา';
      case _ActivityFilter.culture:
        return 'ศิลปวัฒนธรรม';
    }
  }

  IconData? get icon {
    switch (this) {
      case _ActivityFilter.all:
        return null;
      case _ActivityFilter.registered:
        return Icons.bookmark_added_rounded;
      case _ActivityFilter.academic:
        return ActivityCategory.academic.icon;
      case _ActivityFilter.workshop:
        return ActivityCategory.workshop.icon;
      case _ActivityFilter.volunteer:
        return ActivityCategory.volunteer.icon;
      case _ActivityFilter.sports:
        return ActivityCategory.sports.icon;
      case _ActivityFilter.culture:
        return ActivityCategory.culture.icon;
    }
  }
}

class ActivityListScreen extends StatefulWidget {
  const ActivityListScreen({super.key});

  @override
  State<ActivityListScreen> createState() => _ActivityListScreenState();
}

class _ActivityListScreenState extends State<ActivityListScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<Activity> _activities;
  _ActivityFilter _selectedFilter = _ActivityFilter.all;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _activities = List<Activity>.from(initialMockActivities);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Activity> get _filteredActivities {
    final query = _searchQuery.trim().toLowerCase();
    return _activities.where((activity) {
      final matchesFilter = switch (_selectedFilter) {
        _ActivityFilter.all => true,
        _ActivityFilter.registered => activity.isRegistered,
        _ActivityFilter.academic =>
          activity.category == ActivityCategory.academic,
        _ActivityFilter.workshop =>
          activity.category == ActivityCategory.workshop,
        _ActivityFilter.volunteer =>
          activity.category == ActivityCategory.volunteer,
        _ActivityFilter.sports => activity.category == ActivityCategory.sports,
        _ActivityFilter.culture => activity.category == ActivityCategory.culture,
      };

      if (!matchesFilter) return false;
      if (query.isEmpty) return true;

      return activity.title.toLowerCase().contains(query) ||
          activity.location.toLowerCase().contains(query) ||
          activity.organizer.toLowerCase().contains(query) ||
          activity.category.label.toLowerCase().contains(query);
    }).toList();
  }

  int get _openCount => _activities
      .where(
        (a) =>
            a.status == ActivityStatus.open ||
            a.status == ActivityStatus.almostFull,
      )
      .length;

  int get _registeredCount =>
      _activities.where((a) => a.isRegistered).length;

  int get _totalRegisteredHours => _activities
      .where((a) => a.isRegistered)
      .fold(0, (sum, a) => sum + a.hours);

  void _toggleRegistration(String activityId) {
    final index = _activities.indexWhere((a) => a.id == activityId);
    if (index == -1) return;

    final current = _activities[index];
    final willRegister = !current.isRegistered;

    setState(() {
      _activities[index] = current.copyWith(
        isRegistered: willRegister,
        registeredCount: willRegister
            ? (current.registeredCount + 1).clamp(0, current.capacity)
            : (current.registeredCount - 1).clamp(0, current.capacity),
      );
    });

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: willRegister
            ? const Color(0xFF0F172A)
            : const Color(0xFF475569),
        content: Row(
          children: [
            Icon(
              willRegister
                  ? Icons.check_circle_rounded
                  : Icons.info_outline_rounded,
              color: willRegister ? const Color(0xFF34D399) : Colors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                willRegister
                    ? 'ลงทะเบียน "${current.title}" สำเร็จ'
                    : 'ยกเลิกการลงทะเบียน "${current.title}" แล้ว',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openActivityDetail(Activity activity) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ActivityDetailSheet(
        activity: activity,
        onToggleRegistration: () => _toggleRegistration(activity.id),
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedFilter = _ActivityFilter.all;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredActivities;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;
            final horizontalPadding = isWide ? 28.0 : 16.0;
            final contentMaxWidth = isWide ? 1040.0 : double.infinity;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentMaxWidth),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    // Header
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          14,
                          horizontalPadding,
                          14,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: const [
                                      Text(
                                        'ภาคเรียนที่ 2 / 2569',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF2563EB),
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'รายการกิจกรรม',
                                        style: TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF0F172A),
                                          letterSpacing: -0.4,
                                          height: 1.15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                _HoursPill(
                                  hours: _totalRegisteredHours,
                                  onTap: () {
                                    ScaffoldMessenger.of(context)
                                        .hideCurrentSnackBar();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        content: Text(
                                          'คุณสะสมชั่วโมงกิจกรรมที่ลงทะเบียนแล้ว $_totalRegisteredHours ชั่วโมง',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            // Search bar
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x080F172A),
                                    blurRadius: 10,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: TextField(
                                controller: _searchController,
                                onChanged: (value) {
                                  setState(() => _searchQuery = value);
                                },
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  hintText: 'ค้นหาชื่อกิจกรรม สถานที่ หรือหมวดหมู่',
                                  hintStyle: const TextStyle(
                                    fontSize: 13.5,
                                    color: Color(0xFF94A3B8),
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.search_rounded,
                                    color: Color(0xFF64748B),
                                    size: 21,
                                  ),
                                  suffixIcon: _searchQuery.isNotEmpty
                                      ? IconButton(
                                          tooltip: 'ล้างคำค้นหา',
                                          onPressed: () {
                                            setState(() {
                                              _searchController.clear();
                                              _searchQuery = '';
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.close_rounded,
                                            color: Color(0xFF64748B),
                                            size: 19,
                                          ),
                                        )
                                      : null,
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 13,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Summary Stats
                            SummaryStatsRow(
                              totalCount: _activities.length,
                              openCount: _openCount,
                              registeredCount: _registeredCount,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Filter chips row
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 40,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                          ),
                          itemCount: _ActivityFilter.values.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final filter = _ActivityFilter.values[index];
                            final selected = _selectedFilter == filter;
                            return _FilterPill(
                              label: filter.label,
                              icon: filter.icon,
                              selected: selected,
                              onTap: () {
                                setState(() => _selectedFilter = filter);
                              },
                            );
                          },
                        ),
                      ),
                    ),

                    // Section header
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          16,
                          horizontalPadding,
                          10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedFilter == _ActivityFilter.all
                                  ? 'กิจกรรมทั้งหมด'
                                  : _selectedFilter.label,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8EEF8),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '${filtered.length} กิจกรรม',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E40AF),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Activity list / grid / empty state
                    if (filtered.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _EmptyState(onReset: _clearFilters),
                      )
                    else if (isWide)
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          0,
                          horizontalPadding,
                          24,
                        ),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final activity = filtered[index];
                              return ActivityCard(
                                activity: activity,
                                onTap: () => _openActivityDetail(activity),
                              );
                            },
                            childCount: filtered.length,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            mainAxisExtent: 214,
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          0,
                          horizontalPadding,
                          24,
                        ),
                        sliver: SliverList.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final activity = filtered[index];
                            return ActivityCard(
                              activity: activity,
                              onTap: () => _openActivityDetail(activity),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HoursPill extends StatelessWidget {
  const _HoursPill({
    required this.hours,
    required this.onTap,
  });

  final int hours;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF2563EB),
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.workspace_premium_rounded,
                size: 18,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$hours ชม.',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  const Text(
                    'สะสม',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFDBEAFE),
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFF0F172A) : Colors.white,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected
                  ? const Color(0xFF0F172A)
                  : const Color(0xFFDCE3EE),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 15,
                  color: selected ? Colors.white : const Color(0xFF64748B),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : const Color(0xFF334155),
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
              color: Color(0xFFE8EEF8),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.event_busy_rounded,
              size: 32,
              color: Color(0xFF2563EB),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'ไม่พบกิจกรรมที่ตรงกับเงื่อนไข',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'ลองเปลี่ยนคำค้นหาหรือเลือกหมวดหมู่อื่น',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onReset,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2563EB),
              side: const BorderSide(color: Color(0xFFBFDBFE)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('ล้างตัวกรอง'),
          ),
        ],
      ),
    );
  }
}
