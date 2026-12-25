import 'package:flutter/material.dart';
import 'package:flutter_debouncer/flutter_debouncer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/enums/doctor_sort.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/doctor_filters.dart';
import '../../../../core/utils/doctor_sorting.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/specialty_chips.dart';
import '../../../../i18n/strings.g.dart';
import '../../../doctors/data/repositories/doctor_repository.dart';
import '../widgets/doctor_list_shimmer.dart';
import '../widgets/doctor_result_card.dart';
import '../widgets/find_doctor_header.dart';
import '../widgets/find_doctor_search_field.dart';
import '../widgets/search_empty_state.dart';

class FindDoctorScreen extends StatefulWidget {
  const FindDoctorScreen({super.key, this.isTab = false, this.sort});

  /// When true the screen is embedded as a bottom-navigation tab: the back
  /// button is hidden and the search field does not steal focus.
  final bool isTab;

  /// Optional order used by the Home "See all" links. When null the doctors
  /// keep the order coming from the data source (regular search).
  final DoctorSort? sort;

  @override
  State<FindDoctorScreen> createState() => _FindDoctorScreenState();
}

class _FindDoctorScreenState extends State<FindDoctorScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final Debouncer _searchDebouncer = Debouncer();
  late final Stream<List<Doctor>> _doctorsStream;
  String _searchQuery = "";
  String? _selectedSpecialty;

  @override
  void initState() {
    super.initState();
    // Cache the stream: creating it in build() would resubscribe to Firestore
    // on every keystroke/rebuild.
    _doctorsStream = sl<DoctorRepository>().watchDoctors();
    // "See all" opens a sorted list, so keep the keyboard closed and let the
    // user browse. A plain search still focuses the field.
    if (widget.isTab || widget.sort != null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchDebouncer.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  String get _title => switch (widget.sort) {
    DoctorSort.popular => t.home.popularDoctor,
    DoctorSort.topRated => t.home.topRatedDoctor,
    null => t.findDoctors.title,
  };

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      // Only the inner Scaffold should shrink for the keyboard; letting the
      // background Scaffold shrink too would apply the inset twice and leave
      // a blank band above the keyboard.
      resizeToAvoidBottomInset: false,
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.verticalSpace,
              FindDoctorHeader(title: _title, isTab: widget.isTab),
              20.verticalSpace,
              FindDoctorSearchField(
                controller: _searchController,
                onChanged: (v) {
                  _searchDebouncer.debounce(
                    duration: const Duration(milliseconds: 350),
                    onDebounce: () {
                      if (!mounted) return;
                      setState(() => _searchQuery = v.trim());
                    },
                  );
                },
                onClear: () {
                  _searchDebouncer.cancel();
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
              ),
              24.verticalSpace,
              Expanded(child: _buildSearchResults()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return StreamBuilder<List<Doctor>>(
      stream: _doctorsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const DoctorListShimmer();
        }
        if (snapshot.hasError) {
          return Center(
            child: Text(
              t.home.failedToLoadDoctors,
              style: context.regular14.textSecondary,
            ),
          );
        }

        final allDoctors = snapshot.data ?? [];
        final specialties = doctorSpecialtiesOf(allDoctors);
        final query = _searchQuery.trim().toLowerCase();
        final filtered = allDoctors
            .where(
              (d) =>
                  ((d.name ?? '').toLowerCase().contains(query) ||
                      (d.specialization ?? '').toLowerCase().contains(query)) &&
                  (_selectedSpecialty == null ||
                      d.specialization == _selectedSpecialty),
            )
            .toList();
        final results = widget.sort == null
            ? filtered
            : sortDoctors(filtered, widget.sort!);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (specialties.isNotEmpty) ...[
              SpecialtyChips(
                specialties: specialties,
                selected: _selectedSpecialty,
                allLabel: t.home.allSpecialties,
                onSelected: (value) =>
                    setState(() => _selectedSpecialty = value),
              ),
              16.verticalSpace,
            ],
            Expanded(
              child: results.isEmpty
                  ? const SearchEmptyState()
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      itemCount: results.length,
                      separatorBuilder: (_, _) => 16.verticalSpace,
                      itemBuilder: (context, index) =>
                          DoctorResultCard(doctor: results[index]),
                    ),
            ),
          ],
        );
      },
    );
  }
}
