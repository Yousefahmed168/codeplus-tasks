///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$en common = Translations$common$en._(_root);
	late final Translations$specializations$en specializations = Translations$specializations$en._(_root);
	late final Translations$onboarding$en onboarding = Translations$onboarding$en._(_root);
	late final Translations$roleSelection$en roleSelection = Translations$roleSelection$en._(_root);
	late final Translations$auth$en auth = Translations$auth$en._(_root);
	late final Translations$home$en home = Translations$home$en._(_root);
	late final Translations$findDoctors$en findDoctors = Translations$findDoctors$en._(_root);
	late final Translations$doctorDetails$en doctorDetails = Translations$doctorDetails$en._(_root);
	late final Translations$favorite$en favorite = Translations$favorite$en._(_root);
	late final Translations$appointment$en appointment = Translations$appointment$en._(_root);
	late final Translations$selectTime$en selectTime = Translations$selectTime$en._(_root);
	late final Translations$review$en review = Translations$review$en._(_root);
	late final Translations$admin$en admin = Translations$admin$en._(_root);
	late final Translations$patientProfile$en patientProfile = Translations$patientProfile$en._(_root);
	late final Translations$patientSettings$en patientSettings = Translations$patientSettings$en._(_root);
	late final Translations$privacyPolicy$en privacyPolicy = Translations$privacyPolicy$en._(_root);
	late final Translations$logoutDialog$en logoutDialog = Translations$logoutDialog$en._(_root);
	late final Translations$menu$en menu = Translations$menu$en._(_root);
	late final Translations$appointments$en appointments = Translations$appointments$en._(_root);
	late final Translations$changePassword$en changePassword = Translations$changePassword$en._(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doctor Hunt'
	String get appName => 'Doctor Hunt';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Google'
	String get google => 'Google';

	/// en: 'Continue'
	String get continueBtn => 'Continue';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Get Started'
	String get getStarted => 'Get Started';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Book Now'
	String get bookNow => 'Book Now';

	/// en: 'Next Available'
	String get nextAvailable => 'Next Available';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Confirm Password'
	String get confirmPassword => 'Confirm Password';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Undo'
	String get undo => 'Undo';

	/// en: 'Notice'
	String get notice => 'Notice';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Tap back again to exit'
	String get tapBackAgainToExit => 'Tap back again to exit';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'An error occurred. Please try again'
	String get errorGeneric => 'An error occurred. Please try again';

	/// en: 'Please log in to continue'
	String get loginRequired => 'Please log in to continue';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'English'
	String get languageEnglish => 'English';

	/// en: 'العربية'
	String get languageArabic => 'العربية';

	/// en: 'Language updated'
	String get languageUpdated => 'Language updated';

	late final Translations$common$validation$en validation = Translations$common$validation$en._(_root);

	/// en: 'Not provided'
	String get notProvided => 'Not provided';

	/// en: '\$$amount'
	String amount({required Object amount}) => '\$${amount}';
}

// Path: specializations
class Translations$specializations$en {
	Translations$specializations$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cardiologist'
	String get cardiologist => 'Cardiologist';

	/// en: 'Dermatologist'
	String get dermatologist => 'Dermatologist';

	/// en: 'Pediatrician'
	String get pediatrician => 'Pediatrician';

	/// en: 'Orthopedist'
	String get orthopedist => 'Orthopedist';

	/// en: 'Neurologist'
	String get neurologist => 'Neurologist';

	/// en: 'Ophthalmologist'
	String get ophthalmologist => 'Ophthalmologist';

	/// en: 'Dentist'
	String get dentist => 'Dentist';

	/// en: 'General Practitioner'
	String get generalPractitioner => 'General Practitioner';

	/// en: 'Psychiatrist'
	String get psychiatrist => 'Psychiatrist';

	/// en: 'Urologist'
	String get urologist => 'Urologist';

	/// en: 'ENT Specialist'
	String get entSpecialist => 'ENT Specialist';

	/// en: 'Gynecologist'
	String get gynecologist => 'Gynecologist';

	/// en: 'Pulmonologist'
	String get pulmonologist => 'Pulmonologist';

	/// en: 'Gastroenterologist'
	String get gastroenterologist => 'Gastroenterologist';

	/// en: 'Endocrinologist'
	String get endocrinologist => 'Endocrinologist';

	/// en: 'Rheumatologist'
	String get rheumatologist => 'Rheumatologist';

	/// en: 'Nephrologist'
	String get nephrologist => 'Nephrologist';

	/// en: 'Oncologist'
	String get oncologist => 'Oncologist';

	/// en: 'Hematologist'
	String get hematologist => 'Hematologist';

	/// en: 'Allergist'
	String get allergist => 'Allergist';

	/// en: 'Radiologist'
	String get radiologist => 'Radiologist';

	/// en: 'Anesthesiologist'
	String get anesthesiologist => 'Anesthesiologist';

	/// en: 'Surgeon'
	String get surgeon => 'Surgeon';

	/// en: 'Plastic Surgeon'
	String get plasticSurgeon => 'Plastic Surgeon';
}

// Path: onboarding
class Translations$onboarding$en {
	Translations$onboarding$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<dynamic> get pages => [
		Translations$onboarding$pages$0$en._(_root),
		Translations$onboarding$pages$1$en._(_root),
		Translations$onboarding$pages$2$en._(_root),
	];
}

// Path: roleSelection
class Translations$roleSelection$en {
	Translations$roleSelection$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Choose your role'
	String get title => 'Choose your role';

	/// en: 'The selected role determines the experience and available features.'
	String get subtitle => 'The selected role determines the experience and available features.';

	late final Translations$roleSelection$roles$en roles = Translations$roleSelection$roles$en._(_root);

	/// en: 'Please select a role'
	String get errorNoRole => 'Please select a role';
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$auth$login$en login = Translations$auth$login$en._(_root);
	late final Translations$auth$forgotPassword$en forgotPassword = Translations$auth$forgotPassword$en._(_root);
	late final Translations$auth$register$en register = Translations$auth$register$en._(_root);

	/// en: 'Registration successful'
	String get registrationSuccessful => 'Registration successful';

	late final Translations$auth$errors$en errors = Translations$auth$errors$en._(_root);
}

// Path: home
class Translations$home$en {
	Translations$home$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Popular Doctors'
	String get popularDoctor => 'Popular Doctors';

	/// en: 'Top Rated Doctors'
	String get topRatedDoctor => 'Top Rated Doctors';

	/// en: 'Specialties'
	String get specialties => 'Specialties';

	/// en: 'All'
	String get allSpecialties => 'All';

	/// en: 'Favourite Doctors'
	String get favouriteDoctors => 'Favourite Doctors';

	/// en: 'See all'
	String get seeAll => 'See all';

	/// en: 'Find Your Doctor'
	String get findYourDoctor => 'Find Your Doctor';

	/// en: 'Hello, $name 👋'
	String greeting({required Object name}) => 'Hello, ${name} 👋';

	/// en: 'Search.....'
	String get searchHint => 'Search.....';

	/// en: 'Book Now'
	String get bookNow => 'Book Now';

	/// en: '($count)'
	String reviewsCount({required Object count}) => '(${count})';

	/// en: 'Failed to load doctors'
	String get failedToLoadDoctors => 'Failed to load doctors';

	/// en: 'No doctors available yet'
	String get noDoctorsAvailableYet => 'No doctors available yet';
}

// Path: findDoctors
class Translations$findDoctors$en {
	Translations$findDoctors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Find Doctors'
	String get title => 'Find Doctors';

	/// en: 'Dentist'
	String get searchHint => 'Dentist';

	/// en: 'No doctors found'
	String get noDoctorsFound => 'No doctors found';

	/// en: 'Try a different search term'
	String get tryDifferentSearchTerm => 'Try a different search term';
}

// Path: doctorDetails
class Translations$doctorDetails$en {
	Translations$doctorDetails$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doctor Details'
	String get title => 'Doctor Details';

	/// en: 'Patient'
	String get patient => 'Patient';

	/// en: 'Doctor Info'
	String get doctorInfo => 'Doctor Info';

	/// en: 'Rating'
	String get reviews => 'Rating';

	/// en: 'Patient Reviews'
	String get reviewsTitle => 'Patient Reviews';

	/// en: '$count reviews'
	String reviewsCount({required Object count}) => '${count} reviews';

	/// en: 'No reviews yet'
	String get noReviews => 'No reviews yet';

	/// en: 'Clinic Information'
	String get clinicInfo => 'Clinic Information';

	/// en: 'Location'
	String get location => 'Location';

	/// en: 'Working Days'
	String get workingDays => 'Working Days';

	/// en: 'Working Hours'
	String get workingHours => 'Working Hours';

	/// en: 'Consultation Fee'
	String get consultationFee => 'Consultation Fee';

	/// en: '$doctorName removed from favorites'
	String removedFromFavorites({required Object doctorName}) => '${doctorName} removed from favorites';
}

// Path: favorite
class Translations$favorite$en {
	Translations$favorite$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please log in to view favorites'
	String get pleaseLogin => 'Please log in to view favorites';

	/// en: 'No favorite doctors yet'
	String get noFavoriteDoctors => 'No favorite doctors yet';

	/// en: 'Tap the heart icon on any doctor to add them here'
	String get tapHeartHint => 'Tap the heart icon on any doctor to add them here';

	/// en: '$doctorName removed from favorites'
	String doctorRemoved({required Object doctorName}) => '${doctorName} removed from favorites';

	/// en: '$doctorName added to favorites'
	String doctorAdded({required Object doctorName}) => '${doctorName} added to favorites';
}

// Path: appointment
class Translations$appointment$en {
	Translations$appointment$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Thank You!'
	String get successTitle => 'Thank You!';

	/// en: 'Your Appointment Successful'
	String get successSubtitle => 'Your Appointment Successful';

	/// en: 'You booked an appointment with $doctorName on $date, at $time'
	String successMessage({required Object doctorName, required Object date, required Object time}) => 'You booked an appointment with ${doctorName} on ${date}, at ${time}';

	/// en: 'Done'
	String get doneBtn => 'Done';

	/// en: 'Edit your appointment'
	String get editBtn => 'Edit your appointment';
}

// Path: selectTime
class Translations$selectTime$en {
	Translations$selectTime$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select Time'
	String get title => 'Select Time';

	/// en: 'Today, $date'
	String today({required Object date}) => 'Today, ${date}';

	/// en: 'Tomorrow, $date'
	String tomorrow({required Object date}) => 'Tomorrow, ${date}';

	/// en: 'No slots available'
	String get noSlotsAvailable => 'No slots available';

	/// en: '$count slots available'
	String slotsAvailable({required Object count}) => '${count} slots available';

	/// en: 'Afternoon $count slots'
	String afternoonSlots({required Object count}) => 'Afternoon ${count} slots';

	/// en: 'Evening $count slots'
	String eveningSlots({required Object count}) => 'Evening ${count} slots';

	/// en: 'Proceed'
	String get proceed => 'Proceed';

	/// en: 'This slot was just booked. Pick another time.'
	String get slotJustBooked => 'This slot was just booked. Pick another time.';

	/// en: 'Next availability on $date'
	String nextAvailabilityOn({required Object date}) => 'Next availability on ${date}';

	/// en: 'No upcoming availability'
	String get noUpcomingDates => 'No upcoming availability';

	/// en: 'Clinic location: $location'
	String clinicLocationLabel({required Object location}) => 'Clinic location: ${location}';

	/// en: 'OR'
	String get or => 'OR';

	/// en: 'Contact Clinic'
	String get contactClinic => 'Contact Clinic';
}

// Path: review
class Translations$review$en {
	Translations$review$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Review Appointment'
	String get title => 'Review Appointment';

	/// en: 'Please confirm your appointment details'
	String get subtitle => 'Please confirm your appointment details';

	/// en: 'Doctor'
	String get doctor => 'Doctor';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Time'
	String get time => 'Time';

	/// en: 'Consultation Fee'
	String get fee => 'Consultation Fee';

	/// en: 'Clinic Location'
	String get location => 'Clinic Location';

	/// en: 'Confirm Booking'
	String get confirm => 'Confirm Booking';

	/// en: 'Booking...'
	String get confirming => 'Booking...';
}

// Path: admin
class Translations$admin$en {
	Translations$admin$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$admin$chooseRole$en chooseRole = Translations$admin$chooseRole$en._(_root);
	late final Translations$admin$login$en login = Translations$admin$login$en._(_root);
	late final Translations$admin$doctors$en doctors = Translations$admin$doctors$en._(_root);
	late final Translations$admin$createDoctor$en createDoctor = Translations$admin$createDoctor$en._(_root);
	late final Translations$admin$editDoctor$en editDoctor = Translations$admin$editDoctor$en._(_root);
	late final Translations$admin$doctorDetails$en doctorDetails = Translations$admin$doctorDetails$en._(_root);
	late final Translations$admin$availability$en availability = Translations$admin$availability$en._(_root);
	late final Translations$admin$editProfile$en editProfile = Translations$admin$editProfile$en._(_root);
	late final Translations$admin$appointments$en appointments = Translations$admin$appointments$en._(_root);
	late final Translations$admin$settings$en settings = Translations$admin$settings$en._(_root);
}

// Path: patientProfile
class Translations$patientProfile$en {
	Translations$patientProfile$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => 'Profile';

	/// en: 'Personal information'
	String get personalInfo => 'Personal information';

	/// en: 'Contact Number'
	String get contactNumber => 'Contact Number';

	/// en: 'Date of Birth'
	String get dateOfBirth => 'Date of Birth';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'Male'
	String get male => 'Male';

	/// en: 'Female'
	String get female => 'Female';

	/// en: 'Profile updated successfully'
	String get profileUpdated => 'Profile updated successfully';

	/// en: 'No profile data found'
	String get noProfileData => 'No profile data found';
}

// Path: patientSettings
class Translations$patientSettings$en {
	Translations$patientSettings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Account settings'
	String get accountSettings => 'Account settings';

	/// en: 'Change Password'
	String get changePassword => 'Change Password';

	/// en: 'Notifications'
	String get notifications => 'Notifications';

	/// en: 'Privacy Policy'
	String get privacyPolicy => 'Privacy Policy';

	/// en: 'More options'
	String get moreOptions => 'More options';

	/// en: 'Build version'
	String get buildVersion => 'Build version';
}

// Path: privacyPolicy
class Translations$privacyPolicy$en {
	Translations$privacyPolicy$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Privacy policy'
	String get title => 'Privacy policy';

	/// en: 'Doctor Hunt Apps Privacy Policy'
	String get heading => 'Doctor Hunt Apps Privacy Policy';

	/// en: 'This policy explains what information Doctor Hunt collects, how it is used, and the choices you have. We collect only the data needed to run the service: your account details, your profile information, and the appointments you book.'
	String get intro => 'This policy explains what information Doctor Hunt collects, how it is used, and the choices you have. We collect only the data needed to run the service: your account details, your profile information, and the appointments you book.';

	/// en: 'We do not sell your personal information to third parties.'
	String get bullet1 => 'We do not sell your personal information to third parties.';

	/// en: 'Your appointments and reviews stay private to you and the related doctor.'
	String get bullet2 => 'Your appointments and reviews stay private to you and the related doctor.';

	/// en: 'You can edit or delete your profile information at any time.'
	String get bullet3 => 'You can edit or delete your profile information at any time.';

	/// en: 'Contact us if you have any questions about your data.'
	String get bullet4 => 'Contact us if you have any questions about your data.';

	/// en: 'By using Doctor Hunt you agree to this policy. We may update it from time to time and will notify you about important changes.'
	String get outro => 'By using Doctor Hunt you agree to this policy. We may update it from time to time and will notify you about important changes.';
}

// Path: logoutDialog
class Translations$logoutDialog$en {
	Translations$logoutDialog$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log Out'
	String get title => 'Log Out';

	/// en: 'Are you sure you want to logout?'
	String get confirmMessage => 'Are you sure you want to logout?';
}

// Path: menu
class Translations$menu$en {
	Translations$menu$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Favourites'
	String get favourites => 'Favourites';

	/// en: 'My Appointments'
	String get myAppointments => 'My Appointments';

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Logout'
	String get logout => 'Logout';
}

// Path: appointments
class Translations$appointments$en {
	Translations$appointments$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Appointments'
	String get title => 'Appointments';

	/// en: 'Upcoming'
	String get upcoming => 'Upcoming';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Patient'
	String get patient => 'Patient';

	/// en: 'Appointment date'
	String get appointmentDate => 'Appointment date';

	/// en: 'Appointment time'
	String get appointmentTime => 'Appointment time';

	/// en: 'Consultation fee'
	String get consultationFee => 'Consultation fee';

	/// en: 'View Details'
	String get viewDetails => 'View Details';

	/// en: 'Cancel Appointment'
	String get cancelAppointment => 'Cancel Appointment';

	/// en: 'Rate Doctor'
	String get rateDoctor => 'Rate Doctor';

	/// en: 'Rate Your Visit'
	String get rateDialogTitle => 'Rate Your Visit';

	/// en: 'Comment (optional)'
	String get reviewCommentLabel => 'Comment (optional)';

	/// en: 'Share your experience...'
	String get reviewCommentHint => 'Share your experience...';

	/// en: 'Submit'
	String get submit => 'Submit';

	/// en: 'No upcoming appointments'
	String get noUpcoming => 'No upcoming appointments';

	/// en: 'No completed appointments'
	String get noCompleted => 'No completed appointments';

	/// en: 'No cancelled appointments'
	String get noCancelled => 'No cancelled appointments';

	/// en: 'Cancel Appointment'
	String get cancelConfirmTitle => 'Cancel Appointment';

	/// en: 'Are you sure you want to cancel this appointment?'
	String get cancelConfirmMessage => 'Are you sure you want to cancel this appointment?';

	/// en: 'Appointment cancelled'
	String get cancelSuccess => 'Appointment cancelled';

	/// en: 'Failed to cancel appointment'
	String get cancelFailed => 'Failed to cancel appointment';

	/// en: 'Thank you for your review!'
	String get reviewSuccess => 'Thank you for your review!';

	/// en: 'Failed to submit review'
	String get reviewFailed => 'Failed to submit review';

	/// en: 'Failed to book appointment'
	String get bookingFailed => 'Failed to book appointment';

	/// en: 'This time slot was just booked by someone else. Please choose another one.'
	String get slotUnavailable => 'This time slot was just booked by someone else. Please choose another one.';

	/// en: 'Book an appointment with a doctor to see it here.'
	String get noUpcomingSubtitle => 'Book an appointment with a doctor to see it here.';

	/// en: 'Your completed appointments will appear here.'
	String get noCompletedSubtitle => 'Your completed appointments will appear here.';

	/// en: 'Your cancelled appointments will appear here.'
	String get noCancelledSubtitle => 'Your cancelled appointments will appear here.';
}

// Path: changePassword
class Translations$changePassword$en {
	Translations$changePassword$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Change Password'
	String get title => 'Change Password';

	/// en: 'Current Password'
	String get currentPassword => 'Current Password';

	/// en: 'New Password'
	String get newPassword => 'New Password';

	/// en: 'Confirm New Password'
	String get confirmNewPassword => 'Confirm New Password';

	/// en: 'Update Password'
	String get updatePassword => 'Update Password';

	/// en: 'Updating...'
	String get updating => 'Updating...';

	/// en: 'Password updated successfully'
	String get success => 'Password updated successfully';

	/// en: 'Failed to update password'
	String get failed => 'Failed to update password';

	/// en: 'Please enter your current password'
	String get currentPasswordRequired => 'Please enter your current password';
}

// Path: common.validation
class Translations$common$validation$en {
	Translations$common$validation$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter your email'
	String get enterEmail => 'Enter your email';

	/// en: 'Enter a valid email'
	String get validEmail => 'Enter a valid email';

	/// en: 'Enter your password'
	String get enterPassword => 'Enter your password';

	/// en: 'Min 6 characters'
	String get minPassword => 'Min 6 characters';

	/// en: 'Enter your name'
	String get enterName => 'Enter your name';

	/// en: 'Enter your phone number'
	String get enterPhone => 'Enter your phone number';

	/// en: 'Passwords do not match'
	String get passwordsDoNotMatch => 'Passwords do not match';

	/// en: 'Please confirm your password'
	String get enterConfirmPassword => 'Please confirm your password';

	/// en: 'Please select a role'
	String get selectRole => 'Please select a role';

	/// en: 'Please enter $field'
	String fieldRequired({required Object field}) => 'Please enter ${field}';

	/// en: 'Please enter a valid number'
	String get invalidNumber => 'Please enter a valid number';

	/// en: 'Enter a valid phone number'
	String get validPhone => 'Enter a valid phone number';
}

// Path: onboarding.pages.0
class Translations$onboarding$pages$0$en {
	Translations$onboarding$pages$0$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Find Trusted Doctors'
	String get title => 'Find Trusted Doctors';

	/// en: 'Search by name or specialty to find the right doctor for you.'
	String get description => 'Search by name or specialty to find the right doctor for you.';
}

// Path: onboarding.pages.1
class Translations$onboarding$pages$1$en {
	Translations$onboarding$pages$1$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Choose Best Doctors'
	String get title => 'Choose Best Doctors';

	/// en: 'Compare ratings, reviews and fees to pick the best doctor.'
	String get description => 'Compare ratings, reviews and fees to pick the best doctor.';
}

// Path: onboarding.pages.2
class Translations$onboarding$pages$2$en {
	Translations$onboarding$pages$2$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Easy Appointments'
	String get title => 'Easy Appointments';

	/// en: 'Book your visit in a few taps and manage it in one place.'
	String get description => 'Book your visit in a few taps and manage it in one place.';
}

// Path: roleSelection.roles
class Translations$roleSelection$roles$en {
	Translations$roleSelection$roles$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$roleSelection$roles$patient$en patient = Translations$roleSelection$roles$patient$en._(_root);
}

// Path: auth.login
class Translations$auth$login$en {
	Translations$auth$login$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome back'
	String get title => 'Welcome back';

	/// en: 'You can search doctors, book appointments and manage your health'
	String get subtitle => 'You can search doctors, book appointments and manage your health';

	/// en: 'Forgot password'
	String get forgotPassword => 'Forgot password';

	/// en: 'Dont have an account? '
	String get noAccount => 'Dont have an account? ';

	/// en: 'Join us'
	String get joinUs => 'Join us';

	/// en: 'Login'
	String get submitBtn => 'Login';

	/// en: 'Logging in...'
	String get loggingIn => 'Logging in...';
}

// Path: auth.forgotPassword
class Translations$auth$forgotPassword$en {
	Translations$auth$forgotPassword$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forgot password'
	String get title => 'Forgot password';

	/// en: 'Enter your email and we will send you a link to reset your password.'
	String get subtitle => 'Enter your email and we will send you a link to reset your password.';

	/// en: 'Send Reset Link'
	String get send => 'Send Reset Link';

	/// en: 'Sending...'
	String get sending => 'Sending...';

	/// en: 'Check your email'
	String get sentTitle => 'Check your email';

	/// en: 'We sent a password reset link to $email. Open the link to choose a new password.'
	String sentSubtitle({required Object email}) => 'We sent a password reset link to ${email}. Open the link to choose a new password.';

	/// en: 'Can't find it? Check your spam or junk folder.'
	String get checkSpam => 'Can\'t find it? Check your spam or junk folder.';

	/// en: 'Resend email'
	String get resend => 'Resend email';

	/// en: 'Resend in $seconds s'
	String resendIn({required Object seconds}) => 'Resend in ${seconds} s';

	/// en: 'Resending...'
	String get resendSending => 'Resending...';

	/// en: 'Back to login'
	String get backToLogin => 'Back to login';
}

// Path: auth.register
class Translations$auth$register$en {
	Translations$auth$register$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Join us to start searching'
	String get title => 'Join us to start searching';

	/// en: 'You can search doctors, book appointments and manage your health'
	String get subtitle => 'You can search doctors, book appointments and manage your health';

	/// en: 'I agree with the '
	String get termsPrefix => 'I agree with the ';

	/// en: 'Terms of Service'
	String get terms => 'Terms of Service';

	/// en: ' and '
	String get termsAnd => ' and ';

	/// en: 'Privacy Policy'
	String get privacy => 'Privacy Policy';

	/// en: 'Please accept the terms'
	String get acceptTermsError => 'Please accept the terms';

	/// en: 'Have an account? '
	String get haveAccount => 'Have an account? ';

	/// en: 'Log in'
	String get loginLink => 'Log in';

	/// en: 'Sign up'
	String get submitBtn => 'Sign up';

	/// en: 'Creating account...'
	String get creatingAccount => 'Creating account...';
}

// Path: auth.errors
class Translations$auth$errors$en {
	Translations$auth$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No account found with this email.'
	String get noAccountFound => 'No account found with this email.';

	/// en: 'You cannot log in here. Please use the admin login screen.'
	String get useAdminLogin => 'You cannot log in here. Please use the admin login screen.';

	/// en: 'User not found after login'
	String get userNotFound => 'User not found after login';

	/// en: 'Invalid email or password'
	String get invalidCredentials => 'Invalid email or password';

	/// en: 'An account already exists with this email'
	String get emailAlreadyInUse => 'An account already exists with this email';

	/// en: 'Password is too weak'
	String get weakPassword => 'Password is too weak';

	/// en: 'Invalid email address'
	String get invalidEmail => 'Invalid email address';

	/// en: 'This account has been disabled'
	String get userDisabled => 'This account has been disabled';

	/// en: 'Too many attempts. Please try again later'
	String get tooManyRequests => 'Too many attempts. Please try again later';

	/// en: 'Network error. Check your connection'
	String get networkRequestFailed => 'Network error. Check your connection';
}

// Path: admin.chooseRole
class Translations$admin$chooseRole$en {
	Translations$admin$chooseRole$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Admin'
	String get title => 'Admin';

	/// en: 'Manage doctors and app settings'
	String get description => 'Manage doctors and app settings';
}

// Path: admin.login
class Translations$admin$login$en {
	Translations$admin$login$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome Back!'
	String get title => 'Welcome Back!';

	/// en: 'Login to your admin account'
	String get subtitle => 'Login to your admin account';

	/// en: 'Remember me'
	String get rememberMe => 'Remember me';

	/// en: 'Login'
	String get loginBtn => 'Login';

	/// en: 'Secure admin access only'
	String get secureAccess => 'Secure admin access only';

	/// en: 'Access denied. You are not an admin.'
	String get accessDenied => 'Access denied. You are not an admin.';
}

// Path: admin.doctors
class Translations$admin$doctors$en {
	Translations$admin$doctors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doctors'
	String get title => 'Doctors';

	/// en: 'Add Doctor'
	String get addDoctor => 'Add Doctor';

	/// en: 'Search doctors...'
	String get searchHint => 'Search doctors...';

	/// en: 'Total Doctors'
	String get totalDoctors => 'Total Doctors';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'All'
	String get allSpecialties => 'All';

	/// en: 'No doctors found'
	String get noDoctorsFound => 'No doctors found';

	/// en: 'Change Doctor Status'
	String get statusConfirmTitle => 'Change Doctor Status';

	/// en: 'Activate'
	String get activate => 'Activate';

	/// en: 'Deactivate'
	String get deactivate => 'Deactivate';

	/// en: 'Are you sure you want to activate Dr. @name?'
	String get activateConfirm => 'Are you sure you want to activate Dr. @name?';

	/// en: 'Are you sure you want to deactivate Dr. @name? The doctor will be hidden from patients.'
	String get deactivateConfirm => 'Are you sure you want to deactivate Dr. @name? The doctor will be hidden from patients.';

	/// en: 'Dr. @name activated'
	String get activated => 'Dr. @name activated';

	/// en: 'Dr. @name deactivated'
	String get deactivated => 'Dr. @name deactivated';

	/// en: 'Delete Doctor'
	String get delete => 'Delete Doctor';

	/// en: 'Deleting...'
	String get deleting => 'Deleting...';

	/// en: 'Delete Doctor'
	String get deleteConfirmTitle => 'Delete Doctor';

	/// en: 'Are you sure you want to delete Dr. @name? This permanently removes the doctor profile and cannot be undone. Past appointments are kept.'
	String get deleteConfirm => 'Are you sure you want to delete Dr. @name? This permanently removes the doctor profile and cannot be undone. Past appointments are kept.';

	/// en: 'Dr. @name deleted'
	String get deleted => 'Dr. @name deleted';

	/// en: 'Failed to delete doctor'
	String get deleteFailed => 'Failed to delete doctor';
}

// Path: admin.createDoctor
class Translations$admin$createDoctor$en {
	Translations$admin$createDoctor$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Create Doctor'
	String get title => 'Create Doctor';

	/// en: 'Doctor Name'
	String get nameLabel => 'Doctor Name';

	/// en: 'e.g. Dr. Ahmed Ali'
	String get nameHint => 'e.g. Dr. Ahmed Ali';

	/// en: 'Specialty'
	String get specialtyLabel => 'Specialty';

	/// en: 'Select specialty'
	String get specialtyHint => 'Select specialty';

	/// en: 'Consultation Fee'
	String get feeLabel => 'Consultation Fee';

	/// en: 'e.g. \$28.00'
	String get feeHint => 'e.g. \$28.00';

	/// en: 'Doctor Status'
	String get statusLabel => 'Doctor Status';

	/// en: 'Active & Available'
	String get statusSubtitle => 'Active & Available';

	/// en: 'Add photo'
	String get addPhoto => 'Add photo';

	/// en: 'Tap photo to change'
	String get tapPhotoToChange => 'Tap photo to change';

	/// en: 'Create Doctor'
	String get createBtn => 'Create Doctor';

	/// en: 'Creating...'
	String get creatingBtn => 'Creating...';

	/// en: 'Doctor created successfully'
	String get success => 'Doctor created successfully';

	/// en: 'Failed to create doctor'
	String get failed => 'Failed to create doctor';
}

// Path: admin.editDoctor
class Translations$admin$editDoctor$en {
	Translations$admin$editDoctor$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Edit Doctor'
	String get title => 'Edit Doctor';

	/// en: 'Save Changes'
	String get updateBtn => 'Save Changes';

	/// en: 'Saving...'
	String get updatingBtn => 'Saving...';

	/// en: 'Doctor updated successfully'
	String get success => 'Doctor updated successfully';

	/// en: 'Failed to update doctor'
	String get failed => 'Failed to update doctor';
}

// Path: admin.doctorDetails
class Translations$admin$doctorDetails$en {
	Translations$admin$doctorDetails$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doctor Details'
	String get title => 'Doctor Details';

	/// en: 'Specialty'
	String get specialty => 'Specialty';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Inactive'
	String get inactive => 'Inactive';

	/// en: 'Review Count'
	String get reviewCount => 'Review Count';

	/// en: 'Edit Doctor'
	String get editDoctor => 'Edit Doctor';
}

// Path: admin.availability
class Translations$admin$availability$en {
	Translations$admin$availability$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Doctor Availability'
	String get title => 'Doctor Availability';

	/// en: 'Working Days'
	String get workingDays => 'Working Days';

	/// en: 'Working Hours'
	String get workingHours => 'Working Hours';

	/// en: 'START TIME'
	String get startTime => 'START TIME';

	/// en: 'END TIME'
	String get endTime => 'END TIME';

	/// en: '$count days enabled'
	String daysEnabled({required Object count}) => '${count} days enabled';

	/// en: 'SLOT DURATION'
	String get slotDuration => 'SLOT DURATION';

	/// en: '$count Minutes'
	String minutes({required Object count}) => '${count} Minutes';

	late final Translations$admin$availability$days$en days = Translations$admin$availability$days$en._(_root);

	/// en: 'Availability updated successfully'
	String get updated => 'Availability updated successfully';

	/// en: 'Failed to update availability'
	String get failed => 'Failed to update availability';
}

// Path: admin.editProfile
class Translations$admin$editProfile$en {
	Translations$admin$editProfile$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Edit Profile'
	String get title => 'Edit Profile';

	/// en: 'Tap photo to change'
	String get tapPhotoToChange => 'Tap photo to change';

	/// en: 'FULL NAME'
	String get fullName => 'FULL NAME';

	/// en: 'e.g. John Smith'
	String get nameHint => 'e.g. John Smith';

	/// en: 'EMAIL ADDRESS'
	String get emailAddress => 'EMAIL ADDRESS';

	/// en: 'CLINIC LOCATION'
	String get clinicLocation => 'CLINIC LOCATION';

	/// en: '123 Main St, Downtown, City'
	String get clinicLocationHint => '123 Main St, Downtown, City';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Saving...'
	String get saving => 'Saving...';

	/// en: 'Email change requires re-authentication'
	String get reauthRequired => 'Email change requires re-authentication';

	/// en: 'Profile updated successfully'
	String get success => 'Profile updated successfully';

	/// en: 'Failed to update profile'
	String get failed => 'Failed to update profile';
}

// Path: admin.appointments
class Translations$admin$appointments$en {
	Translations$admin$appointments$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Appointments'
	String get title => 'Appointments';

	/// en: 'Appointment Details'
	String get detailsTitle => 'Appointment Details';

	/// en: 'Appointment not found.'
	String get notFound => 'Appointment not found.';

	/// en: 'Mark as Completed'
	String get markCompleted => 'Mark as Completed';

	/// en: 'Cancel Appointment'
	String get cancelAppointment => 'Cancel Appointment';

	/// en: 'View Details'
	String get viewDetails => 'View Details';

	/// en: 'Patient'
	String get patient => 'Patient';

	/// en: 'Doctor'
	String get doctor => 'Doctor';

	/// en: 'Appointment'
	String get appointment => 'Appointment';

	/// en: 'All'
	String get all => 'All';

	/// en: 'Upcoming'
	String get upcoming => 'Upcoming';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Time'
	String get time => 'Time';

	/// en: 'Fee'
	String get fee => 'Fee';

	/// en: 'Consultation fee'
	String get consultationFee => 'Consultation fee';

	/// en: 'Clinic location'
	String get clinicLocation => 'Clinic location';

	/// en: 'Complete Appointment'
	String get completeConfirmTitle => 'Complete Appointment';

	/// en: 'Are you sure you want to mark this appointment as completed?'
	String get completeConfirmMessage => 'Are you sure you want to mark this appointment as completed?';

	/// en: 'Cancel Appointment'
	String get cancelConfirmTitle => 'Cancel Appointment';

	/// en: 'Are you sure you want to cancel this appointment?'
	String get cancelConfirmMessage => 'Are you sure you want to cancel this appointment?';

	/// en: 'Appointment marked as completed'
	String get completeSuccess => 'Appointment marked as completed';

	/// en: 'Appointment cancelled successfully'
	String get cancelSuccess => 'Appointment cancelled successfully';

	/// en: 'No appointments yet'
	String get noAll => 'No appointments yet';

	/// en: 'No upcoming appointments'
	String get noUpcoming => 'No upcoming appointments';

	/// en: 'No completed appointments'
	String get noCompleted => 'No completed appointments';

	/// en: 'No cancelled appointments'
	String get noCancelled => 'No cancelled appointments';
}

// Path: admin.settings
class Translations$admin$settings$en {
	Translations$admin$settings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Account'
	String get account => 'Account';

	/// en: 'Admin Profile'
	String get adminProfile => 'Admin Profile';

	/// en: 'Edit admin details & central clinic location'
	String get adminProfileDesc => 'Edit admin details & central clinic location';

	/// en: 'Change Password'
	String get changePassword => 'Change Password';

	/// en: 'Update admin security credentials'
	String get changePasswordDesc => 'Update admin security credentials';

	/// en: 'App Information'
	String get appInformation => 'App Information';

	/// en: 'App version'
	String get appVersion => 'App version';

	/// en: 'Administrator'
	String get adminFallbackName => 'Administrator';
}

// Path: roleSelection.roles.patient
class Translations$roleSelection$roles$patient$en {
	Translations$roleSelection$roles$patient$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Patient'
	String get title => 'Patient';

	/// en: 'Find doctors, book appointments, and manage your visits.'
	String get description => 'Find doctors, book appointments, and manage your visits.';
}

// Path: admin.availability.days
class Translations$admin$availability$days$en {
	Translations$admin$availability$days$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monday'
	String get monday => 'Monday';

	/// en: 'Tuesday'
	String get tuesday => 'Tuesday';

	/// en: 'Wednesday'
	String get wednesday => 'Wednesday';

	/// en: 'Thursday'
	String get thursday => 'Thursday';

	/// en: 'Friday'
	String get friday => 'Friday';

	/// en: 'Saturday'
	String get saturday => 'Saturday';

	/// en: 'Sunday'
	String get sunday => 'Sunday';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.appName' => 'Doctor Hunt',
			'common.email' => 'Email',
			'common.password' => 'Password',
			'common.google' => 'Google',
			'common.continueBtn' => 'Continue',
			'common.skip' => 'Skip',
			'common.next' => 'Next',
			'common.getStarted' => 'Get Started',
			'common.name' => 'Name',
			'common.bookNow' => 'Book Now',
			'common.nextAvailable' => 'Next Available',
			'common.search' => 'Search',
			'common.phone' => 'Phone',
			'common.confirmPassword' => 'Confirm Password',
			'common.logout' => 'Logout',
			'common.ok' => 'OK',
			'common.cancel' => 'Cancel',
			'common.undo' => 'Undo',
			'common.notice' => 'Notice',
			'common.confirm' => 'Confirm',
			'common.edit' => 'Edit',
			'common.delete' => 'Delete',
			'common.tapBackAgainToExit' => 'Tap back again to exit',
			'common.loading' => 'Loading...',
			'common.errorGeneric' => 'An error occurred. Please try again',
			'common.loginRequired' => 'Please log in to continue',
			'common.language' => 'Language',
			'common.languageEnglish' => 'English',
			'common.languageArabic' => 'العربية',
			'common.languageUpdated' => 'Language updated',
			'common.validation.enterEmail' => 'Enter your email',
			'common.validation.validEmail' => 'Enter a valid email',
			'common.validation.enterPassword' => 'Enter your password',
			'common.validation.minPassword' => 'Min 6 characters',
			'common.validation.enterName' => 'Enter your name',
			'common.validation.enterPhone' => 'Enter your phone number',
			'common.validation.passwordsDoNotMatch' => 'Passwords do not match',
			'common.validation.enterConfirmPassword' => 'Please confirm your password',
			'common.validation.selectRole' => 'Please select a role',
			'common.validation.fieldRequired' => ({required Object field}) => 'Please enter ${field}',
			'common.validation.invalidNumber' => 'Please enter a valid number',
			'common.validation.validPhone' => 'Enter a valid phone number',
			'common.notProvided' => 'Not provided',
			'common.amount' => ({required Object amount}) => '\$${amount}',
			'specializations.cardiologist' => 'Cardiologist',
			'specializations.dermatologist' => 'Dermatologist',
			'specializations.pediatrician' => 'Pediatrician',
			'specializations.orthopedist' => 'Orthopedist',
			'specializations.neurologist' => 'Neurologist',
			'specializations.ophthalmologist' => 'Ophthalmologist',
			'specializations.dentist' => 'Dentist',
			'specializations.generalPractitioner' => 'General Practitioner',
			'specializations.psychiatrist' => 'Psychiatrist',
			'specializations.urologist' => 'Urologist',
			'specializations.entSpecialist' => 'ENT Specialist',
			'specializations.gynecologist' => 'Gynecologist',
			'specializations.pulmonologist' => 'Pulmonologist',
			'specializations.gastroenterologist' => 'Gastroenterologist',
			'specializations.endocrinologist' => 'Endocrinologist',
			'specializations.rheumatologist' => 'Rheumatologist',
			'specializations.nephrologist' => 'Nephrologist',
			'specializations.oncologist' => 'Oncologist',
			'specializations.hematologist' => 'Hematologist',
			'specializations.allergist' => 'Allergist',
			'specializations.radiologist' => 'Radiologist',
			'specializations.anesthesiologist' => 'Anesthesiologist',
			'specializations.surgeon' => 'Surgeon',
			'specializations.plasticSurgeon' => 'Plastic Surgeon',
			'onboarding.pages.0.title' => 'Find Trusted Doctors',
			'onboarding.pages.0.description' => 'Search by name or specialty to find the right doctor for you.',
			'onboarding.pages.1.title' => 'Choose Best Doctors',
			'onboarding.pages.1.description' => 'Compare ratings, reviews and fees to pick the best doctor.',
			'onboarding.pages.2.title' => 'Easy Appointments',
			'onboarding.pages.2.description' => 'Book your visit in a few taps and manage it in one place.',
			'roleSelection.title' => 'Choose your role',
			'roleSelection.subtitle' => 'The selected role determines the experience and available features.',
			'roleSelection.roles.patient.title' => 'Patient',
			'roleSelection.roles.patient.description' => 'Find doctors, book appointments, and manage your visits.',
			'roleSelection.errorNoRole' => 'Please select a role',
			'auth.login.title' => 'Welcome back',
			'auth.login.subtitle' => 'You can search doctors, book appointments and manage your health',
			'auth.login.forgotPassword' => 'Forgot password',
			'auth.login.noAccount' => 'Dont have an account? ',
			'auth.login.joinUs' => 'Join us',
			'auth.login.submitBtn' => 'Login',
			'auth.login.loggingIn' => 'Logging in...',
			'auth.forgotPassword.title' => 'Forgot password',
			'auth.forgotPassword.subtitle' => 'Enter your email and we will send you a link to reset your password.',
			'auth.forgotPassword.send' => 'Send Reset Link',
			'auth.forgotPassword.sending' => 'Sending...',
			'auth.forgotPassword.sentTitle' => 'Check your email',
			'auth.forgotPassword.sentSubtitle' => ({required Object email}) => 'We sent a password reset link to ${email}. Open the link to choose a new password.',
			'auth.forgotPassword.checkSpam' => 'Can\'t find it? Check your spam or junk folder.',
			'auth.forgotPassword.resend' => 'Resend email',
			'auth.forgotPassword.resendIn' => ({required Object seconds}) => 'Resend in ${seconds} s',
			'auth.forgotPassword.resendSending' => 'Resending...',
			'auth.forgotPassword.backToLogin' => 'Back to login',
			'auth.register.title' => 'Join us to start searching',
			'auth.register.subtitle' => 'You can search doctors, book appointments and manage your health',
			'auth.register.termsPrefix' => 'I agree with the ',
			'auth.register.terms' => 'Terms of Service',
			'auth.register.termsAnd' => ' and ',
			'auth.register.privacy' => 'Privacy Policy',
			'auth.register.acceptTermsError' => 'Please accept the terms',
			'auth.register.haveAccount' => 'Have an account? ',
			'auth.register.loginLink' => 'Log in',
			'auth.register.submitBtn' => 'Sign up',
			'auth.register.creatingAccount' => 'Creating account...',
			'auth.registrationSuccessful' => 'Registration successful',
			'auth.errors.noAccountFound' => 'No account found with this email.',
			'auth.errors.useAdminLogin' => 'You cannot log in here. Please use the admin login screen.',
			'auth.errors.userNotFound' => 'User not found after login',
			'auth.errors.invalidCredentials' => 'Invalid email or password',
			'auth.errors.emailAlreadyInUse' => 'An account already exists with this email',
			'auth.errors.weakPassword' => 'Password is too weak',
			'auth.errors.invalidEmail' => 'Invalid email address',
			'auth.errors.userDisabled' => 'This account has been disabled',
			'auth.errors.tooManyRequests' => 'Too many attempts. Please try again later',
			'auth.errors.networkRequestFailed' => 'Network error. Check your connection',
			'home.popularDoctor' => 'Popular Doctors',
			'home.topRatedDoctor' => 'Top Rated Doctors',
			'home.specialties' => 'Specialties',
			'home.allSpecialties' => 'All',
			'home.favouriteDoctors' => 'Favourite Doctors',
			'home.seeAll' => 'See all',
			'home.findYourDoctor' => 'Find Your Doctor',
			'home.greeting' => ({required Object name}) => 'Hello, ${name} 👋',
			'home.searchHint' => 'Search.....',
			'home.bookNow' => 'Book Now',
			'home.reviewsCount' => ({required Object count}) => '(${count})',
			'home.failedToLoadDoctors' => 'Failed to load doctors',
			'home.noDoctorsAvailableYet' => 'No doctors available yet',
			'findDoctors.title' => 'Find Doctors',
			'findDoctors.searchHint' => 'Dentist',
			'findDoctors.noDoctorsFound' => 'No doctors found',
			'findDoctors.tryDifferentSearchTerm' => 'Try a different search term',
			'doctorDetails.title' => 'Doctor Details',
			'doctorDetails.patient' => 'Patient',
			'doctorDetails.doctorInfo' => 'Doctor Info',
			'doctorDetails.reviews' => 'Rating',
			'doctorDetails.reviewsTitle' => 'Patient Reviews',
			'doctorDetails.reviewsCount' => ({required Object count}) => '${count} reviews',
			'doctorDetails.noReviews' => 'No reviews yet',
			'doctorDetails.clinicInfo' => 'Clinic Information',
			'doctorDetails.location' => 'Location',
			'doctorDetails.workingDays' => 'Working Days',
			'doctorDetails.workingHours' => 'Working Hours',
			'doctorDetails.consultationFee' => 'Consultation Fee',
			'doctorDetails.removedFromFavorites' => ({required Object doctorName}) => '${doctorName} removed from favorites',
			'favorite.pleaseLogin' => 'Please log in to view favorites',
			'favorite.noFavoriteDoctors' => 'No favorite doctors yet',
			'favorite.tapHeartHint' => 'Tap the heart icon on any doctor to add them here',
			'favorite.doctorRemoved' => ({required Object doctorName}) => '${doctorName} removed from favorites',
			'favorite.doctorAdded' => ({required Object doctorName}) => '${doctorName} added to favorites',
			'appointment.successTitle' => 'Thank You!',
			'appointment.successSubtitle' => 'Your Appointment Successful',
			'appointment.successMessage' => ({required Object doctorName, required Object date, required Object time}) => 'You booked an appointment with ${doctorName} on ${date}, at ${time}',
			'appointment.doneBtn' => 'Done',
			'appointment.editBtn' => 'Edit your appointment',
			'selectTime.title' => 'Select Time',
			'selectTime.today' => ({required Object date}) => 'Today, ${date}',
			'selectTime.tomorrow' => ({required Object date}) => 'Tomorrow, ${date}',
			'selectTime.noSlotsAvailable' => 'No slots available',
			'selectTime.slotsAvailable' => ({required Object count}) => '${count} slots available',
			'selectTime.afternoonSlots' => ({required Object count}) => 'Afternoon ${count} slots',
			'selectTime.eveningSlots' => ({required Object count}) => 'Evening ${count} slots',
			'selectTime.proceed' => 'Proceed',
			'selectTime.slotJustBooked' => 'This slot was just booked. Pick another time.',
			'selectTime.nextAvailabilityOn' => ({required Object date}) => 'Next availability on ${date}',
			'selectTime.noUpcomingDates' => 'No upcoming availability',
			'selectTime.clinicLocationLabel' => ({required Object location}) => 'Clinic location: ${location}',
			'selectTime.or' => 'OR',
			'selectTime.contactClinic' => 'Contact Clinic',
			'review.title' => 'Review Appointment',
			'review.subtitle' => 'Please confirm your appointment details',
			'review.doctor' => 'Doctor',
			'review.date' => 'Date',
			'review.time' => 'Time',
			'review.fee' => 'Consultation Fee',
			'review.location' => 'Clinic Location',
			'review.confirm' => 'Confirm Booking',
			'review.confirming' => 'Booking...',
			'admin.chooseRole.title' => 'Admin',
			'admin.chooseRole.description' => 'Manage doctors and app settings',
			'admin.login.title' => 'Welcome Back!',
			'admin.login.subtitle' => 'Login to your admin account',
			'admin.login.rememberMe' => 'Remember me',
			'admin.login.loginBtn' => 'Login',
			'admin.login.secureAccess' => 'Secure admin access only',
			'admin.login.accessDenied' => 'Access denied. You are not an admin.',
			'admin.doctors.title' => 'Doctors',
			'admin.doctors.addDoctor' => 'Add Doctor',
			'admin.doctors.searchHint' => 'Search doctors...',
			'admin.doctors.totalDoctors' => 'Total Doctors',
			'admin.doctors.active' => 'Active',
			'admin.doctors.allSpecialties' => 'All',
			'admin.doctors.noDoctorsFound' => 'No doctors found',
			'admin.doctors.statusConfirmTitle' => 'Change Doctor Status',
			'admin.doctors.activate' => 'Activate',
			'admin.doctors.deactivate' => 'Deactivate',
			'admin.doctors.activateConfirm' => 'Are you sure you want to activate Dr. @name?',
			'admin.doctors.deactivateConfirm' => 'Are you sure you want to deactivate Dr. @name? The doctor will be hidden from patients.',
			'admin.doctors.activated' => 'Dr. @name activated',
			'admin.doctors.deactivated' => 'Dr. @name deactivated',
			'admin.doctors.delete' => 'Delete Doctor',
			'admin.doctors.deleting' => 'Deleting...',
			'admin.doctors.deleteConfirmTitle' => 'Delete Doctor',
			'admin.doctors.deleteConfirm' => 'Are you sure you want to delete Dr. @name? This permanently removes the doctor profile and cannot be undone. Past appointments are kept.',
			'admin.doctors.deleted' => 'Dr. @name deleted',
			'admin.doctors.deleteFailed' => 'Failed to delete doctor',
			'admin.createDoctor.title' => 'Create Doctor',
			'admin.createDoctor.nameLabel' => 'Doctor Name',
			'admin.createDoctor.nameHint' => 'e.g. Dr. Ahmed Ali',
			'admin.createDoctor.specialtyLabel' => 'Specialty',
			'admin.createDoctor.specialtyHint' => 'Select specialty',
			'admin.createDoctor.feeLabel' => 'Consultation Fee',
			'admin.createDoctor.feeHint' => 'e.g. \$28.00',
			'admin.createDoctor.statusLabel' => 'Doctor Status',
			'admin.createDoctor.statusSubtitle' => 'Active & Available',
			'admin.createDoctor.addPhoto' => 'Add photo',
			'admin.createDoctor.tapPhotoToChange' => 'Tap photo to change',
			'admin.createDoctor.createBtn' => 'Create Doctor',
			'admin.createDoctor.creatingBtn' => 'Creating...',
			'admin.createDoctor.success' => 'Doctor created successfully',
			'admin.createDoctor.failed' => 'Failed to create doctor',
			'admin.editDoctor.title' => 'Edit Doctor',
			'admin.editDoctor.updateBtn' => 'Save Changes',
			'admin.editDoctor.updatingBtn' => 'Saving...',
			'admin.editDoctor.success' => 'Doctor updated successfully',
			'admin.editDoctor.failed' => 'Failed to update doctor',
			'admin.doctorDetails.title' => 'Doctor Details',
			'admin.doctorDetails.specialty' => 'Specialty',
			'admin.doctorDetails.active' => 'Active',
			'admin.doctorDetails.inactive' => 'Inactive',
			'admin.doctorDetails.reviewCount' => 'Review Count',
			'admin.doctorDetails.editDoctor' => 'Edit Doctor',
			'admin.availability.title' => 'Doctor Availability',
			'admin.availability.workingDays' => 'Working Days',
			'admin.availability.workingHours' => 'Working Hours',
			'admin.availability.startTime' => 'START TIME',
			'admin.availability.endTime' => 'END TIME',
			'admin.availability.daysEnabled' => ({required Object count}) => '${count} days enabled',
			'admin.availability.slotDuration' => 'SLOT DURATION',
			'admin.availability.minutes' => ({required Object count}) => '${count} Minutes',
			'admin.availability.days.monday' => 'Monday',
			'admin.availability.days.tuesday' => 'Tuesday',
			'admin.availability.days.wednesday' => 'Wednesday',
			'admin.availability.days.thursday' => 'Thursday',
			'admin.availability.days.friday' => 'Friday',
			'admin.availability.days.saturday' => 'Saturday',
			'admin.availability.days.sunday' => 'Sunday',
			'admin.availability.updated' => 'Availability updated successfully',
			'admin.availability.failed' => 'Failed to update availability',
			'admin.editProfile.title' => 'Edit Profile',
			'admin.editProfile.tapPhotoToChange' => 'Tap photo to change',
			'admin.editProfile.fullName' => 'FULL NAME',
			'admin.editProfile.nameHint' => 'e.g. John Smith',
			'admin.editProfile.emailAddress' => 'EMAIL ADDRESS',
			'admin.editProfile.clinicLocation' => 'CLINIC LOCATION',
			'admin.editProfile.clinicLocationHint' => '123 Main St, Downtown, City',
			'admin.editProfile.saveChanges' => 'Save Changes',
			'admin.editProfile.saving' => 'Saving...',
			'admin.editProfile.reauthRequired' => 'Email change requires re-authentication',
			'admin.editProfile.success' => 'Profile updated successfully',
			'admin.editProfile.failed' => 'Failed to update profile',
			'admin.appointments.title' => 'Appointments',
			'admin.appointments.detailsTitle' => 'Appointment Details',
			'admin.appointments.notFound' => 'Appointment not found.',
			'admin.appointments.markCompleted' => 'Mark as Completed',
			'admin.appointments.cancelAppointment' => 'Cancel Appointment',
			'admin.appointments.viewDetails' => 'View Details',
			'admin.appointments.patient' => 'Patient',
			'admin.appointments.doctor' => 'Doctor',
			'admin.appointments.appointment' => 'Appointment',
			'admin.appointments.all' => 'All',
			'admin.appointments.upcoming' => 'Upcoming',
			'admin.appointments.completed' => 'Completed',
			'admin.appointments.cancelled' => 'Cancelled',
			'admin.appointments.date' => 'Date',
			'admin.appointments.time' => 'Time',
			'admin.appointments.fee' => 'Fee',
			'admin.appointments.consultationFee' => 'Consultation fee',
			'admin.appointments.clinicLocation' => 'Clinic location',
			'admin.appointments.completeConfirmTitle' => 'Complete Appointment',
			'admin.appointments.completeConfirmMessage' => 'Are you sure you want to mark this appointment as completed?',
			'admin.appointments.cancelConfirmTitle' => 'Cancel Appointment',
			'admin.appointments.cancelConfirmMessage' => 'Are you sure you want to cancel this appointment?',
			'admin.appointments.completeSuccess' => 'Appointment marked as completed',
			'admin.appointments.cancelSuccess' => 'Appointment cancelled successfully',
			'admin.appointments.noAll' => 'No appointments yet',
			'admin.appointments.noUpcoming' => 'No upcoming appointments',
			'admin.appointments.noCompleted' => 'No completed appointments',
			'admin.appointments.noCancelled' => 'No cancelled appointments',
			'admin.settings.title' => 'Settings',
			'admin.settings.account' => 'Account',
			'admin.settings.adminProfile' => 'Admin Profile',
			'admin.settings.adminProfileDesc' => 'Edit admin details & central clinic location',
			'admin.settings.changePassword' => 'Change Password',
			'admin.settings.changePasswordDesc' => 'Update admin security credentials',
			'admin.settings.appInformation' => 'App Information',
			'admin.settings.appVersion' => 'App version',
			'admin.settings.adminFallbackName' => 'Administrator',
			'patientProfile.title' => 'Profile',
			'patientProfile.personalInfo' => 'Personal information',
			'patientProfile.contactNumber' => 'Contact Number',
			'patientProfile.dateOfBirth' => 'Date of Birth',
			'patientProfile.gender' => 'Gender',
			'patientProfile.male' => 'Male',
			'patientProfile.female' => 'Female',
			'patientProfile.profileUpdated' => 'Profile updated successfully',
			'patientProfile.noProfileData' => 'No profile data found',
			'patientSettings.title' => 'Settings',
			'patientSettings.accountSettings' => 'Account settings',
			'patientSettings.changePassword' => 'Change Password',
			'patientSettings.notifications' => 'Notifications',
			'patientSettings.privacyPolicy' => 'Privacy Policy',
			'patientSettings.moreOptions' => 'More options',
			'patientSettings.buildVersion' => 'Build version',
			'privacyPolicy.title' => 'Privacy policy',
			'privacyPolicy.heading' => 'Doctor Hunt Apps Privacy Policy',
			'privacyPolicy.intro' => 'This policy explains what information Doctor Hunt collects, how it is used, and the choices you have. We collect only the data needed to run the service: your account details, your profile information, and the appointments you book.',
			'privacyPolicy.bullet1' => 'We do not sell your personal information to third parties.',
			'privacyPolicy.bullet2' => 'Your appointments and reviews stay private to you and the related doctor.',
			'privacyPolicy.bullet3' => 'You can edit or delete your profile information at any time.',
			'privacyPolicy.bullet4' => 'Contact us if you have any questions about your data.',
			'privacyPolicy.outro' => 'By using Doctor Hunt you agree to this policy. We may update it from time to time and will notify you about important changes.',
			'logoutDialog.title' => 'Log Out',
			'logoutDialog.confirmMessage' => 'Are you sure you want to logout?',
			'menu.home' => 'Home',
			'menu.favourites' => 'Favourites',
			'menu.myAppointments' => 'My Appointments',
			'menu.profile' => 'Profile',
			'menu.settings' => 'Settings',
			'menu.logout' => 'Logout',
			'appointments.title' => 'Appointments',
			'appointments.upcoming' => 'Upcoming',
			'appointments.completed' => 'Completed',
			'appointments.cancelled' => 'Cancelled',
			'appointments.patient' => 'Patient',
			'appointments.appointmentDate' => 'Appointment date',
			'appointments.appointmentTime' => 'Appointment time',
			'appointments.consultationFee' => 'Consultation fee',
			'appointments.viewDetails' => 'View Details',
			'appointments.cancelAppointment' => 'Cancel Appointment',
			'appointments.rateDoctor' => 'Rate Doctor',
			'appointments.rateDialogTitle' => 'Rate Your Visit',
			'appointments.reviewCommentLabel' => 'Comment (optional)',
			'appointments.reviewCommentHint' => 'Share your experience...',
			'appointments.submit' => 'Submit',
			'appointments.noUpcoming' => 'No upcoming appointments',
			'appointments.noCompleted' => 'No completed appointments',
			'appointments.noCancelled' => 'No cancelled appointments',
			'appointments.cancelConfirmTitle' => 'Cancel Appointment',
			'appointments.cancelConfirmMessage' => 'Are you sure you want to cancel this appointment?',
			'appointments.cancelSuccess' => 'Appointment cancelled',
			'appointments.cancelFailed' => 'Failed to cancel appointment',
			'appointments.reviewSuccess' => 'Thank you for your review!',
			'appointments.reviewFailed' => 'Failed to submit review',
			'appointments.bookingFailed' => 'Failed to book appointment',
			'appointments.slotUnavailable' => 'This time slot was just booked by someone else. Please choose another one.',
			'appointments.noUpcomingSubtitle' => 'Book an appointment with a doctor to see it here.',
			'appointments.noCompletedSubtitle' => 'Your completed appointments will appear here.',
			'appointments.noCancelledSubtitle' => 'Your cancelled appointments will appear here.',
			'changePassword.title' => 'Change Password',
			'changePassword.currentPassword' => 'Current Password',
			'changePassword.newPassword' => 'New Password',
			'changePassword.confirmNewPassword' => 'Confirm New Password',
			'changePassword.updatePassword' => 'Update Password',
			'changePassword.updating' => 'Updating...',
			'changePassword.success' => 'Password updated successfully',
			'changePassword.failed' => 'Failed to update password',
			'changePassword.currentPasswordRequired' => 'Please enter your current password',
			_ => null,
		};
	}
}
