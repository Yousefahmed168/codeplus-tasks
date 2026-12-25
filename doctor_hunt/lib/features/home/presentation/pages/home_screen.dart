import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/doctor_sort.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/specialty_chips.dart';
import '../../../../i18n/strings.g.dart';
import '../../../../core/utils/doctor_filters.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/home_doctor_lists.dart';
import '../widgets/home_header.dart';
import '../widgets/home_loading_view.dart';
import '../widgets/home_section_header.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onAvatarTap;
  const HomeScreen({super.key, this.onAvatarTap});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedSpecialty;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..loadHomeData(),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeader(
                    searchController: _searchController,
                    onClearSearch: () {
                      _searchController.clear();
                      setState(() => _selectedSpecialty = null);
                    },
                    onSearchTap: () => context.go(AppRoutes.search),
                    onAvatarTap: widget.onAvatarTap,
                  ),
                  36.verticalSpace,
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      if (state is HomeLoading) return const HomeLoadingView();
                      if (state is HomeError) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 40.h),
                          child: Center(
                            child: Text(
                              state.message,
                              style: context.regular14.textSecondary,
                            ),
                          ),
                        );
                      }
                      if (state is HomeLoaded) {
                        return _buildLoaded(context, state);
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  24.verticalSpace,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoaded(BuildContext context, HomeLoaded state) {
    if (state.doctors.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Center(
          child: Text(
            t.home.noDoctorsAvailableYet,
            style: context.regular14.textSecondary,
          ),
        ),
      );
    }

    final specialties = doctorSpecialtiesOf(state.doctors);
    final popular = _filterBySpecialty(state.popularDoctors);
    final topRated = _filterBySpecialty(state.topRatedDoctors);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(title: t.home.specialties),
        12.verticalSpace,
        SpecialtyChips(
          specialties: specialties,
          selected: _selectedSpecialty,
          allLabel: t.home.allSpecialties,
          onSelected: (value) => setState(() => _selectedSpecialty = value),
        ),
        24.verticalSpace,
        HomeSectionHeader(
          title: t.home.popularDoctor,
          showSeeAll: true,
          onSeeAllTap: () =>
              context.push(AppRoutes.searchFor(DoctorSort.popular)),
        ),
        12.verticalSpace,
        HomePopularDoctorsList(
          doctors: popular,
          favoriteIds: state.favoriteIds,
        ),
        24.verticalSpace,
        HomeSectionHeader(
          title: t.home.topRatedDoctor,
          showSeeAll: true,
          onSeeAllTap: () =>
              context.push(AppRoutes.searchFor(DoctorSort.topRated)),
        ),
        12.verticalSpace,
        HomeTopRatedDoctorsList(
          doctors: topRated,
          favoriteIds: state.favoriteIds,
          onFavoriteTap: (doctor, isFav) =>
              _toggleFavorite(context, doctor, isFav),
        ),
      ],
    );
  }

  List<Doctor> _filterBySpecialty(List<Doctor> doctors) {
    if (_selectedSpecialty == null) return doctors;
    return doctors
        .where((doctor) => doctor.specialization == _selectedSpecialty)
        .toList();
  }

  Future<void> _toggleFavorite(
    BuildContext context,
    Doctor doctor,
    bool isFav,
  ) async {
    final uid = doctor.uid;
    if (uid == null) return;
    final cubit = context.read<HomeCubit>();
    await cubit.toggleFavorite(uid);
    if (isFav && context.mounted) {
      SnackBarHelper.show(
        context,
        t.favorite.doctorRemoved(doctorName: doctor.name ?? ''),
        action: SnackBarAction(
          label: t.common.undo,
          textColor: AppColors.primary,
          onPressed: () => cubit.toggleFavorite(uid),
        ),
        duration: const Duration(seconds: 3),
      );
    }
  }
}
