import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../cubit/favorite_cubit.dart';
import '../cubit/favorite_state.dart';
import '../widgets/favorite_doctor_card.dart';
import '../widgets/favorite_doctors_empty.dart';
import '../widgets/favorite_doctors_shimmer.dart';

class FavoriteDoctorsScreen extends StatelessWidget {
  const FavoriteDoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final patientUid = sl<AuthRepository>().currentUserId;

    if (patientUid == null) {
      return AppBackground(
        child: Scaffold(
          backgroundColor: AppColors.transparent,
          body: Center(
            child: Text(
              t.favorite.pleaseLogin,
              style: context.regular14.textSecondary,
            ),
          ),
        ),
      );
    }

    return BlocProvider(
      create: (context) => FavoriteCubit()..loadFavorites(),
      child: AppBackground(
        child: Scaffold(
          backgroundColor: AppColors.transparent,
          appBar: AppBar(
            backgroundColor: AppColors.transparent,
            elevation: 0,
            leadingWidth: 64.w,
            title: Text(
              t.home.favouriteDoctors,
              style: context.bold.px20.textPrimary,
            ),
            centerTitle: false,
          ),
          body: BlocBuilder<FavoriteCubit, FavoriteState>(
            builder: (context, state) {
              if (state is FavoriteLoading || state is FavoriteInitial) {
                return const FavoriteDoctorsShimmer();
              }
              if (state is FavoriteError) {
                return Center(
                  child: Text(
                    state.message,
                    style: context.regular14.textSecondary,
                  ),
                );
              }
              if (state is FavoriteLoaded) {
                final favoriteDoctors = state.favoriteDoctors;

                if (favoriteDoctors.isEmpty) {
                  return const FavoriteDoctorsEmpty();
                }

                return ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  itemCount: favoriteDoctors.length,
                  separatorBuilder: (context, index) => 16.verticalSpace,
                  itemBuilder: (context, index) =>
                      FavoriteDoctorCard(doctor: favoriteDoctors[index]),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
