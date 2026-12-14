import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localization_en.dart';
import 'app_localization_pl.dart';
import 'app_localization_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pl'),
    Locale('tr'),
  ];

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Kaza Build'**
  String get appTitle;

  /// No description provided for @exploreBuilds.
  ///
  /// In en, this message translates to:
  /// **'Explore Builds'**
  String get exploreBuilds;

  /// No description provided for @discoverAmazingBuilds.
  ///
  /// In en, this message translates to:
  /// **'Discover amazing PC builds from the community'**
  String get discoverAmazingBuilds;

  /// No description provided for @searchBuilds.
  ///
  /// In en, this message translates to:
  /// **'Search builds...'**
  String get searchBuilds;

  /// No description provided for @myBuilds.
  ///
  /// In en, this message translates to:
  /// **'My Builds'**
  String get myBuilds;

  /// No description provided for @takeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Take Quiz'**
  String get takeQuiz;

  /// No description provided for @startBuild.
  ///
  /// In en, this message translates to:
  /// **'Start Build'**
  String get startBuild;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @addToBuild.
  ///
  /// In en, this message translates to:
  /// **'Add to Build'**
  String get addToBuild;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @newText.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newText;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popular;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @clearAllFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear All Filters'**
  String get clearAllFilters;

  /// No description provided for @buildsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{build} other{builds}}'**
  String buildsCount(num count);

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @parts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get parts;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// No description provided for @pcBuildingPlatform.
  ///
  /// In en, this message translates to:
  /// **'PC Building Platform'**
  String get pcBuildingPlatform;

  /// No description provided for @buildNow.
  ///
  /// In en, this message translates to:
  /// **'Build Now'**
  String get buildNow;

  /// No description provided for @openInBuilder.
  ///
  /// In en, this message translates to:
  /// **'Open in Builder'**
  String get openInBuilder;

  /// No description provided for @guides.
  ///
  /// In en, this message translates to:
  /// **'Guides'**
  String get guides;

  /// No description provided for @forums.
  ///
  /// In en, this message translates to:
  /// **'Forums'**
  String get forums;

  /// No description provided for @adminPanel.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get adminPanel;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @cpu.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get cpu;

  /// No description provided for @gpu.
  ///
  /// In en, this message translates to:
  /// **'GPU'**
  String get gpu;

  /// No description provided for @motherboard.
  ///
  /// In en, this message translates to:
  /// **'Motherboard'**
  String get motherboard;

  /// No description provided for @memoryRam.
  ///
  /// In en, this message translates to:
  /// **'Memory (RAM)'**
  String get memoryRam;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @powerSupply.
  ///
  /// In en, this message translates to:
  /// **'Power Supply'**
  String get powerSupply;

  /// No description provided for @cooler.
  ///
  /// In en, this message translates to:
  /// **'Cooler'**
  String get cooler;

  /// No description provided for @caseFan.
  ///
  /// In en, this message translates to:
  /// **'Case Fan'**
  String get caseFan;

  /// No description provided for @pcCase.
  ///
  /// In en, this message translates to:
  /// **'Case'**
  String get pcCase;

  /// No description provided for @monitor.
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get monitor;

  /// No description provided for @saveBuild.
  ///
  /// In en, this message translates to:
  /// **'Save Build'**
  String get saveBuild;

  /// No description provided for @buildName.
  ///
  /// In en, this message translates to:
  /// **'Build Name'**
  String get buildName;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get description;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags (Optional)'**
  String get tags;

  /// No description provided for @noTagsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tags available'**
  String get noTagsAvailable;

  /// No description provided for @errorLoadingTags.
  ///
  /// In en, this message translates to:
  /// **'Error loading tags'**
  String get errorLoadingTags;

  /// No description provided for @buildSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Build saved successfully!'**
  String get buildSavedSuccessfully;

  /// No description provided for @failedToSaveBuild.
  ///
  /// In en, this message translates to:
  /// **'Failed to save build'**
  String get failedToSaveBuild;

  /// No description provided for @startNewBuild.
  ///
  /// In en, this message translates to:
  /// **'Start New Build?'**
  String get startNewBuild;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Are you sure you want to clear the current build?'**
  String get unsavedChanges;

  /// No description provided for @clearBuild.
  ///
  /// In en, this message translates to:
  /// **'Clear Build'**
  String get clearBuild;

  /// No description provided for @postBuild.
  ///
  /// In en, this message translates to:
  /// **'Post Build'**
  String get postBuild;

  /// No description provided for @enterBuildName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for your build'**
  String get enterBuildName;

  /// No description provided for @describeBuild.
  ///
  /// In en, this message translates to:
  /// **'Describe your build...'**
  String get describeBuild;

  /// No description provided for @pleaseEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get pleaseEnterName;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @noGuidesFound.
  ///
  /// In en, this message translates to:
  /// **'No guides found in this category'**
  String get noGuidesFound;

  /// No description provided for @guidesTitle.
  ///
  /// In en, this message translates to:
  /// **'PC Building Guides'**
  String get guidesTitle;

  /// No description provided for @guidesDescription.
  ///
  /// In en, this message translates to:
  /// **'Learn from expert guides and tutorials'**
  String get guidesDescription;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// No description provided for @troubleshooting.
  ///
  /// In en, this message translates to:
  /// **'Troubleshooting'**
  String get troubleshooting;

  /// No description provided for @buildAdvice.
  ///
  /// In en, this message translates to:
  /// **'Build Advice'**
  String get buildAdvice;

  /// No description provided for @showOffBuild.
  ///
  /// In en, this message translates to:
  /// **'Show Off Your Build'**
  String get showOffBuild;

  /// No description provided for @startDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Start Discussion'**
  String get startDiscussion;

  /// No description provided for @noPostsFound.
  ///
  /// In en, this message translates to:
  /// **'No posts found'**
  String get noPostsFound;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @searchPosts.
  ///
  /// In en, this message translates to:
  /// **'Search posts...'**
  String get searchPosts;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get frequentlyAskedQuestions;

  /// No description provided for @findAnswersToCommonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Find answers to common questions about KAZABUILD'**
  String get findAnswersToCommonQuestions;

  /// No description provided for @whatIsKazabuild.
  ///
  /// In en, this message translates to:
  /// **'What is KAZABUILD?'**
  String get whatIsKazabuild;

  /// No description provided for @whatIsKazabuildAnswer.
  ///
  /// In en, this message translates to:
  /// **'KAZABUILD is a comprehensive PC building platform where enthusiasts can create, share, and explore custom PC builds. Whether you\'re a beginner or an expert, KAZABUILD helps you design the perfect PC configuration, get expert advice, and connect with the PC building community.'**
  String get whatIsKazabuildAnswer;

  /// No description provided for @howDoICreateABuild.
  ///
  /// In en, this message translates to:
  /// **'How do I create a PC build?'**
  String get howDoICreateABuild;

  /// No description provided for @howDoICreateABuildAnswer.
  ///
  /// In en, this message translates to:
  /// **'Creating a PC build is easy! Click on \"Build Now\" from the navigation menu, and you\'ll be guided through our interactive build wizard. You can select components from various categories like CPU, GPU, RAM, storage, and more. Our system will help you check compatibility and suggest optimal configurations based on your needs and budget.'**
  String get howDoICreateABuildAnswer;

  /// No description provided for @arePricesUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Are the component prices up to date?'**
  String get arePricesUpToDate;

  /// No description provided for @arePricesUpToDateAnswer.
  ///
  /// In en, this message translates to:
  /// **'We strive to keep our component database and pricing as up-to-date as possible. However, prices can fluctuate frequently in the market. We recommend checking the latest prices from official retailers before making a purchase. Our platform provides a good estimate to help you plan your budget.'**
  String get arePricesUpToDateAnswer;

  /// No description provided for @canIShareMyBuilds.
  ///
  /// In en, this message translates to:
  /// **'Can I share my builds with others?'**
  String get canIShareMyBuilds;

  /// No description provided for @canIShareMyBuildsAnswer.
  ///
  /// In en, this message translates to:
  /// **'Absolutely! KAZABUILD is designed to be a social platform. You can share your builds with the community, get feedback, and inspire others. You can also explore builds created by other users, save your favorites, and learn from different configurations.'**
  String get canIShareMyBuildsAnswer;

  /// No description provided for @howDoICheckCompatibility.
  ///
  /// In en, this message translates to:
  /// **'How do I check component compatibility?'**
  String get howDoICheckCompatibility;

  /// No description provided for @howDoICheckCompatibilityAnswer.
  ///
  /// In en, this message translates to:
  /// **'Our build wizard automatically checks component compatibility as you select parts. The system validates factors like socket compatibility, power supply requirements, case size, and more. If there are any compatibility issues, you\'ll be notified with suggestions for compatible alternatives.'**
  String get howDoICheckCompatibilityAnswer;

  /// No description provided for @isKazabuildFree.
  ///
  /// In en, this message translates to:
  /// **'Is KAZABUILD free to use?'**
  String get isKazabuildFree;

  /// No description provided for @isKazabuildFreeAnswer.
  ///
  /// In en, this message translates to:
  /// **'Yes! KAZABUILD is completely free to use. You can create unlimited builds, browse the community, participate in forums, and access all our guides and resources without any cost. Simply create an account to get started and unlock additional features like saving your builds and joining discussions.'**
  String get isKazabuildFreeAnswer;

  /// No description provided for @howCanIGetHelp.
  ///
  /// In en, this message translates to:
  /// **'How can I get help with my build?'**
  String get howCanIGetHelp;

  /// No description provided for @howCanIGetHelpAnswer.
  ///
  /// In en, this message translates to:
  /// **'There are several ways to get help on KAZABUILD. You can post questions in our forums, where experienced builders and enthusiasts will be happy to help. You can also browse our comprehensive guides section for tutorials and tips. Additionally, you can comment on similar builds in the community to get specific advice.'**
  String get howCanIGetHelpAnswer;

  /// No description provided for @canISaveMultipleBuilds.
  ///
  /// In en, this message translates to:
  /// **'Can I save multiple builds?'**
  String get canISaveMultipleBuilds;

  /// No description provided for @canISaveMultipleBuildsAnswer.
  ///
  /// In en, this message translates to:
  /// **'Yes! Once you create an account, you can save multiple builds and access them anytime. This is perfect for planning different builds for various purposes like gaming, content creation, or workstation setups. You can also edit, duplicate, and share your saved builds.'**
  String get canISaveMultipleBuildsAnswer;

  /// No description provided for @links.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get links;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @contactFeedback.
  ///
  /// In en, this message translates to:
  /// **'Contact & Feedback'**
  String get contactFeedback;

  /// No description provided for @copyright.
  ///
  /// In en, this message translates to:
  /// **'© KAZA BUILD'**
  String get copyright;

  /// No description provided for @builds.
  ///
  /// In en, this message translates to:
  /// **'Builds'**
  String get builds;

  /// No description provided for @pcPartsCategories.
  ///
  /// In en, this message translates to:
  /// **'PC Parts Categories'**
  String get pcPartsCategories;

  /// No description provided for @chooseCategoryToBrowse.
  ///
  /// In en, this message translates to:
  /// **'Choose a category to browse available PC components'**
  String get chooseCategoryToBrowse;

  /// No description provided for @errorLoadingParts.
  ///
  /// In en, this message translates to:
  /// **'Error loading parts'**
  String get errorLoadingParts;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{item} other{items}}'**
  String itemsCount(num count);

  /// No description provided for @priceNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Price N/A'**
  String get priceNotAvailable;

  /// No description provided for @manageAccountSettings.
  ///
  /// In en, this message translates to:
  /// **'Manage your account settings and preferences'**
  String get manageAccountSettings;

  /// No description provided for @profilePicture.
  ///
  /// In en, this message translates to:
  /// **'Profile Picture'**
  String get profilePicture;

  /// No description provided for @profileInformation.
  ///
  /// In en, this message translates to:
  /// **'Profile Information'**
  String get profileInformation;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get displayName;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @usernameCannotBeChanged.
  ///
  /// In en, this message translates to:
  /// **'Username cannot be changed'**
  String get usernameCannotBeChanged;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @privacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get privacySecurity;

  /// No description provided for @profilePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Profile Privacy'**
  String get profilePrivacy;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @updateAccountPassword.
  ///
  /// In en, this message translates to:
  /// **'Update your account password'**
  String get updateAccountPassword;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @supportedFormats.
  ///
  /// In en, this message translates to:
  /// **'Supported formats: JPG, JPEG, PNG, GIF, WEBP, AVIF, BMP, TIFF, HEIC, ICO. Max size: 25MB.'**
  String get supportedFormats;

  /// No description provided for @profilePictureUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated successfully!'**
  String get profilePictureUpdated;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdated;

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'Update failed'**
  String get updateFailed;

  /// No description provided for @failedToUpload.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload'**
  String get failedToUpload;

  /// No description provided for @editAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get editAddress;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @provinceState.
  ///
  /// In en, this message translates to:
  /// **'Province / State'**
  String get provinceState;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get street;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @postalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get postalCode;

  /// No description provided for @apartmentOptional.
  ///
  /// In en, this message translates to:
  /// **'Apartment (Optional)'**
  String get apartmentOptional;

  /// No description provided for @displayNameMustBeAtLeast4.
  ///
  /// In en, this message translates to:
  /// **'Display name must be at least 4 characters'**
  String get displayNameMustBeAtLeast4;

  /// No description provided for @enterDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Enter Display Name'**
  String get enterDisplayName;

  /// No description provided for @enterBio.
  ///
  /// In en, this message translates to:
  /// **'Enter Bio'**
  String get enterBio;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Phone Number'**
  String get enterPhoneNumber;

  /// No description provided for @manufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get manufacturer;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @releaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get releaseDate;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @noBuildsFound.
  ///
  /// In en, this message translates to:
  /// **'No builds found'**
  String get noBuildsFound;

  /// No description provided for @tryAdjustingFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters or check back later'**
  String get tryAdjustingFilters;

  /// No description provided for @errorLoadingBuilds.
  ///
  /// In en, this message translates to:
  /// **'Error loading builds'**
  String get errorLoadingBuilds;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @noImage.
  ///
  /// In en, this message translates to:
  /// **'No Image'**
  String get noImage;

  /// No description provided for @clickToViewComponents.
  ///
  /// In en, this message translates to:
  /// **'Click to view components'**
  String get clickToViewComponents;

  /// No description provided for @components.
  ///
  /// In en, this message translates to:
  /// **'Components'**
  String get components;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @noImageAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Image Available'**
  String get noImageAvailable;

  /// No description provided for @postedOn.
  ///
  /// In en, this message translates to:
  /// **'Posted on'**
  String get postedOn;

  /// No description provided for @wishlistBuild.
  ///
  /// In en, this message translates to:
  /// **'Wishlist Build'**
  String get wishlistBuild;

  /// No description provided for @noComponentsListed.
  ///
  /// In en, this message translates to:
  /// **'No components listed'**
  String get noComponentsListed;

  /// No description provided for @fromVendors.
  ///
  /// In en, this message translates to:
  /// **'from {count} {count, plural, =1{vendor} other{vendors}}'**
  String fromVendors(num count);

  /// No description provided for @signInToComment.
  ///
  /// In en, this message translates to:
  /// **'Sign in to comment on this build'**
  String get signInToComment;

  /// No description provided for @pleaseSignInToComment.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to comment. Use the navigation to go to login.'**
  String get pleaseSignInToComment;

  /// No description provided for @writeComment.
  ///
  /// In en, this message translates to:
  /// **'Write a comment...'**
  String get writeComment;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @pleaseSignInToCommentShort.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to comment'**
  String get pleaseSignInToCommentShort;

  /// No description provided for @failedToLoadComments.
  ///
  /// In en, this message translates to:
  /// **'Failed to load comments'**
  String get failedToLoadComments;

  /// No description provided for @noCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Be the first to comment!'**
  String get noCommentsYet;

  /// No description provided for @pleaseSignInToRate.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to rate this build.'**
  String get pleaseSignInToRate;

  /// No description provided for @pleaseSignInToRateBuilds.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to rate builds'**
  String get pleaseSignInToRateBuilds;

  /// No description provided for @failedToSubmitRating.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit rating'**
  String get failedToSubmitRating;

  /// No description provided for @removeRating.
  ///
  /// In en, this message translates to:
  /// **'Remove rating'**
  String get removeRating;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @vendors.
  ///
  /// In en, this message translates to:
  /// **'Vendors'**
  String get vendors;

  /// No description provided for @similarBuilds.
  ///
  /// In en, this message translates to:
  /// **'Similar Builds'**
  String get similarBuilds;

  /// No description provided for @series.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// No description provided for @socket.
  ///
  /// In en, this message translates to:
  /// **'Socket'**
  String get socket;

  /// No description provided for @chipset.
  ///
  /// In en, this message translates to:
  /// **'Chipset'**
  String get chipset;

  /// No description provided for @formFactor.
  ///
  /// In en, this message translates to:
  /// **'Form Factor'**
  String get formFactor;

  /// No description provided for @memoryType.
  ///
  /// In en, this message translates to:
  /// **'Memory Type'**
  String get memoryType;

  /// No description provided for @ramType.
  ///
  /// In en, this message translates to:
  /// **'RAM Type'**
  String get ramType;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @tdp.
  ///
  /// In en, this message translates to:
  /// **'TDP'**
  String get tdp;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @baseClock.
  ///
  /// In en, this message translates to:
  /// **'Base Clock'**
  String get baseClock;

  /// No description provided for @boostClock.
  ///
  /// In en, this message translates to:
  /// **'Boost Clock'**
  String get boostClock;

  /// No description provided for @coreCount.
  ///
  /// In en, this message translates to:
  /// **'Core Count'**
  String get coreCount;

  /// No description provided for @threads.
  ///
  /// In en, this message translates to:
  /// **'Threads'**
  String get threads;

  /// No description provided for @vram.
  ///
  /// In en, this message translates to:
  /// **'VRAM'**
  String get vram;

  /// No description provided for @microarchitecture.
  ///
  /// In en, this message translates to:
  /// **'Microarchitecture'**
  String get microarchitecture;

  /// No description provided for @coreFamily.
  ///
  /// In en, this message translates to:
  /// **'Core Family'**
  String get coreFamily;

  /// No description provided for @totalCores.
  ///
  /// In en, this message translates to:
  /// **'Total Cores'**
  String get totalCores;

  /// No description provided for @pCores.
  ///
  /// In en, this message translates to:
  /// **'P-Cores'**
  String get pCores;

  /// No description provided for @eCores.
  ///
  /// In en, this message translates to:
  /// **'E-Cores'**
  String get eCores;

  /// No description provided for @l1Cache.
  ///
  /// In en, this message translates to:
  /// **'L1 Cache'**
  String get l1Cache;

  /// No description provided for @l2Cache.
  ///
  /// In en, this message translates to:
  /// **'L2 Cache'**
  String get l2Cache;

  /// No description provided for @l3Cache.
  ///
  /// In en, this message translates to:
  /// **'L3 Cache'**
  String get l3Cache;

  /// No description provided for @l4Cache.
  ///
  /// In en, this message translates to:
  /// **'L4 Cache'**
  String get l4Cache;

  /// No description provided for @lithography.
  ///
  /// In en, this message translates to:
  /// **'Lithography'**
  String get lithography;

  /// No description provided for @packaging.
  ///
  /// In en, this message translates to:
  /// **'Packaging'**
  String get packaging;

  /// No description provided for @includesCooler.
  ///
  /// In en, this message translates to:
  /// **'Includes Cooler'**
  String get includesCooler;

  /// No description provided for @smtSupport.
  ///
  /// In en, this message translates to:
  /// **'SMT Support'**
  String get smtSupport;

  /// No description provided for @eccSupport.
  ///
  /// In en, this message translates to:
  /// **'ECC Support'**
  String get eccSupport;

  /// No description provided for @integratedGraphics.
  ///
  /// In en, this message translates to:
  /// **'Integrated Graphics'**
  String get integratedGraphics;

  /// No description provided for @memoryClock.
  ///
  /// In en, this message translates to:
  /// **'Memory Clock'**
  String get memoryClock;

  /// No description provided for @memoryBusWidth.
  ///
  /// In en, this message translates to:
  /// **'Memory Bus Width'**
  String get memoryBusWidth;

  /// No description provided for @slotWidth.
  ///
  /// In en, this message translates to:
  /// **'Slot Width'**
  String get slotWidth;

  /// No description provided for @totalSlots.
  ///
  /// In en, this message translates to:
  /// **'Total Slots'**
  String get totalSlots;

  /// No description provided for @coolingType.
  ///
  /// In en, this message translates to:
  /// **'Cooling Type'**
  String get coolingType;

  /// No description provided for @frameSync.
  ///
  /// In en, this message translates to:
  /// **'Frame Sync'**
  String get frameSync;

  /// No description provided for @ramSlots.
  ///
  /// In en, this message translates to:
  /// **'RAM Slots'**
  String get ramSlots;

  /// No description provided for @maxRam.
  ///
  /// In en, this message translates to:
  /// **'Max RAM'**
  String get maxRam;

  /// No description provided for @cpuFanHeaders.
  ///
  /// In en, this message translates to:
  /// **'CPU Fan Headers'**
  String get cpuFanHeaders;

  /// No description provided for @caseFanHeaders.
  ///
  /// In en, this message translates to:
  /// **'Case Fan Headers'**
  String get caseFanHeaders;

  /// No description provided for @pumpHeaders.
  ///
  /// In en, this message translates to:
  /// **'Pump Headers'**
  String get pumpHeaders;

  /// No description provided for @audioChipset.
  ///
  /// In en, this message translates to:
  /// **'Audio Chipset'**
  String get audioChipset;

  /// No description provided for @maxAudioChannels.
  ///
  /// In en, this message translates to:
  /// **'Max Audio Channels'**
  String get maxAudioChannels;

  /// No description provided for @raidSupport.
  ///
  /// In en, this message translates to:
  /// **'RAID Support'**
  String get raidSupport;

  /// No description provided for @biosFlashback.
  ///
  /// In en, this message translates to:
  /// **'BIOS Flashback'**
  String get biosFlashback;

  /// No description provided for @clearCmos.
  ///
  /// In en, this message translates to:
  /// **'Clear CMOS'**
  String get clearCmos;

  /// No description provided for @casLatency.
  ///
  /// In en, this message translates to:
  /// **'CAS Latency'**
  String get casLatency;

  /// No description provided for @timings.
  ///
  /// In en, this message translates to:
  /// **'Timings'**
  String get timings;

  /// No description provided for @modules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get modules;

  /// No description provided for @moduleCapacity.
  ///
  /// In en, this message translates to:
  /// **'Module Capacity'**
  String get moduleCapacity;

  /// No description provided for @ecc.
  ///
  /// In en, this message translates to:
  /// **'ECC'**
  String get ecc;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get registered;

  /// No description provided for @heatSpreader.
  ///
  /// In en, this message translates to:
  /// **'Heat Spreader'**
  String get heatSpreader;

  /// No description provided for @rgb.
  ///
  /// In en, this message translates to:
  /// **'RGB'**
  String get rgb;

  /// No description provided for @voltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get voltage;

  /// No description provided for @interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interface;

  /// No description provided for @nvme.
  ///
  /// In en, this message translates to:
  /// **'NVMe'**
  String get nvme;

  /// No description provided for @wattage.
  ///
  /// In en, this message translates to:
  /// **'Wattage'**
  String get wattage;

  /// No description provided for @efficiency.
  ///
  /// In en, this message translates to:
  /// **'Efficiency'**
  String get efficiency;

  /// No description provided for @modularity.
  ///
  /// In en, this message translates to:
  /// **'Modularity'**
  String get modularity;

  /// No description provided for @fanless.
  ///
  /// In en, this message translates to:
  /// **'Fanless'**
  String get fanless;

  /// No description provided for @radiatorSize.
  ///
  /// In en, this message translates to:
  /// **'Radiator Size'**
  String get radiatorSize;

  /// No description provided for @fanSize.
  ///
  /// In en, this message translates to:
  /// **'Fan Size'**
  String get fanSize;

  /// No description provided for @fanQuantity.
  ///
  /// In en, this message translates to:
  /// **'Fan Quantity'**
  String get fanQuantity;

  /// No description provided for @minFanSpeed.
  ///
  /// In en, this message translates to:
  /// **'Min Fan Speed'**
  String get minFanSpeed;

  /// No description provided for @maxFanSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max Fan Speed'**
  String get maxFanSpeed;

  /// No description provided for @minNoise.
  ///
  /// In en, this message translates to:
  /// **'Min Noise'**
  String get minNoise;

  /// No description provided for @maxNoise.
  ///
  /// In en, this message translates to:
  /// **'Max Noise'**
  String get maxNoise;

  /// No description provided for @fanlessOperation.
  ///
  /// In en, this message translates to:
  /// **'Fanless Operation'**
  String get fanlessOperation;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @minAirflow.
  ///
  /// In en, this message translates to:
  /// **'Min Airflow'**
  String get minAirflow;

  /// No description provided for @maxAirflow.
  ///
  /// In en, this message translates to:
  /// **'Max Airflow'**
  String get maxAirflow;

  /// No description provided for @pwm.
  ///
  /// In en, this message translates to:
  /// **'PWM'**
  String get pwm;

  /// No description provided for @ledType.
  ///
  /// In en, this message translates to:
  /// **'LED Type'**
  String get ledType;

  /// No description provided for @connector.
  ///
  /// In en, this message translates to:
  /// **'Connector'**
  String get connector;

  /// No description provided for @controller.
  ///
  /// In en, this message translates to:
  /// **'Controller'**
  String get controller;

  /// No description provided for @staticPressure.
  ///
  /// In en, this message translates to:
  /// **'Static Pressure'**
  String get staticPressure;

  /// No description provided for @flowDirection.
  ///
  /// In en, this message translates to:
  /// **'Flow Direction'**
  String get flowDirection;

  /// No description provided for @powerSupplyShrouded.
  ///
  /// In en, this message translates to:
  /// **'Power Supply Shrouded'**
  String get powerSupplyShrouded;

  /// No description provided for @includedPsu.
  ///
  /// In en, this message translates to:
  /// **'Included PSU'**
  String get includedPsu;

  /// No description provided for @transparentSidePanel.
  ///
  /// In en, this message translates to:
  /// **'Transparent Side Panel'**
  String get transparentSidePanel;

  /// No description provided for @sidePanelType.
  ///
  /// In en, this message translates to:
  /// **'Side Panel Type'**
  String get sidePanelType;

  /// No description provided for @maxGpuLength.
  ///
  /// In en, this message translates to:
  /// **'Max GPU Length'**
  String get maxGpuLength;

  /// No description provided for @maxCpuCoolerHeight.
  ///
  /// In en, this message translates to:
  /// **'Max CPU Cooler Height'**
  String get maxCpuCoolerHeight;

  /// No description provided for @screenSize.
  ///
  /// In en, this message translates to:
  /// **'Screen Size'**
  String get screenSize;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get resolution;

  /// No description provided for @refreshRate.
  ///
  /// In en, this message translates to:
  /// **'Refresh Rate'**
  String get refreshRate;

  /// No description provided for @panelType.
  ///
  /// In en, this message translates to:
  /// **'Panel Type'**
  String get panelType;

  /// No description provided for @responseTime.
  ///
  /// In en, this message translates to:
  /// **'Response Time'**
  String get responseTime;

  /// No description provided for @viewingAngle.
  ///
  /// In en, this message translates to:
  /// **'Viewing Angle'**
  String get viewingAngle;

  /// No description provided for @aspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect Ratio'**
  String get aspectRatio;

  /// No description provided for @maxBrightness.
  ///
  /// In en, this message translates to:
  /// **'Max Brightness'**
  String get maxBrightness;

  /// No description provided for @hdr.
  ///
  /// In en, this message translates to:
  /// **'HDR'**
  String get hdr;

  /// No description provided for @adaptiveSync.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Sync'**
  String get adaptiveSync;

  /// No description provided for @sata6Gbs.
  ///
  /// In en, this message translates to:
  /// **'SATA 6 Gb/s'**
  String get sata6Gbs;

  /// No description provided for @sata3Gbs.
  ///
  /// In en, this message translates to:
  /// **'SATA 3 Gb/s'**
  String get sata3Gbs;

  /// No description provided for @u2Ports.
  ///
  /// In en, this message translates to:
  /// **'U.2 Ports'**
  String get u2Ports;

  /// No description provided for @wifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifi;

  /// No description provided for @argb5vHeaders.
  ///
  /// In en, this message translates to:
  /// **'ARGB 5V Headers'**
  String get argb5vHeaders;

  /// No description provided for @rgb12vHeaders.
  ///
  /// In en, this message translates to:
  /// **'RGB 12V Headers'**
  String get rgb12vHeaders;

  /// No description provided for @internal35BayAmount.
  ///
  /// In en, this message translates to:
  /// **'3.5\" Bays'**
  String get internal35BayAmount;

  /// No description provided for @internal25BayAmount.
  ///
  /// In en, this message translates to:
  /// **'2.5\" Bays'**
  String get internal25BayAmount;

  /// No description provided for @external525BayAmount.
  ///
  /// In en, this message translates to:
  /// **'5.25\" Bays'**
  String get external525BayAmount;

  /// No description provided for @external35BayAmount.
  ///
  /// In en, this message translates to:
  /// **'3.5\" External Bays'**
  String get external35BayAmount;

  /// No description provided for @waterCooled.
  ///
  /// In en, this message translates to:
  /// **'Water Cooled'**
  String get waterCooled;

  /// No description provided for @airCooled.
  ///
  /// In en, this message translates to:
  /// **'Air Cooled'**
  String get airCooled;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Not sure where to start?\njust take this short quiz to get started'**
  String get heroTitle;

  /// No description provided for @heroDescription.
  ///
  /// In en, this message translates to:
  /// **'We feature build generations, compatibility, price conversion, community builds, and forum discussions'**
  String get heroDescription;

  /// No description provided for @buildGenerations.
  ///
  /// In en, this message translates to:
  /// **'build generations'**
  String get buildGenerations;

  /// No description provided for @compatibility.
  ///
  /// In en, this message translates to:
  /// **'compatibility'**
  String get compatibility;

  /// No description provided for @priceConversion.
  ///
  /// In en, this message translates to:
  /// **'price conversion'**
  String get priceConversion;

  /// No description provided for @communityBuilds.
  ///
  /// In en, this message translates to:
  /// **'community builds'**
  String get communityBuilds;

  /// No description provided for @forumDiscussions.
  ///
  /// In en, this message translates to:
  /// **'forum discussions'**
  String get forumDiscussions;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'KAZABUILD'**
  String get appName;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @messagesDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect and communicate with other users.'**
  String get messagesDescription;

  /// No description provided for @searchNotifications.
  ///
  /// In en, this message translates to:
  /// **'Search notifications...'**
  String get searchNotifications;

  /// No description provided for @searchMessages.
  ///
  /// In en, this message translates to:
  /// **'Search messages...'**
  String get searchMessages;

  /// No description provided for @noFeaturedBuilds.
  ///
  /// In en, this message translates to:
  /// **'No featured builds selected yet'**
  String get noFeaturedBuilds;

  /// No description provided for @featuredBuilds.
  ///
  /// In en, this message translates to:
  /// **'Featured Builds'**
  String get featuredBuilds;

  /// No description provided for @couldNotLoadFeaturedBuilds.
  ///
  /// In en, this message translates to:
  /// **'Could not load featured builds'**
  String get couldNotLoadFeaturedBuilds;

  /// No description provided for @pcBuilder.
  ///
  /// In en, this message translates to:
  /// **'PC Builder'**
  String get pcBuilder;

  /// No description provided for @configurePcBuild.
  ///
  /// In en, this message translates to:
  /// **'Configure your custom PC build with compatibility checking.'**
  String get configurePcBuild;

  /// No description provided for @buildSuccessfullySaved.
  ///
  /// In en, this message translates to:
  /// **'Build successfully saved to your profile'**
  String get buildSuccessfullySaved;

  /// No description provided for @replies.
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get replies;

  /// No description provided for @noRepliesYet.
  ///
  /// In en, this message translates to:
  /// **'No replies yet. Be the first!'**
  String get noRepliesYet;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey'**
  String get signInToContinue;

  /// No description provided for @compatibleProducts.
  ///
  /// In en, this message translates to:
  /// **'Compatible Products'**
  String get compatibleProducts;

  /// No description provided for @compatibleProductsCount.
  ///
  /// In en, this message translates to:
  /// **'Compatible Products ({count})'**
  String compatibleProductsCount(Object count);

  /// No description provided for @compatibleProductsCountPage.
  ///
  /// In en, this message translates to:
  /// **'Compatible Products ({count}) • Page {page}'**
  String compatibleProductsCountPage(Object count, Object page);

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get page;

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare;

  /// No description provided for @compareCount.
  ///
  /// In en, this message translates to:
  /// **'Compare ({selected}/{max})'**
  String compareCount(Object max, Object selected);

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @compatibilityFilter.
  ///
  /// In en, this message translates to:
  /// **'Compatibility Filter'**
  String get compatibilityFilter;

  /// No description provided for @componentComparison.
  ///
  /// In en, this message translates to:
  /// **'Component Comparison'**
  String get componentComparison;

  /// No description provided for @spec.
  ///
  /// In en, this message translates to:
  /// **'Spec'**
  String get spec;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @searchProcessors.
  ///
  /// In en, this message translates to:
  /// **'Search processors...'**
  String get searchProcessors;

  /// No description provided for @maxComparisonLimit.
  ///
  /// In en, this message translates to:
  /// **'You can compare up to {max} components at once.'**
  String maxComparisonLimit(Object max);

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear Selection'**
  String get clearSelection;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @registrationSuccessfulPleaseCheckYourEmailToVerifyYour.
  ///
  /// In en, this message translates to:
  /// **'Registration successful! Please check your email to verify your account.'**
  String get registrationSuccessfulPleaseCheckYourEmailToVerifyYour;

  /// No description provided for @passwordResetLinkSentPleaseCheckYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent! Please check your email.'**
  String get passwordResetLinkSentPleaseCheckYourEmail;

  /// No description provided for @passwordHasBeenResetSuccessfullyYouCanNowLog.
  ///
  /// In en, this message translates to:
  /// **'Password has been reset successfully! You can now log in.'**
  String get passwordHasBeenResetSuccessfullyYouCanNowLog;

  /// No description provided for @registrationConfirmedSuccessfullyYouCanNowLogIn.
  ///
  /// In en, this message translates to:
  /// **'Registration confirmed successfully! You can now log in.'**
  String get registrationConfirmedSuccessfullyYouCanNowLogIn;

  /// No description provided for @postCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Post created successfully!'**
  String get postCreatedSuccessfully;

  /// No description provided for @postUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Post updated successfully!'**
  String get postUpdatedSuccessfully;

  /// No description provided for @quickRead.
  ///
  /// In en, this message translates to:
  /// **'Quick read'**
  String get quickRead;

  /// No description provided for @underAMinute.
  ///
  /// In en, this message translates to:
  /// **'Under a minute'**
  String get underAMinute;

  /// No description provided for @minRead.
  ///
  /// In en, this message translates to:
  /// **'{round} min read'**
  String minRead(Object round);

  /// No description provided for @contentComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Content coming soon.'**
  String get contentComingSoon;

  /// No description provided for @messageSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Message sent successfully!'**
  String get messageSentSuccessfully;

  /// No description provided for @messageUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Message updated successfully!'**
  String get messageUpdatedSuccessfully;

  /// No description provided for @messageDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Message deleted successfully!'**
  String get messageDeletedSuccessfully;

  /// No description provided for @invalidPostId.
  ///
  /// In en, this message translates to:
  /// **'Invalid post ID'**
  String get invalidPostId;

  /// No description provided for @backToForums.
  ///
  /// In en, this message translates to:
  /// **'Back to Forums'**
  String get backToForums;

  /// No description provided for @postNotFound.
  ///
  /// In en, this message translates to:
  /// **'Post not found'**
  String get postNotFound;

  /// No description provided for @errorLoadingPost.
  ///
  /// In en, this message translates to:
  /// **'Error loading post'**
  String get errorLoadingPost;

  /// No description provided for @userManagement.
  ///
  /// In en, this message translates to:
  /// **'User Management'**
  String get userManagement;

  /// No description provided for @buildManagement.
  ///
  /// In en, this message translates to:
  /// **'Build Management'**
  String get buildManagement;

  /// No description provided for @forumModeration.
  ///
  /// In en, this message translates to:
  /// **'Forum Moderation'**
  String get forumModeration;

  /// No description provided for @partsManagement.
  ///
  /// In en, this message translates to:
  /// **'Parts Management'**
  String get partsManagement;

  /// No description provided for @guidesManagement.
  ///
  /// In en, this message translates to:
  /// **'Guides Management'**
  String get guidesManagement;

  /// No description provided for @quizManagement.
  ///
  /// In en, this message translates to:
  /// **'Quiz Management'**
  String get quizManagement;

  /// No description provided for @tagsManagement.
  ///
  /// In en, this message translates to:
  /// **'Tags Management'**
  String get tagsManagement;

  /// No description provided for @adminSettings.
  ///
  /// In en, this message translates to:
  /// **'Admin Settings'**
  String get adminSettings;

  /// No description provided for @sendNotifications.
  ///
  /// In en, this message translates to:
  /// **'Send Notifications'**
  String get sendNotifications;

  /// No description provided for @adminAccessDebug.
  ///
  /// In en, this message translates to:
  /// **'Admin Access Debug'**
  String get adminAccessDebug;

  /// No description provided for @noUserLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'No user logged in'**
  String get noUserLoggedIn;

  /// No description provided for @pleaseLogInFirst.
  ///
  /// In en, this message translates to:
  /// **'Please log in first'**
  String get pleaseLogInFirst;

  /// No description provided for @userInformation.
  ///
  /// In en, this message translates to:
  /// **'User Information'**
  String get userInformation;

  /// No description provided for @userRole.
  ///
  /// In en, this message translates to:
  /// **'User Role'**
  String get userRole;

  /// No description provided for @roleValue.
  ///
  /// In en, this message translates to:
  /// **'Role Value'**
  String get roleValue;

  /// No description provided for @isAdministrator.
  ///
  /// In en, this message translates to:
  /// **'Is Administrator'**
  String get isAdministrator;

  /// No description provided for @rawJsonRole.
  ///
  /// In en, this message translates to:
  /// **'Raw JSON Role'**
  String get rawJsonRole;

  /// No description provided for @checkConsoleLogs.
  ///
  /// In en, this message translates to:
  /// **'Check console logs'**
  String get checkConsoleLogs;

  /// No description provided for @adminAccessGranted.
  ///
  /// In en, this message translates to:
  /// **'Admin Access: GRANTED'**
  String get adminAccessGranted;

  /// No description provided for @adminAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Admin Access: DENIED'**
  String get adminAccessDenied;

  /// No description provided for @youHaveAdministratorPrivilegesAndCanAccessTheAdmin.
  ///
  /// In en, this message translates to:
  /// **'You have administrator privileges and can access the admin panel.'**
  String get youHaveAdministratorPrivilegesAndCanAccessTheAdmin;

  /// No description provided for @youDoNotHaveAdministratorPrivilegesRequiredRolesAdministrator.
  ///
  /// In en, this message translates to:
  /// **'You do not have administrator privileges. Required roles: ADMINISTRATOR (6), OWNER (7), or SYSTEM (8). Your role: {name} ({valueText}).'**
  String youDoNotHaveAdministratorPrivilegesRequiredRolesAdministrator(
    Object name,
    Object valueText,
  );

  /// No description provided for @troubleshooting2.
  ///
  /// In en, this message translates to:
  /// **'Troubleshooting:'**
  String get troubleshooting2;

  /// No description provided for @step1CheckBrowserConsoleF12ForDetailedLogs.
  ///
  /// In en, this message translates to:
  /// **'1. Check browser console (F12) for detailed logs'**
  String get step1CheckBrowserConsoleF12ForDetailedLogs;

  /// No description provided for @step2VerifyYourRoleInTheDatabaseIs.
  ///
  /// In en, this message translates to:
  /// **'2. Verify your role in the database is ADMINISTRATOR, OWNER, or SYSTEM'**
  String get step2VerifyYourRoleInTheDatabaseIs;

  /// No description provided for @step3TryLoggingOutAndLoggingBackIn.
  ///
  /// In en, this message translates to:
  /// **'3. Try logging out and logging back in'**
  String get step3TryLoggingOutAndLoggingBackIn;

  /// No description provided for @step4CheckThatBackendIsReturningUserRoleCorrectly.
  ///
  /// In en, this message translates to:
  /// **'4. Check that backend is returning UserRole correctly'**
  String get step4CheckThatBackendIsReturningUserRoleCorrectly;

  /// No description provided for @requiredRoles.
  ///
  /// In en, this message translates to:
  /// **'Required Roles'**
  String get requiredRoles;

  /// No description provided for @administratorValue6.
  ///
  /// In en, this message translates to:
  /// **'• ADMINISTRATOR (value: 6)'**
  String get administratorValue6;

  /// No description provided for @ownerValue7.
  ///
  /// In en, this message translates to:
  /// **'• OWNER (value: 7)'**
  String get ownerValue7;

  /// No description provided for @yourCurrentRole.
  ///
  /// In en, this message translates to:
  /// **'Your Current Role'**
  String get yourCurrentRole;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'• {name} (value: {valueText})'**
  String value(Object name, Object valueText);

  /// No description provided for @errorLoadingUserData.
  ///
  /// In en, this message translates to:
  /// **'Error loading user data'**
  String get errorLoadingUserData;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @tags2.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags2;

  /// No description provided for @backToSite.
  ///
  /// In en, this message translates to:
  /// **'Back to Site'**
  String get backToSite;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @createBuild.
  ///
  /// In en, this message translates to:
  /// **'Create Build'**
  String get createBuild;

  /// No description provided for @exportText.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportText;

  /// No description provided for @searchBuildsByNameAuthorOrId.
  ///
  /// In en, this message translates to:
  /// **'Search builds by name, author, or ID...'**
  String get searchBuildsByNameAuthorOrId;

  /// No description provided for @errorLoadingBuilds2.
  ///
  /// In en, this message translates to:
  /// **'Error loading builds: {error}'**
  String errorLoadingBuilds2(Object error);

  /// No description provided for @totalBuilds.
  ///
  /// In en, this message translates to:
  /// **'Total Builds'**
  String get totalBuilds;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get published;

  /// No description provided for @drafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get drafts;

  /// No description provided for @official.
  ///
  /// In en, this message translates to:
  /// **'Official'**
  String get official;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userId;

  /// No description provided for @buildId.
  ///
  /// In en, this message translates to:
  /// **'Build ID'**
  String get buildId;

  /// No description provided for @lastEdited.
  ///
  /// In en, this message translates to:
  /// **'Last Edited'**
  String get lastEdited;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @unnamedBuild.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Build'**
  String get unnamedBuild;

  /// No description provided for @user2.
  ///
  /// In en, this message translates to:
  /// **'User: {userId}'**
  String user2(Object userId);

  /// No description provided for @published2.
  ///
  /// In en, this message translates to:
  /// **'Published: {publishedAt}'**
  String published2(Object publishedAt);

  /// No description provided for @lastEdited2.
  ///
  /// In en, this message translates to:
  /// **'Last edited: {lastEditedAt}'**
  String lastEdited2(Object lastEditedAt);

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created: {databaseEntryAt}'**
  String created(Object databaseEntryAt);

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteBuild.
  ///
  /// In en, this message translates to:
  /// **'Delete Build'**
  String get deleteBuild;

  /// No description provided for @areYouSureYouWantToDeleteThisAction.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"? This action cannot be undone.'**
  String areYouSureYouWantToDeleteThisAction(Object name);

  /// No description provided for @areYouSureYouWantToDeleteThisAction2.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"? This action cannot be undone.'**
  String areYouSureYouWantToDeleteThisAction2(Object title);

  /// No description provided for @buildDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Build deleted successfully'**
  String get buildDeletedSuccessfully;

  /// No description provided for @showingBuildsPage.
  ///
  /// In en, this message translates to:
  /// **'Showing {start}-{end} builds (Page {currentPage}{hasMore})'**
  String showingBuildsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  );

  /// No description provided for @noBuilds.
  ///
  /// In en, this message translates to:
  /// **'No builds'**
  String get noBuilds;

  /// No description provided for @page2.
  ///
  /// In en, this message translates to:
  /// **'Page {currentPage}'**
  String page2(Object currentPage);

  /// No description provided for @pleaseEnterBothComponentIDs.
  ///
  /// In en, this message translates to:
  /// **'Please enter both Component IDs'**
  String get pleaseEnterBothComponentIDs;

  /// No description provided for @createdSuccessfullyId.
  ///
  /// In en, this message translates to:
  /// **'✅ Created successfully! ID: {id}'**
  String createdSuccessfullyId(Object id);

  /// No description provided for @error2.
  ///
  /// In en, this message translates to:
  /// **'❌ Error: {error}'**
  String error2(Object error);

  /// No description provided for @pleaseEnterCompatibilityId.
  ///
  /// In en, this message translates to:
  /// **'Please enter Compatibility ID'**
  String get pleaseEnterCompatibilityId;

  /// No description provided for @foundComponent.
  ///
  /// In en, this message translates to:
  /// **'✅ Found: Component {componentId} ↔ {compatibleComponentId}'**
  String foundComponent(Object compatibleComponentId, Object componentId);

  /// No description provided for @foundCompatibilities.
  ///
  /// In en, this message translates to:
  /// **'✅ Found {count} compatibilities'**
  String foundCompatibilities(Object count);

  /// No description provided for @pleaseEnterComponentId.
  ///
  /// In en, this message translates to:
  /// **'Please enter Component ID'**
  String get pleaseEnterComponentId;

  /// No description provided for @foundCompatibleComponents.
  ///
  /// In en, this message translates to:
  /// **'✅ Found {count} compatible components'**
  String foundCompatibleComponents(Object count);

  /// No description provided for @componentsAreCompatible.
  ///
  /// In en, this message translates to:
  /// **'✅ Components ARE compatible'**
  String get componentsAreCompatible;

  /// No description provided for @componentsAreNotCompatible.
  ///
  /// In en, this message translates to:
  /// **'❌ Components are NOT compatible'**
  String get componentsAreNotCompatible;

  /// No description provided for @updatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'✅ Updated successfully!'**
  String get updatedSuccessfully;

  /// No description provided for @deletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'✅ Deleted successfully!'**
  String get deletedSuccessfully;

  /// No description provided for @componentCompatibilityApiTest.
  ///
  /// In en, this message translates to:
  /// **'Component Compatibility API Test'**
  String get componentCompatibilityApiTest;

  /// No description provided for @testAllComponentCompatibilityApiEndpoints.
  ///
  /// In en, this message translates to:
  /// **'Test all ComponentCompatibility API endpoints'**
  String get testAllComponentCompatibilityApiEndpoints;

  /// No description provided for @step1CreateCompatibilityAdminOnly.
  ///
  /// In en, this message translates to:
  /// **'1. CREATE Compatibility (Admin Only)'**
  String get step1CreateCompatibilityAdminOnly;

  /// No description provided for @componentId.
  ///
  /// In en, this message translates to:
  /// **'Component ID'**
  String get componentId;

  /// No description provided for @compatibleComponentId.
  ///
  /// In en, this message translates to:
  /// **'Compatible Component ID'**
  String get compatibleComponentId;

  /// No description provided for @createCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Create Compatibility'**
  String get createCompatibility;

  /// No description provided for @step2GetSingleCompatibility.
  ///
  /// In en, this message translates to:
  /// **'2. GET Single Compatibility'**
  String get step2GetSingleCompatibility;

  /// No description provided for @compatibilityId.
  ///
  /// In en, this message translates to:
  /// **'Compatibility ID'**
  String get compatibilityId;

  /// No description provided for @getCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Get Compatibility'**
  String get getCompatibility;

  /// No description provided for @step3GetAllCompatibilities.
  ///
  /// In en, this message translates to:
  /// **'3. GET All Compatibilities'**
  String get step3GetAllCompatibilities;

  /// No description provided for @searchQueryOptional.
  ///
  /// In en, this message translates to:
  /// **'Search Query (Optional)'**
  String get searchQueryOptional;

  /// No description provided for @getAllCompatibilities.
  ///
  /// In en, this message translates to:
  /// **'Get All Compatibilities'**
  String get getAllCompatibilities;

  /// No description provided for @step4GetCompatibleComponentsForComponent.
  ///
  /// In en, this message translates to:
  /// **'4. GET Compatible Components for Component'**
  String get step4GetCompatibleComponentsForComponent;

  /// No description provided for @getCompatibleComponents.
  ///
  /// In en, this message translates to:
  /// **'Get Compatible Components'**
  String get getCompatibleComponents;

  /// No description provided for @step5CheckIfComponentsAreCompatible.
  ///
  /// In en, this message translates to:
  /// **'5. CHECK if Components are Compatible'**
  String get step5CheckIfComponentsAreCompatible;

  /// No description provided for @componentId1.
  ///
  /// In en, this message translates to:
  /// **'Component ID 1'**
  String get componentId1;

  /// No description provided for @componentId2.
  ///
  /// In en, this message translates to:
  /// **'Component ID 2'**
  String get componentId2;

  /// No description provided for @checkCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Check Compatibility'**
  String get checkCompatibility;

  /// No description provided for @step6UpdateCompatibilityNoteAdminOnly.
  ///
  /// In en, this message translates to:
  /// **'6. UPDATE Compatibility Note (Admin Only)'**
  String get step6UpdateCompatibilityNoteAdminOnly;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (Optional)'**
  String get noteOptional;

  /// No description provided for @updateCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Update Compatibility'**
  String get updateCompatibility;

  /// No description provided for @step7DeleteCompatibilityAdminOnly.
  ///
  /// In en, this message translates to:
  /// **'7. DELETE Compatibility (Admin Only)'**
  String get step7DeleteCompatibilityAdminOnly;

  /// No description provided for @deleteCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Delete Compatibility'**
  String get deleteCompatibility;

  /// No description provided for @adminDashboard.
  ///
  /// In en, this message translates to:
  /// **'Admin Dashboard'**
  String get adminDashboard;

  /// No description provided for @dashboardOverview.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Overview'**
  String get dashboardOverview;

  /// No description provided for @errorLoadingDashboardData.
  ///
  /// In en, this message translates to:
  /// **'Error loading dashboard data'**
  String get errorLoadingDashboardData;

  /// No description provided for @unableToLoadDashboardDataPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load dashboard data. Please try again.'**
  String get unableToLoadDashboardDataPleaseTryAgain;

  /// No description provided for @welcomeToAdminDashboard.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Admin Dashboard'**
  String get welcomeToAdminDashboard;

  /// No description provided for @manageYourPlatformReviewContentAndMonitorActivityFrom.
  ///
  /// In en, this message translates to:
  /// **'Manage your platform, review content, and monitor activity from one central location.'**
  String get manageYourPlatformReviewContentAndMonitorActivityFrom;

  /// No description provided for @newUserRegistered.
  ///
  /// In en, this message translates to:
  /// **'New user registered: {login}'**
  String newUserRegistered(Object login);

  /// No description provided for @buildCreated.
  ///
  /// In en, this message translates to:
  /// **'Build created: {name}'**
  String buildCreated(Object name);

  /// No description provided for @forumPostPublished.
  ///
  /// In en, this message translates to:
  /// **'Forum post published: {title}'**
  String forumPostPublished(Object title);

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitled;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @noRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'No recent activity'**
  String get noRecentActivity;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @manageUsers.
  ///
  /// In en, this message translates to:
  /// **'Manage Users'**
  String get manageUsers;

  /// No description provided for @reviewBuilds.
  ///
  /// In en, this message translates to:
  /// **'Review Builds'**
  String get reviewBuilds;

  /// No description provided for @moderateForums.
  ///
  /// In en, this message translates to:
  /// **'Moderate Forums'**
  String get moderateForums;

  /// No description provided for @updateParts.
  ///
  /// In en, this message translates to:
  /// **'Update Parts'**
  String get updateParts;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @featuredBuildsNameContainsFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured Builds (name contains \"featured\")'**
  String get featuredBuildsNameContainsFeatured;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get noDescription;

  /// No description provided for @failedToLoadFeaturedBuilds.
  ///
  /// In en, this message translates to:
  /// **'Failed to load featured builds: {error}'**
  String failedToLoadFeaturedBuilds(Object error);

  /// No description provided for @noBuildsWithFeaturedInTheName.
  ///
  /// In en, this message translates to:
  /// **'No builds with \"featured\" in the name'**
  String get noBuildsWithFeaturedInTheName;

  /// No description provided for @newPost.
  ///
  /// In en, this message translates to:
  /// **'New Post'**
  String get newPost;

  /// No description provided for @searchPostsByTitleAuthorOrTopic.
  ///
  /// In en, this message translates to:
  /// **'Search posts by title, author, or topic...'**
  String get searchPostsByTitleAuthorOrTopic;

  /// No description provided for @noForumPostsFound.
  ///
  /// In en, this message translates to:
  /// **'No forum posts found'**
  String get noForumPostsFound;

  /// No description provided for @unableToLoadForumPosts.
  ///
  /// In en, this message translates to:
  /// **'Unable to load forum posts: {error}'**
  String unableToLoadForumPosts(Object error);

  /// No description provided for @totalPosts.
  ///
  /// In en, this message translates to:
  /// **'Total Posts'**
  String get totalPosts;

  /// No description provided for @topics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topics;

  /// No description provided for @todaysPosts.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Posts'**
  String get todaysPosts;

  /// No description provided for @filtered.
  ///
  /// In en, this message translates to:
  /// **'Filtered'**
  String get filtered;

  /// No description provided for @postTitle.
  ///
  /// In en, this message translates to:
  /// **'Post Title'**
  String get postTitle;

  /// No description provided for @creatorId.
  ///
  /// In en, this message translates to:
  /// **'Creator ID'**
  String get creatorId;

  /// No description provided for @topic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get topic;

  /// No description provided for @posted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get posted;

  /// No description provided for @postId.
  ///
  /// In en, this message translates to:
  /// **'Post ID'**
  String get postId;

  /// No description provided for @untitledPost.
  ///
  /// In en, this message translates to:
  /// **'Untitled Post'**
  String get untitledPost;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @gaming.
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get gaming;

  /// No description provided for @hardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get hardware;

  /// No description provided for @software.
  ///
  /// In en, this message translates to:
  /// **'Software'**
  String get software;

  /// No description provided for @creator.
  ///
  /// In en, this message translates to:
  /// **'Creator: {creatorId}'**
  String creator(Object creatorId);

  /// No description provided for @posted2.
  ///
  /// In en, this message translates to:
  /// **'Posted: {postedAt}'**
  String posted2(Object postedAt);

  /// No description provided for @deletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete Post'**
  String get deletePost;

  /// No description provided for @postDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Post deleted successfully'**
  String get postDeletedSuccessfully;

  /// No description provided for @showingPostsPage.
  ///
  /// In en, this message translates to:
  /// **'Showing {start}-{end} posts (Page {currentPage}{hasMore})'**
  String showingPostsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  );

  /// No description provided for @noPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts'**
  String get noPosts;

  /// No description provided for @createGuide.
  ///
  /// In en, this message translates to:
  /// **'Create Guide'**
  String get createGuide;

  /// No description provided for @searchGuides.
  ///
  /// In en, this message translates to:
  /// **'Search guides...'**
  String get searchGuides;

  /// No description provided for @searchGuidesByTitleAuthorOrCategory.
  ///
  /// In en, this message translates to:
  /// **'Search guides by title, author, or category...'**
  String get searchGuidesByTitleAuthorOrCategory;

  /// No description provided for @noGuidesFound2.
  ///
  /// In en, this message translates to:
  /// **'No guides found'**
  String get noGuidesFound2;

  /// No description provided for @failedToLoadGuides.
  ///
  /// In en, this message translates to:
  /// **'Failed to load guides'**
  String get failedToLoadGuides;

  /// No description provided for @totalGuides.
  ///
  /// In en, this message translates to:
  /// **'Total Guides'**
  String get totalGuides;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @showing.
  ///
  /// In en, this message translates to:
  /// **'Showing'**
  String get showing;

  /// No description provided for @byAuthor.
  ///
  /// In en, this message translates to:
  /// **'By {author}'**
  String byAuthor(Object author);

  /// No description provided for @imageDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Image deleted successfully!'**
  String get imageDeletedSuccessfully;

  /// No description provided for @failedToDeleteImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete image: {error}'**
  String failedToDeleteImage(Object error);

  /// No description provided for @imageUploadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Image uploaded successfully!'**
  String get imageUploadedSuccessfully;

  /// No description provided for @failedToUploadImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload image: {error}'**
  String failedToUploadImage(Object error);

  /// No description provided for @failedToPickImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image: {error}'**
  String failedToPickImage(Object error);

  /// No description provided for @editGuide.
  ///
  /// In en, this message translates to:
  /// **'Edit Guide'**
  String get editGuide;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @titleIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get titleIsRequired;

  /// No description provided for @titleMustBeAtLeast5Characters.
  ///
  /// In en, this message translates to:
  /// **'Title must be at least 5 characters'**
  String get titleMustBeAtLeast5Characters;

  /// No description provided for @titleCannotBeLongerThan100Characters.
  ///
  /// In en, this message translates to:
  /// **'Title cannot be longer than 100 characters'**
  String get titleCannotBeLongerThan100Characters;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @authorIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Author is required'**
  String get authorIsRequired;

  /// No description provided for @authorMustBeAtLeast5Characters.
  ///
  /// In en, this message translates to:
  /// **'Author must be at least 5 characters'**
  String get authorMustBeAtLeast5Characters;

  /// No description provided for @authorCannotBeLongerThan50Characters.
  ///
  /// In en, this message translates to:
  /// **'Author cannot be longer than 50 characters'**
  String get authorCannotBeLongerThan50Characters;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @categoryIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Category is required'**
  String get categoryIsRequired;

  /// No description provided for @categoryMustBeAtLeast5Characters.
  ///
  /// In en, this message translates to:
  /// **'Category must be at least 5 characters'**
  String get categoryMustBeAtLeast5Characters;

  /// No description provided for @categoryCannotBeLongerThan50Characters.
  ///
  /// In en, this message translates to:
  /// **'Category cannot be longer than 50 characters'**
  String get categoryCannotBeLongerThan50Characters;

  /// No description provided for @timeToReadMinutes.
  ///
  /// In en, this message translates to:
  /// **'Time to read (minutes)'**
  String get timeToReadMinutes;

  /// No description provided for @timeToReadIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Time to read is required'**
  String get timeToReadIsRequired;

  /// No description provided for @enterAValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get enterAValidNumber;

  /// No description provided for @timeToReadMustBeBetween0And1000.
  ///
  /// In en, this message translates to:
  /// **'Time to read must be between 0 and 1000 minutes'**
  String get timeToReadMustBeBetween0And1000;

  /// No description provided for @publishedDate.
  ///
  /// In en, this message translates to:
  /// **'Published date: {selectedDate}'**
  String publishedDate(Object selectedDate);

  /// No description provided for @changeDate.
  ///
  /// In en, this message translates to:
  /// **'Change date'**
  String get changeDate;

  /// No description provided for @guideContent.
  ///
  /// In en, this message translates to:
  /// **'Guide content'**
  String get guideContent;

  /// No description provided for @contentIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Content is required'**
  String get contentIsRequired;

  /// No description provided for @contentMustBeAtLeast50Characters.
  ///
  /// In en, this message translates to:
  /// **'Content must be at least 50 characters'**
  String get contentMustBeAtLeast50Characters;

  /// No description provided for @noteOptional2.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional2;

  /// No description provided for @guideImage.
  ///
  /// In en, this message translates to:
  /// **'Guide Image'**
  String get guideImage;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @changeImage.
  ///
  /// In en, this message translates to:
  /// **'Change Image'**
  String get changeImage;

  /// No description provided for @uploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload Image'**
  String get uploadImage;

  /// No description provided for @saveTheGuideFirstToUploadAnImage.
  ///
  /// In en, this message translates to:
  /// **'Save the guide first to upload an image'**
  String get saveTheGuideFirstToUploadAnImage;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @guideCreatedAndImageUploadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Guide created and image uploaded successfully!'**
  String get guideCreatedAndImageUploadedSuccessfully;

  /// No description provided for @guideCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Guide created successfully!'**
  String get guideCreatedSuccessfully;

  /// No description provided for @timeToReadMustBeANumber.
  ///
  /// In en, this message translates to:
  /// **'Time to read must be a number'**
  String get timeToReadMustBeANumber;

  /// No description provided for @guideCreatedYouCanNowUploadAnImage.
  ///
  /// In en, this message translates to:
  /// **'Guide created! You can now upload an image.'**
  String get guideCreatedYouCanNowUploadAnImage;

  /// No description provided for @guideUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Guide updated successfully'**
  String get guideUpdatedSuccessfully;

  /// No description provided for @guideCreatedSuccessfully2.
  ///
  /// In en, this message translates to:
  /// **'Guide created successfully'**
  String get guideCreatedSuccessfully2;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @deleteGuide.
  ///
  /// In en, this message translates to:
  /// **'Delete Guide'**
  String get deleteGuide;

  /// No description provided for @areYouSureYouWantToDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?'**
  String areYouSureYouWantToDelete(Object title);

  /// No description provided for @guideDeleted.
  ///
  /// In en, this message translates to:
  /// **'Guide \"{title}\" deleted'**
  String guideDeleted(Object title);

  /// No description provided for @sendNotification.
  ///
  /// In en, this message translates to:
  /// **'Send Notification'**
  String get sendNotification;

  /// No description provided for @createAndScheduleNotificationsForUsers.
  ///
  /// In en, this message translates to:
  /// **'Create and schedule notifications for users'**
  String get createAndScheduleNotificationsForUsers;

  /// No description provided for @notificationType.
  ///
  /// In en, this message translates to:
  /// **'Notification Type'**
  String get notificationType;

  /// No description provided for @body.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get body;

  /// No description provided for @linkUrlOptional.
  ///
  /// In en, this message translates to:
  /// **'Link URL (Optional)'**
  String get linkUrlOptional;

  /// No description provided for @targetUsers.
  ///
  /// In en, this message translates to:
  /// **'Target Users'**
  String get targetUsers;

  /// No description provided for @selectWhichUserRolesWillReceiveThisNotification.
  ///
  /// In en, this message translates to:
  /// **'Select which user roles will receive this notification'**
  String get selectWhichUserRolesWillReceiveThisNotification;

  /// No description provided for @scheduling.
  ///
  /// In en, this message translates to:
  /// **'Scheduling'**
  String get scheduling;

  /// No description provided for @selectNotificationType.
  ///
  /// In en, this message translates to:
  /// **'Select notification type'**
  String get selectNotificationType;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminder;

  /// No description provided for @offerPromotional.
  ///
  /// In en, this message translates to:
  /// **'Offer / Promotional'**
  String get offerPromotional;

  /// No description provided for @adminNotification.
  ///
  /// In en, this message translates to:
  /// **'Admin Notification'**
  String get adminNotification;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Title'**
  String get notificationTitle;

  /// No description provided for @enterNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter notification title'**
  String get enterNotificationTitle;

  /// No description provided for @titleCannotExceed50Characters.
  ///
  /// In en, this message translates to:
  /// **'Title cannot exceed 50 characters'**
  String get titleCannotExceed50Characters;

  /// No description provided for @notificationBody.
  ///
  /// In en, this message translates to:
  /// **'Notification Body'**
  String get notificationBody;

  /// No description provided for @enterNotificationMessageHtmlSupported.
  ///
  /// In en, this message translates to:
  /// **'Enter notification message (HTML supported)'**
  String get enterNotificationMessageHtmlSupported;

  /// No description provided for @bodyIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Body is required'**
  String get bodyIsRequired;

  /// No description provided for @bodyCannotExceed1000Characters.
  ///
  /// In en, this message translates to:
  /// **'Body cannot exceed 1000 characters'**
  String get bodyCannotExceed1000Characters;

  /// No description provided for @pleaseEnterAValidUrl.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid URL'**
  String get pleaseEnterAValidUrl;

  /// No description provided for @guests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get guests;

  /// No description provided for @unverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverified;

  /// No description provided for @vip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get vip;

  /// No description provided for @moderators.
  ///
  /// In en, this message translates to:
  /// **'Moderators'**
  String get moderators;

  /// No description provided for @administrators.
  ///
  /// In en, this message translates to:
  /// **'Administrators'**
  String get administrators;

  /// No description provided for @owners.
  ///
  /// In en, this message translates to:
  /// **'Owners'**
  String get owners;

  /// No description provided for @banned.
  ///
  /// In en, this message translates to:
  /// **'Banned'**
  String get banned;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @scheduleForFuture.
  ///
  /// In en, this message translates to:
  /// **'Schedule for future'**
  String get scheduleForFuture;

  /// No description provided for @scheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for: {formatScheduledDateTime}'**
  String scheduledFor(Object formatScheduledDateTime);

  /// No description provided for @notificationWillBeSentImmediately.
  ///
  /// In en, this message translates to:
  /// **'Notification will be sent immediately'**
  String get notificationWillBeSentImmediately;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @scheduleNotification.
  ///
  /// In en, this message translates to:
  /// **'Schedule Notification'**
  String get scheduleNotification;

  /// No description provided for @pleaseSelectAtLeastOneUserRole.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one user role'**
  String get pleaseSelectAtLeastOneUserRole;

  /// No description provided for @pleaseSelectBothDateAndTimeForScheduledNotification.
  ///
  /// In en, this message translates to:
  /// **'Please select both date and time for scheduled notification'**
  String get pleaseSelectBothDateAndTimeForScheduledNotification;

  /// No description provided for @scheduledDateAndTimeMustBeInTheFuture.
  ///
  /// In en, this message translates to:
  /// **'Scheduled date and time must be in the future'**
  String get scheduledDateAndTimeMustBeInTheFuture;

  /// No description provided for @noUsersFoundWithTheSelectedRoles.
  ///
  /// In en, this message translates to:
  /// **'No users found with the selected roles'**
  String get noUsersFoundWithTheSelectedRoles;

  /// No description provided for @user3.
  ///
  /// In en, this message translates to:
  /// **'User {userData}: {error}'**
  String user3(Object error, Object userData);

  /// No description provided for @notificationScheduledSuccessfullyForUserS.
  ///
  /// In en, this message translates to:
  /// **'Notification scheduled successfully for {successCount} user(s)!'**
  String notificationScheduledSuccessfullyForUserS(Object successCount);

  /// No description provided for @notificationSentSuccessfullyToUserS.
  ///
  /// In en, this message translates to:
  /// **'Notification sent successfully to {successCount} user(s)!'**
  String notificationSentSuccessfullyToUserS(Object successCount);

  /// No description provided for @notificationSentToUserSButFailedForUser.
  ///
  /// In en, this message translates to:
  /// **'Notification sent to {successCount} user(s), but failed for {failureCount} user(s)'**
  String notificationSentToUserSButFailedForUser(
    Object failureCount,
    Object successCount,
  );

  /// No description provided for @failedToSendNotificationsErrors.
  ///
  /// In en, this message translates to:
  /// **'Failed to send notifications. Errors: {errors}'**
  String failedToSendNotificationsErrors(Object errors);

  /// No description provided for @errorSendingNotifications.
  ///
  /// In en, this message translates to:
  /// **'Error sending notifications: {error}'**
  String errorSendingNotifications(Object error);

  /// No description provided for @addPart.
  ///
  /// In en, this message translates to:
  /// **'Add Part'**
  String get addPart;

  /// No description provided for @searchParts.
  ///
  /// In en, this message translates to:
  /// **'Search parts...'**
  String get searchParts;

  /// No description provided for @searchPartsByNameBrandOrModel.
  ///
  /// In en, this message translates to:
  /// **'Search parts by name, brand, or model...'**
  String get searchPartsByNameBrandOrModel;

  /// No description provided for @noComponentsFound.
  ///
  /// In en, this message translates to:
  /// **'No components found'**
  String get noComponentsFound;

  /// No description provided for @unableToLoadComponentsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load components. Please try again.'**
  String get unableToLoadComponentsPleaseTryAgain;

  /// No description provided for @totalComponents.
  ///
  /// In en, this message translates to:
  /// **'Total Components'**
  String get totalComponents;

  /// No description provided for @types.
  ///
  /// In en, this message translates to:
  /// **'Types'**
  String get types;

  /// No description provided for @withReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'With Release Date'**
  String get withReleaseDate;

  /// No description provided for @page3.
  ///
  /// In en, this message translates to:
  /// **'Page {currentPage} / {totalPages}'**
  String page3(Object currentPage, Object totalPages);

  /// No description provided for @partName.
  ///
  /// In en, this message translates to:
  /// **'Part Name'**
  String get partName;

  /// No description provided for @release.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get release;

  /// No description provided for @memory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get memory;

  /// No description provided for @psu.
  ///
  /// In en, this message translates to:
  /// **'PSU'**
  String get psu;

  /// No description provided for @unnamedComponent.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Component'**
  String get unnamedComponent;

  /// No description provided for @manufacturer2.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer: {manufacturer}'**
  String manufacturer2(Object manufacturer);

  /// No description provided for @release2.
  ///
  /// In en, this message translates to:
  /// **'Release: {release}'**
  String release2(Object release);

  /// No description provided for @parts2.
  ///
  /// In en, this message translates to:
  /// **'Parts: {numberOfParts}'**
  String parts2(Object numberOfParts);

  /// No description provided for @showingComponentsPage.
  ///
  /// In en, this message translates to:
  /// **'Showing {start}-{end} components (Page {currentPage}{hasMore})'**
  String showingComponentsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  );

  /// No description provided for @noComponents.
  ///
  /// In en, this message translates to:
  /// **'No components'**
  String get noComponents;

  /// No description provided for @deleteComponent.
  ///
  /// In en, this message translates to:
  /// **'Delete Component'**
  String get deleteComponent;

  /// No description provided for @componentDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Component deleted successfully'**
  String get componentDeletedSuccessfully;

  /// No description provided for @editComponent.
  ///
  /// In en, this message translates to:
  /// **'Edit Component'**
  String get editComponent;

  /// No description provided for @componentId3.
  ///
  /// In en, this message translates to:
  /// **'Component ID: {id}...'**
  String componentId3(Object id);

  /// No description provided for @type2.
  ///
  /// In en, this message translates to:
  /// **'Type: {componentType}'**
  String type2(Object componentType);

  /// No description provided for @componentUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Component updated successfully'**
  String get componentUpdatedSuccessfully;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @failedToLoadQuizData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load quiz data\n{error}'**
  String failedToLoadQuizData(Object error);

  /// No description provided for @addQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add Question'**
  String get addQuestion;

  /// No description provided for @noQuizQuestionsFound.
  ///
  /// In en, this message translates to:
  /// **'No quiz questions found.'**
  String get noQuizQuestionsFound;

  /// No description provided for @followUpQuestion.
  ///
  /// In en, this message translates to:
  /// **'Follow-up question'**
  String get followUpQuestion;

  /// No description provided for @editQuestion.
  ///
  /// In en, this message translates to:
  /// **'Edit question'**
  String get editQuestion;

  /// No description provided for @deleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete question'**
  String get deleteQuestion;

  /// No description provided for @editQuestion2.
  ///
  /// In en, this message translates to:
  /// **'Edit Question'**
  String get editQuestion2;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// No description provided for @followUpAnswerOptional.
  ///
  /// In en, this message translates to:
  /// **'Follow-up answer (optional)'**
  String get followUpAnswerOptional;

  /// No description provided for @noParentPrimaryQuestion.
  ///
  /// In en, this message translates to:
  /// **'No parent (primary question)'**
  String get noParentPrimaryQuestion;

  /// No description provided for @questionTextIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Question text is required'**
  String get questionTextIsRequired;

  /// No description provided for @questionCreated.
  ///
  /// In en, this message translates to:
  /// **'Question created'**
  String get questionCreated;

  /// No description provided for @questionUpdated.
  ///
  /// In en, this message translates to:
  /// **'Question updated'**
  String get questionUpdated;

  /// No description provided for @operationFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed: {error}'**
  String operationFailed(Object error);

  /// No description provided for @addAnswer.
  ///
  /// In en, this message translates to:
  /// **'Add Answer'**
  String get addAnswer;

  /// No description provided for @editAnswer.
  ///
  /// In en, this message translates to:
  /// **'Edit Answer'**
  String get editAnswer;

  /// No description provided for @answer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answer;

  /// No description provided for @answerCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Answer cannot be empty'**
  String get answerCannotBeEmpty;

  /// No description provided for @answerCreated.
  ///
  /// In en, this message translates to:
  /// **'Answer created'**
  String get answerCreated;

  /// No description provided for @couldNotEditAnswerPleaseRefreshAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not edit answer. Please refresh and try again.'**
  String get couldNotEditAnswerPleaseRefreshAndTryAgain;

  /// No description provided for @answerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Answer updated'**
  String get answerUpdated;

  /// No description provided for @deletingThisQuestionWillAlsoRemoveItsAnswersContinue.
  ///
  /// In en, this message translates to:
  /// **'Deleting this question will also remove its answers. Continue?'**
  String get deletingThisQuestionWillAlsoRemoveItsAnswersContinue;

  /// No description provided for @questionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Question deleted'**
  String get questionDeleted;

  /// No description provided for @failedToDeleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete question: {error}'**
  String failedToDeleteQuestion(Object error);

  /// No description provided for @deleteAnswer.
  ///
  /// In en, this message translates to:
  /// **'Delete answer'**
  String get deleteAnswer;

  /// No description provided for @areYouSureYouWantToDeleteThisAnswer.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this answer?'**
  String get areYouSureYouWantToDeleteThisAnswer;

  /// No description provided for @couldNotFindThisAnswerPleaseRefreshAndTry.
  ///
  /// In en, this message translates to:
  /// **'Could not find this answer. Please refresh and try again.'**
  String get couldNotFindThisAnswerPleaseRefreshAndTry;

  /// No description provided for @answerDeleted.
  ///
  /// In en, this message translates to:
  /// **'Answer deleted'**
  String get answerDeleted;

  /// No description provided for @failedToDeleteAnswer.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete answer: {error}'**
  String failedToDeleteAnswer(Object error);

  /// No description provided for @failedToRefreshQuizData.
  ///
  /// In en, this message translates to:
  /// **'Failed to refresh quiz data: {error}'**
  String failedToRefreshQuizData(Object error);

  /// No description provided for @noAnswersDefinedForThisQuestionYet.
  ///
  /// In en, this message translates to:
  /// **'No answers defined for this question yet.'**
  String get noAnswersDefinedForThisQuestionYet;

  /// No description provided for @created2.
  ///
  /// In en, this message translates to:
  /// **'Created {createdAt}'**
  String created2(Object createdAt);

  /// No description provided for @editAnswer2.
  ///
  /// In en, this message translates to:
  /// **'Edit answer'**
  String get editAnswer2;

  /// No description provided for @quickAddAnswers.
  ///
  /// In en, this message translates to:
  /// **'Quick add answers'**
  String get quickAddAnswers;

  /// No description provided for @enterAnswer.
  ///
  /// In en, this message translates to:
  /// **'Enter answer'**
  String get enterAnswer;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @bulkAddAnswers.
  ///
  /// In en, this message translates to:
  /// **'Bulk add answers'**
  String get bulkAddAnswers;

  /// No description provided for @answerCannotBeEmpty2.
  ///
  /// In en, this message translates to:
  /// **'Answer cannot be empty.'**
  String get answerCannotBeEmpty2;

  /// No description provided for @answerAdded.
  ///
  /// In en, this message translates to:
  /// **'Answer added'**
  String get answerAdded;

  /// No description provided for @failedToAddAnswer.
  ///
  /// In en, this message translates to:
  /// **'Failed to add answer: {error}'**
  String failedToAddAnswer(Object error);

  /// No description provided for @enterOneAnswerPerLine.
  ///
  /// In en, this message translates to:
  /// **'Enter one answer per line.'**
  String get enterOneAnswerPerLine;

  /// No description provided for @exampleGamingOnUltraStreamingSetupVideoEditingWorkhorse.
  ///
  /// In en, this message translates to:
  /// **'Example:\nGaming on ultra\nStreaming setup\nVideo editing workhorse'**
  String get exampleGamingOnUltraStreamingSetupVideoEditingWorkhorse;

  /// No description provided for @pleaseEnterAtLeastOneAnswer.
  ///
  /// In en, this message translates to:
  /// **'Please enter at least one answer.'**
  String get pleaseEnterAtLeastOneAnswer;

  /// No description provided for @addAll.
  ///
  /// In en, this message translates to:
  /// **'Add All'**
  String get addAll;

  /// No description provided for @answersAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} answers added'**
  String answersAdded(Object count);

  /// No description provided for @failedToAddAnswers.
  ///
  /// In en, this message translates to:
  /// **'Failed to add answers: {error}'**
  String failedToAddAnswers(Object error);

  /// No description provided for @unknownServerError.
  ///
  /// In en, this message translates to:
  /// **'Unknown server error'**
  String get unknownServerError;

  /// No description provided for @settingsSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Settings saved successfully!'**
  String get settingsSavedSuccessfully;

  /// No description provided for @failedToSaveSettings.
  ///
  /// In en, this message translates to:
  /// **'Failed to save settings: {error}'**
  String failedToSaveSettings(Object error);

  /// No description provided for @systemThemeIsHandledByTheApplicationBackendTheme.
  ///
  /// In en, this message translates to:
  /// **'System theme is handled by the application. Backend theme unchanged.'**
  String get systemThemeIsHandledByTheApplicationBackendTheme;

  /// No description provided for @themeUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Theme updated successfully!'**
  String get themeUpdatedSuccessfully;

  /// No description provided for @failedToUpdateTheme.
  ///
  /// In en, this message translates to:
  /// **'Failed to update theme: {error}'**
  String failedToUpdateTheme(Object error);

  /// No description provided for @cacheClearedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared successfully!'**
  String get cacheClearedSuccessfully;

  /// No description provided for @failedToClearCache.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear cache: {error}'**
  String failedToClearCache(Object error);

  /// No description provided for @resetSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings'**
  String get resetSettings;

  /// No description provided for @areYouSureYouWantToResetAllSettings.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset all settings to default values?'**
  String get areYouSureYouWantToResetAllSettings;

  /// No description provided for @settingsResetToDefaultValues.
  ///
  /// In en, this message translates to:
  /// **'Settings reset to default values'**
  String get settingsResetToDefaultValues;

  /// No description provided for @errorLoadingSettings.
  ///
  /// In en, this message translates to:
  /// **'Error loading settings: {error}'**
  String errorLoadingSettings(Object error);

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @pleaseLogInToAccessSettings.
  ///
  /// In en, this message translates to:
  /// **'Please log in to access settings'**
  String get pleaseLogInToAccessSettings;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSettings;

  /// No description provided for @enableDesktopNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable desktop notifications'**
  String get enableDesktopNotifications;

  /// No description provided for @emailAlerts.
  ///
  /// In en, this message translates to:
  /// **'Email Alerts'**
  String get emailAlerts;

  /// No description provided for @receiveEmailNotificationsForImportantEvents.
  ///
  /// In en, this message translates to:
  /// **'Receive email notifications for important events'**
  String get receiveEmailNotificationsForImportantEvents;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @systemSettings.
  ///
  /// In en, this message translates to:
  /// **'System Settings'**
  String get systemSettings;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get clearCache;

  /// No description provided for @clearApplicationCacheAndTemporaryFiles.
  ///
  /// In en, this message translates to:
  /// **'Clear application cache and temporary files'**
  String get clearApplicationCacheAndTemporaryFiles;

  /// No description provided for @systemInformation.
  ///
  /// In en, this message translates to:
  /// **'System Information'**
  String get systemInformation;

  /// No description provided for @viewSystemInformationAndVersion.
  ///
  /// In en, this message translates to:
  /// **'View system information and version'**
  String get viewSystemInformationAndVersion;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @resetAllSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset All Settings'**
  String get resetAllSettings;

  /// No description provided for @restoreAllSettingsToDefaultValues.
  ///
  /// In en, this message translates to:
  /// **'Restore all settings to default values'**
  String get restoreAllSettingsToDefaultValues;

  /// No description provided for @selectApplicationTheme.
  ///
  /// In en, this message translates to:
  /// **'Select application theme'**
  String get selectApplicationTheme;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get appVersion;

  /// No description provided for @flutterVersion.
  ///
  /// In en, this message translates to:
  /// **'Flutter Version'**
  String get flutterVersion;

  /// No description provided for @platform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get platform;

  /// No description provided for @web.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get web;

  /// No description provided for @buildDate.
  ///
  /// In en, this message translates to:
  /// **'Build Date'**
  String get buildDate;

  /// No description provided for @addTag.
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get addTag;

  /// No description provided for @searchTags.
  ///
  /// In en, this message translates to:
  /// **'Search tags...'**
  String get searchTags;

  /// No description provided for @searchTagsByNameOrDescription.
  ///
  /// In en, this message translates to:
  /// **'Search tags by name or description...'**
  String get searchTagsByNameOrDescription;

  /// No description provided for @noTagsFound.
  ///
  /// In en, this message translates to:
  /// **'No tags found'**
  String get noTagsFound;

  /// No description provided for @unableToLoadTagsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load tags. Please try again.'**
  String get unableToLoadTagsPleaseTryAgain;

  /// No description provided for @totalTags.
  ///
  /// In en, this message translates to:
  /// **'Total Tags'**
  String get totalTags;

  /// No description provided for @tagName.
  ///
  /// In en, this message translates to:
  /// **'Tag Name'**
  String get tagName;

  /// No description provided for @description2.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description2;

  /// No description provided for @created3.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created3;

  /// No description provided for @showingTagsPage.
  ///
  /// In en, this message translates to:
  /// **'Showing {start}-{end} tags (Page {currentPage}{hasMore})'**
  String showingTagsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  );

  /// No description provided for @noTags.
  ///
  /// In en, this message translates to:
  /// **'No tags'**
  String get noTags;

  /// No description provided for @addNewTag.
  ///
  /// In en, this message translates to:
  /// **'Add New Tag'**
  String get addNewTag;

  /// No description provided for @tagNameCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tag name cannot be empty'**
  String get tagNameCannotBeEmpty;

  /// No description provided for @tagAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Tag added successfully'**
  String get tagAddedSuccessfully;

  /// No description provided for @editTag.
  ///
  /// In en, this message translates to:
  /// **'Edit Tag'**
  String get editTag;

  /// No description provided for @tagUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Tag updated successfully'**
  String get tagUpdatedSuccessfully;

  /// No description provided for @deleteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete Tag'**
  String get deleteTag;

  /// No description provided for @tagDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Tag deleted successfully'**
  String get tagDeletedSuccessfully;

  /// No description provided for @searchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search users...'**
  String get searchUsers;

  /// No description provided for @searchUsersByNameEmailOrId.
  ///
  /// In en, this message translates to:
  /// **'Search users by name, email, or ID...'**
  String get searchUsersByNameEmailOrId;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// No description provided for @unableToLoadUsersPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load users. Please try again.'**
  String get unableToLoadUsersPleaseTryAgain;

  /// No description provided for @totalUsers.
  ///
  /// In en, this message translates to:
  /// **'Total Users'**
  String get totalUsers;

  /// No description provided for @activeUsers.
  ///
  /// In en, this message translates to:
  /// **'Active Users'**
  String get activeUsers;

  /// No description provided for @bannedUsers.
  ///
  /// In en, this message translates to:
  /// **'Banned Users'**
  String get bannedUsers;

  /// No description provided for @newThisMonth.
  ///
  /// In en, this message translates to:
  /// **'New This Month'**
  String get newThisMonth;

  /// No description provided for @joined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joined;

  /// No description provided for @posts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get posts;

  /// No description provided for @unban.
  ///
  /// In en, this message translates to:
  /// **'Unban'**
  String get unban;

  /// No description provided for @ban.
  ///
  /// In en, this message translates to:
  /// **'Ban'**
  String get ban;

  /// No description provided for @banUser.
  ///
  /// In en, this message translates to:
  /// **'Ban User'**
  String get banUser;

  /// No description provided for @banLogin.
  ///
  /// In en, this message translates to:
  /// **'Ban {login}?'**
  String banLogin(Object login);

  /// No description provided for @permanentBan.
  ///
  /// In en, this message translates to:
  /// **'Permanent ban'**
  String get permanentBan;

  /// No description provided for @selectBanExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Select ban expiry date'**
  String get selectBanExpiryDate;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires: {selectedDate}'**
  String expires(Object selectedDate);

  /// No description provided for @userBannedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User banned successfully'**
  String get userBannedSuccessfully;

  /// No description provided for @unbanUser.
  ///
  /// In en, this message translates to:
  /// **'Unban User'**
  String get unbanUser;

  /// No description provided for @areYouSureYouWantToUnban.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to unban {login}?'**
  String areYouSureYouWantToUnban(Object login);

  /// No description provided for @userUnbannedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User unbanned successfully'**
  String get userUnbannedSuccessfully;

  /// No description provided for @deleteUser.
  ///
  /// In en, this message translates to:
  /// **'Delete User'**
  String get deleteUser;

  /// No description provided for @areYouSureYouWantToDeleteThisAction3.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {login}? This action cannot be undone.'**
  String areYouSureYouWantToDeleteThisAction3(Object login);

  /// No description provided for @userDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User deleted successfully'**
  String get userDeletedSuccessfully;

  /// No description provided for @joined2.
  ///
  /// In en, this message translates to:
  /// **'Joined: {registeredAt}'**
  String joined2(Object registeredAt);

  /// No description provided for @builds2.
  ///
  /// In en, this message translates to:
  /// **'Builds: {buildsCount}'**
  String builds2(Object buildsCount);

  /// No description provided for @posts2.
  ///
  /// In en, this message translates to:
  /// **'Posts: {postsCount}'**
  String posts2(Object postsCount);

  /// No description provided for @showingUsersPage.
  ///
  /// In en, this message translates to:
  /// **'Showing {start}-{end} users (Page {currentPage}{hasMore})'**
  String showingUsersPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  );

  /// No description provided for @noUsers.
  ///
  /// In en, this message translates to:
  /// **'No users'**
  String get noUsers;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get orContinueWith;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully!'**
  String get passwordChangedSuccessfully;

  /// No description provided for @pleaseSignInToChangeYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to change your password'**
  String get pleaseSignInToChangeYourPassword;

  /// No description provided for @changeYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Change Your Password'**
  String get changeYourPassword;

  /// No description provided for @enterYourCurrentPasswordAndChooseANewOne.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password and choose a new one'**
  String get enterYourCurrentPasswordAndChooseANewOne;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @enterYourCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get enterYourCurrentPassword;

  /// No description provided for @pleaseEnterYourCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your current password'**
  String get pleaseEnterYourCurrentPassword;

  /// No description provided for @passwordMustBeAtLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMustBeAtLeast8Characters;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @enterYourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get enterYourNewPassword;

  /// No description provided for @pleaseEnterANewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a new password'**
  String get pleaseEnterANewPassword;

  /// No description provided for @newPasswordMustBeDifferentFromCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'New password must be different from current password'**
  String get newPasswordMustBeDifferentFromCurrentPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @confirmYourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your new password'**
  String get confirmYourNewPassword;

  /// No description provided for @pleaseConfirmYourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your new password'**
  String get pleaseConfirmYourNewPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordRequirements.
  ///
  /// In en, this message translates to:
  /// **'Password Requirements:'**
  String get passwordRequirements;

  /// No description provided for @atLeast8CharactersLongMustBeDifferentFrom.
  ///
  /// In en, this message translates to:
  /// **'• At least 8 characters long\n• Must be different from current password\n• Use a combination of letters, numbers, and symbols for better security'**
  String get atLeast8CharactersLongMustBeDifferentFrom;

  /// No description provided for @unableToLoadUserDataPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load user data. Please try again.'**
  String get unableToLoadUserDataPleaseTryAgain;

  /// No description provided for @confirmingYourRegistration.
  ///
  /// In en, this message translates to:
  /// **'Confirming your registration...'**
  String get confirmingYourRegistration;

  /// No description provided for @registrationConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Registration Confirmed!'**
  String get registrationConfirmed;

  /// No description provided for @yourAccountHasBeenSuccessfullyConfirmedRedirectingToLogin.
  ///
  /// In en, this message translates to:
  /// **'Your account has been successfully confirmed! Redirecting to login...'**
  String get yourAccountHasBeenSuccessfullyConfirmedRedirectingToLogin;

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration Failed'**
  String get registrationFailed;

  /// No description provided for @anErrorOccurredWhileConfirmingYourRegistrationPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while confirming your registration. Please try again or contact support.'**
  String get anErrorOccurredWhileConfirmingYourRegistrationPleaseTry;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @setNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Set New Password'**
  String get setNewPassword;

  /// No description provided for @pleaseEnterYourNewPasswordBelowMakeSureIts.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new password below. Make sure it\'s secure.'**
  String get pleaseEnterYourNewPasswordBelowMakeSureIts;

  /// No description provided for @resetInformation.
  ///
  /// In en, this message translates to:
  /// **'Reset Information:'**
  String get resetInformation;

  /// No description provided for @userId2.
  ///
  /// In en, this message translates to:
  /// **'User ID: {savedUserId}'**
  String userId2(Object savedUserId);

  /// No description provided for @token.
  ///
  /// In en, this message translates to:
  /// **'Token: {savedToken}...'**
  String token(Object savedToken);

  /// No description provided for @passwordMustBeAtLeast6Characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMustBeAtLeast6Characters;

  /// No description provided for @resetting.
  ///
  /// In en, this message translates to:
  /// **'Resetting...'**
  String get resetting;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @invalidOrMissingResetTokenTheResetLinkMay.
  ///
  /// In en, this message translates to:
  /// **'Invalid or missing reset token. The reset link may have expired or is invalid. Please request a new password reset link.'**
  String get invalidOrMissingResetTokenTheResetLinkMay;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @noWorriesEnterYourEmailAddressAndWellSend.
  ///
  /// In en, this message translates to:
  /// **'No worries! Enter your email address and we\'ll send you a link to reset your password.'**
  String get noWorriesEnterYourEmailAddressAndWellSend;

  /// No description provided for @secureReset.
  ///
  /// In en, this message translates to:
  /// **'Secure Reset'**
  String get secureReset;

  /// No description provided for @wellSendYouASecureLinkToResetYour.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send you a secure link to reset your password'**
  String get wellSendYouASecureLinkToResetYour;

  /// No description provided for @emailVerification.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get emailVerification;

  /// No description provided for @checkYourInboxForThePasswordResetLink.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox for the password reset link'**
  String get checkYourInboxForThePasswordResetLink;

  /// No description provided for @safeSecure.
  ///
  /// In en, this message translates to:
  /// **'Safe & Secure'**
  String get safeSecure;

  /// No description provided for @yourAccountSecurityIsOurTopPriority.
  ///
  /// In en, this message translates to:
  /// **'Your account security is our top priority'**
  String get yourAccountSecurityIsOurTopPriority;

  /// No description provided for @enterYourEmailToReceiveAResetLink.
  ///
  /// In en, this message translates to:
  /// **'Enter your email to receive a reset link'**
  String get enterYourEmailToReceiveAResetLink;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @pleaseEnterYourEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get pleaseEnterYourEmailAddress;

  /// No description provided for @pleaseEnterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get pleaseEnterAValidEmailAddress;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @buildYourDreamPcWithOurComprehensivePlatformJoin.
  ///
  /// In en, this message translates to:
  /// **'Build your dream PC with our comprehensive platform.\nJoin thousands of PC enthusiasts and share your builds.'**
  String get buildYourDreamPcWithOurComprehensivePlatformJoin;

  /// No description provided for @lightningFast.
  ///
  /// In en, this message translates to:
  /// **'Lightning Fast'**
  String get lightningFast;

  /// No description provided for @quickAccessToAllYourBuilds.
  ///
  /// In en, this message translates to:
  /// **'Quick access to all your builds'**
  String get quickAccessToAllYourBuilds;

  /// No description provided for @communityDriven.
  ///
  /// In en, this message translates to:
  /// **'Community Driven'**
  String get communityDriven;

  /// No description provided for @connectWithPcBuildingEnthusiasts.
  ///
  /// In en, this message translates to:
  /// **'Connect with PC building enthusiasts'**
  String get connectWithPcBuildingEnthusiasts;

  /// No description provided for @securePrivate.
  ///
  /// In en, this message translates to:
  /// **'Secure & Private'**
  String get securePrivate;

  /// No description provided for @yourDataIsSafeWithUs.
  ///
  /// In en, this message translates to:
  /// **'Your data is safe with us'**
  String get yourDataIsSafeWithUs;

  /// No description provided for @welcomeBack2.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack2;

  /// No description provided for @usernameOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Username or Email'**
  String get usernameOrEmail;

  /// No description provided for @usernameOrEmailIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Username or Email is required'**
  String get usernameOrEmailIsRequired;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordIsRequired;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgotPassword2.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword2;

  /// No description provided for @privacyAndTerms.
  ///
  /// In en, this message translates to:
  /// **'Privacy and Terms'**
  String get privacyAndTerms;

  /// No description provided for @toProvideYouWithTheBestExperienceWeUse.
  ///
  /// In en, this message translates to:
  /// **'To provide you with the best experience, we use your data to:'**
  String get toProvideYouWithTheBestExperienceWeUse;

  /// No description provided for @saveYourPcBuildsAndPersonalPreferences.
  ///
  /// In en, this message translates to:
  /// **'• Save your PC builds and personal preferences.'**
  String get saveYourPcBuildsAndPersonalPreferences;

  /// No description provided for @personalizeContentAndSuggestions.
  ///
  /// In en, this message translates to:
  /// **'• Personalize content and suggestions.'**
  String get personalizeContentAndSuggestions;

  /// No description provided for @ensureTheSecurityOfOurPlatform.
  ///
  /// In en, this message translates to:
  /// **'• Ensure the security of our platform.'**
  String get ensureTheSecurityOfOurPlatform;

  /// No description provided for @weAlsoUseCookiesAndSimilarTechnologiesToHelp.
  ///
  /// In en, this message translates to:
  /// **'We also use cookies and similar technologies to help us understand how you use our service. By clicking \"Accept\", you agree to our use of this data as described in our full Privacy Policy.'**
  String get weAlsoUseCookiesAndSimilarTechnologiesToHelp;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @preferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get preferNotToSay;

  /// No description provided for @joinOurCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join Our Community!'**
  String get joinOurCommunity;

  /// No description provided for @createYourAccountAndStartBuildingAmazingPCsShare.
  ///
  /// In en, this message translates to:
  /// **'Create your account and start building amazing PCs.\nShare your builds, connect with enthusiasts, and get expert advice.'**
  String get createYourAccountAndStartBuildingAmazingPCsShare;

  /// No description provided for @createBuilds.
  ///
  /// In en, this message translates to:
  /// **'Create Builds'**
  String get createBuilds;

  /// No description provided for @saveAndShareYourPcConfigurations.
  ///
  /// In en, this message translates to:
  /// **'Save and share your PC configurations'**
  String get saveAndShareYourPcConfigurations;

  /// No description provided for @joinCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join Community'**
  String get joinCommunity;

  /// No description provided for @getExpertAdvice.
  ///
  /// In en, this message translates to:
  /// **'Get Expert Advice'**
  String get getExpertAdvice;

  /// No description provided for @learnFromExperiencedBuilders.
  ///
  /// In en, this message translates to:
  /// **'Learn from experienced builders'**
  String get learnFromExperiencedBuilders;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @joinKazabuildAndStartBuilding.
  ///
  /// In en, this message translates to:
  /// **'Join KAZABUILD and start building'**
  String get joinKazabuildAndStartBuilding;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @phoneNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone Number (Optional)'**
  String get phoneNumberOptional;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @addressOptional.
  ///
  /// In en, this message translates to:
  /// **'Address (Optional)'**
  String get addressOptional;

  /// No description provided for @countryOptional.
  ///
  /// In en, this message translates to:
  /// **'Country (Optional)'**
  String get countryOptional;

  /// No description provided for @cityOptional.
  ///
  /// In en, this message translates to:
  /// **'City (Optional)'**
  String get cityOptional;

  /// No description provided for @streetOptional.
  ///
  /// In en, this message translates to:
  /// **'Street (Optional)'**
  String get streetOptional;

  /// No description provided for @streetNo.
  ///
  /// In en, this message translates to:
  /// **'Street No.'**
  String get streetNo;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccount;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @youMustAcceptTheTermsAndPrivacyPolicyTo.
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms and privacy policy to continue.'**
  String get youMustAcceptTheTermsAndPrivacyPolicyTo;

  /// No description provided for @pleaseCheckYourEmailToConfirmYourRegistration.
  ///
  /// In en, this message translates to:
  /// **'{successMessage} Please check your email to confirm your registration.'**
  String pleaseCheckYourEmailToConfirmYourRegistration(Object successMessage);

  /// No description provided for @byContinuingYouAgreeToOur.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our '**
  String get byContinuingYouAgreeToOur;

  /// No description provided for @termsAndPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Terms and Privacy Policy'**
  String get termsAndPrivacyPolicy;

  /// No description provided for @buildImageOptional.
  ///
  /// In en, this message translates to:
  /// **'Build Image (Optional)'**
  String get buildImageOptional;

  /// No description provided for @selectImage.
  ///
  /// In en, this message translates to:
  /// **'Select Image'**
  String get selectImage;

  /// No description provided for @removeImage.
  ///
  /// In en, this message translates to:
  /// **'Remove Image'**
  String get removeImage;

  /// No description provided for @clearAllComponents.
  ///
  /// In en, this message translates to:
  /// **'Clear All Components'**
  String get clearAllComponents;

  /// No description provided for @areYouSureYouWantToRemoveAllSelected.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove all selected components from your build?'**
  String get areYouSureYouWantToRemoveAllSelected;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @allComponentsCleared.
  ///
  /// In en, this message translates to:
  /// **'All components cleared'**
  String get allComponentsCleared;

  /// No description provided for @selectedComponentHasNoIdTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Selected component has no ID. Try another.'**
  String get selectedComponentHasNoIdTryAnother;

  /// No description provided for @failedToPublishBuild.
  ///
  /// In en, this message translates to:
  /// **'Failed to publish build: {error}'**
  String failedToPublishBuild(Object error);

  /// No description provided for @pleaseLogInToPublishYourBuild.
  ///
  /// In en, this message translates to:
  /// **'Please log in to publish your build.'**
  String get pleaseLogInToPublishYourBuild;

  /// No description provided for @pleaseAddAtLeastOneComponentToYourBuild.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one component to your build before posting.'**
  String get pleaseAddAtLeastOneComponentToYourBuild;

  /// No description provided for @buildSuccessfullyPublished.
  ///
  /// In en, this message translates to:
  /// **'Build successfully published'**
  String get buildSuccessfullyPublished;

  /// No description provided for @componentProductPrice.
  ///
  /// In en, this message translates to:
  /// **'**Component** | **Product** | **Price**'**
  String get componentProductPrice;

  /// No description provided for @invalidBuildLink.
  ///
  /// In en, this message translates to:
  /// **'Invalid build link'**
  String get invalidBuildLink;

  /// No description provided for @saveBuildToGenerateLink.
  ///
  /// In en, this message translates to:
  /// **'Save build to generate link'**
  String get saveBuildToGenerateLink;

  /// No description provided for @buildLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Build link copied!'**
  String get buildLinkCopied;

  /// No description provided for @markup.
  ///
  /// In en, this message translates to:
  /// **'Markup:'**
  String get markup;

  /// No description provided for @redditMarkup.
  ///
  /// In en, this message translates to:
  /// **'Reddit Markup'**
  String get redditMarkup;

  /// No description provided for @redditMarkupCopied.
  ///
  /// In en, this message translates to:
  /// **'Reddit markup copied!'**
  String get redditMarkupCopied;

  /// No description provided for @textMarkup.
  ///
  /// In en, this message translates to:
  /// **'Text Markup'**
  String get textMarkup;

  /// No description provided for @textFormatCopied.
  ///
  /// In en, this message translates to:
  /// **'Text format copied!'**
  String get textFormatCopied;

  /// No description provided for @newBuild.
  ///
  /// In en, this message translates to:
  /// **'New Build'**
  String get newBuild;

  /// No description provided for @estW.
  ///
  /// In en, this message translates to:
  /// **'Est: {estimatedWattage}W'**
  String estW(Object estimatedWattage);

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PRICE'**
  String get totalPrice;

  /// No description provided for @saveList.
  ///
  /// In en, this message translates to:
  /// **'Save List'**
  String get saveList;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareToExplore.
  ///
  /// In en, this message translates to:
  /// **'Share to Explore'**
  String get shareToExplore;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @addName.
  ///
  /// In en, this message translates to:
  /// **'Add {name}'**
  String addName(Object name);

  /// No description provided for @component.
  ///
  /// In en, this message translates to:
  /// **'COMPONENT'**
  String get component;

  /// No description provided for @selection.
  ///
  /// In en, this message translates to:
  /// **'SELECTION'**
  String get selection;

  /// No description provided for @price2.
  ///
  /// In en, this message translates to:
  /// **'PRICE'**
  String get price2;

  /// No description provided for @cores.
  ///
  /// In en, this message translates to:
  /// **'{coreTotal} Cores • {socketType}'**
  String cores(Object coreTotal, Object socketType);

  /// No description provided for @unknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown User'**
  String get unknownUser;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @imageLinkCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Image link copied to clipboard'**
  String get imageLinkCopiedToClipboard;

  /// No description provided for @maximum5ImagesAllowedOnlyFirst5WillBe.
  ///
  /// In en, this message translates to:
  /// **'Maximum 5 images allowed. Only first 5 will be uploaded.'**
  String get maximum5ImagesAllowedOnlyFirst5WillBe;

  /// No description provided for @failedToPickImages.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick images: {error}'**
  String failedToPickImages(Object error);

  /// No description provided for @commentPostedButImagesFailed.
  ///
  /// In en, this message translates to:
  /// **'Comment posted but images failed: {error}'**
  String commentPostedButImagesFailed(Object error);

  /// No description provided for @failedToPostComment.
  ///
  /// In en, this message translates to:
  /// **'Failed to post comment: {error}'**
  String failedToPostComment(Object error);

  /// No description provided for @shareYourThoughtsAboutThisBuildYouCanAlso.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts about this build. You can also attach up to 5 images. Press Enter to submit.'**
  String get shareYourThoughtsAboutThisBuildYouCanAlso;

  /// No description provided for @addImages.
  ///
  /// In en, this message translates to:
  /// **'Add images'**
  String get addImages;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @copyImageLink.
  ///
  /// In en, this message translates to:
  /// **'Copy image link'**
  String get copyImageLink;

  /// No description provided for @unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized'**
  String get unauthorized;

  /// No description provided for @unableToLoadBuildInformation.
  ///
  /// In en, this message translates to:
  /// **'Unable to load build information.'**
  String get unableToLoadBuildInformation;

  /// No description provided for @youCanOnlyEditYourOwnBuilds.
  ///
  /// In en, this message translates to:
  /// **'You can only edit your own builds.'**
  String get youCanOnlyEditYourOwnBuilds;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @editBuild.
  ///
  /// In en, this message translates to:
  /// **'Edit Build'**
  String get editBuild;

  /// No description provided for @enterBuildName2.
  ///
  /// In en, this message translates to:
  /// **'Enter build name'**
  String get enterBuildName2;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter description'**
  String get enterDescription;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draft;

  /// No description provided for @errorLoadingBuild.
  ///
  /// In en, this message translates to:
  /// **'Error loading build'**
  String get errorLoadingBuild;

  /// No description provided for @buildNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Build name is required'**
  String get buildNameIsRequired;

  /// No description provided for @buildNameMustBeAtLeast3Characters.
  ///
  /// In en, this message translates to:
  /// **'Build name must be at least 3 characters'**
  String get buildNameMustBeAtLeast3Characters;

  /// No description provided for @successfullySaved.
  ///
  /// In en, this message translates to:
  /// **'Successfully saved'**
  String get successfullySaved;

  /// No description provided for @failedToUpdateBuild.
  ///
  /// In en, this message translates to:
  /// **'Failed to update build: {error}'**
  String failedToUpdateBuild(Object error);

  /// No description provided for @addComponent.
  ///
  /// In en, this message translates to:
  /// **'Add Component'**
  String get addComponent;

  /// No description provided for @noComponentsAddedYetClickAddComponentToAdd.
  ///
  /// In en, this message translates to:
  /// **'No components added yet. Click \"Add Component\" to add components to your build.'**
  String get noComponentsAddedYetClickAddComponentToAdd;

  /// No description provided for @removeComponent.
  ///
  /// In en, this message translates to:
  /// **'Remove component'**
  String get removeComponent;

  /// No description provided for @selectComponentType.
  ///
  /// In en, this message translates to:
  /// **'Select Component Type'**
  String get selectComponentType;

  /// No description provided for @componentAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Component added successfully'**
  String get componentAddedSuccessfully;

  /// No description provided for @failedToAddComponent.
  ///
  /// In en, this message translates to:
  /// **'Failed to add component: {error}'**
  String failedToAddComponent(Object error);

  /// No description provided for @removeComponent2.
  ///
  /// In en, this message translates to:
  /// **'Remove Component'**
  String get removeComponent2;

  /// No description provided for @areYouSureYouWantToRemoveThisComponent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this component from the build?'**
  String get areYouSureYouWantToRemoveThisComponent;

  /// No description provided for @componentRemovedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Component removed successfully'**
  String get componentRemovedSuccessfully;

  /// No description provided for @failedToRemoveComponent.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove component: {error}'**
  String failedToRemoveComponent(Object error);

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'Date Range'**
  String get dateRange;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get last30Days;

  /// No description provided for @last3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 Months'**
  String get last3Months;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @mb.
  ///
  /// In en, this message translates to:
  /// **'MB'**
  String get mb;

  /// No description provided for @ram.
  ///
  /// In en, this message translates to:
  /// **'RAM'**
  String get ram;

  /// No description provided for @ssd.
  ///
  /// In en, this message translates to:
  /// **'SSD'**
  String get ssd;

  /// No description provided for @fan.
  ///
  /// In en, this message translates to:
  /// **'Fan'**
  String get fan;

  /// No description provided for @loadingComponents.
  ///
  /// In en, this message translates to:
  /// **'Loading components...'**
  String get loadingComponents;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @errorLoadingPosts.
  ///
  /// In en, this message translates to:
  /// **'Error loading posts'**
  String get errorLoadingPosts;

  /// No description provided for @mAgo.
  ///
  /// In en, this message translates to:
  /// **'{inMinutes}m ago'**
  String mAgo(Object inMinutes);

  /// No description provided for @hAgo.
  ///
  /// In en, this message translates to:
  /// **'{inHours}h ago'**
  String hAgo(Object inHours);

  /// No description provided for @dAgo.
  ///
  /// In en, this message translates to:
  /// **'{inDays, plural, other{{inDays}d ago}}'**
  String dAgo(num inDays);

  /// No description provided for @moAgo.
  ///
  /// In en, this message translates to:
  /// **'{months}mo ago'**
  String moAgo(Object months);

  /// No description provided for @yAgo.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, other{{years}y ago}}'**
  String yAgo(num years);

  /// No description provided for @communityForum.
  ///
  /// In en, this message translates to:
  /// **'COMMUNITY FORUM'**
  String get communityForum;

  /// No description provided for @communityHub.
  ///
  /// In en, this message translates to:
  /// **'Community Hub'**
  String get communityHub;

  /// No description provided for @connectShareAndLearnFromFellowPcBuildingEnthusiasts.
  ///
  /// In en, this message translates to:
  /// **'Connect, share, and learn from fellow PC building enthusiasts'**
  String get connectShareAndLearnFromFellowPcBuildingEnthusiasts;

  /// No description provided for @searchForTopics.
  ///
  /// In en, this message translates to:
  /// **'Search for topics...'**
  String get searchForTopics;

  /// No description provided for @tryAdjustingYourFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters'**
  String get tryAdjustingYourFilters;

  /// No description provided for @generalDiscussion.
  ///
  /// In en, this message translates to:
  /// **'General Discussion'**
  String get generalDiscussion;

  /// No description provided for @errorLoadingPost2.
  ///
  /// In en, this message translates to:
  /// **'Error loading post: {error}'**
  String errorLoadingPost2(Object error);

  /// No description provided for @checkOutMyNewBuild.
  ///
  /// In en, this message translates to:
  /// **'Check out my new build: {name}'**
  String checkOutMyNewBuild(Object name);

  /// No description provided for @iJustFinishedPlanningMyNewPcBuildAnd.
  ///
  /// In en, this message translates to:
  /// **'I just finished planning my new PC build and wanted to share it with the community!\n\n**Build Name:** {name}\n**Description:** {description}\n\nLet me know what you think!'**
  String iJustFinishedPlanningMyNewPcBuildAnd(Object description, Object name);

  /// No description provided for @youMustBeLoggedInToPost.
  ///
  /// In en, this message translates to:
  /// **'You must be logged in to post.'**
  String get youMustBeLoggedInToPost;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success!'**
  String get success;

  /// No description provided for @yourPostHasBeenUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your post has been updated successfully!'**
  String get yourPostHasBeenUpdatedSuccessfully;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @yourPostHasBeenCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your post has been created successfully!'**
  String get yourPostHasBeenCreatedSuccessfully;

  /// No description provided for @failedToCreatePost.
  ///
  /// In en, this message translates to:
  /// **'Failed to create post: {error}'**
  String failedToCreatePost(Object error);

  /// No description provided for @editPost.
  ///
  /// In en, this message translates to:
  /// **'Edit Post'**
  String get editPost;

  /// No description provided for @updateYourPostContent.
  ///
  /// In en, this message translates to:
  /// **'Update your post content'**
  String get updateYourPostContent;

  /// No description provided for @shareYourThoughtsWithTheCommunity.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts with the community'**
  String get shareYourThoughtsWithTheCommunity;

  /// No description provided for @enterACatchyTitleForYourPost.
  ///
  /// In en, this message translates to:
  /// **'Enter a catchy title for your post...'**
  String get enterACatchyTitleForYourPost;

  /// No description provided for @chooseAClearAndDescriptiveTitleThatSummarizesYour.
  ///
  /// In en, this message translates to:
  /// **'Choose a clear and descriptive title that summarizes your post'**
  String get chooseAClearAndDescriptiveTitleThatSummarizesYour;

  /// No description provided for @titleCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Title cannot be empty'**
  String get titleCannotBeEmpty;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @writeYourPostContentHere.
  ///
  /// In en, this message translates to:
  /// **'Write your post content here...'**
  String get writeYourPostContentHere;

  /// No description provided for @shareYourThoughtsQuestionsOrExperiencesYouCanAlso.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts, questions, or experiences. You can also attach images below.'**
  String get shareYourThoughtsQuestionsOrExperiencesYouCanAlso;

  /// No description provided for @contentCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Content cannot be empty'**
  String get contentCannotBeEmpty;

  /// No description provided for @attachImages.
  ///
  /// In en, this message translates to:
  /// **'Attach Images'**
  String get attachImages;

  /// No description provided for @addImages2.
  ///
  /// In en, this message translates to:
  /// **'Add Images'**
  String get addImages2;

  /// No description provided for @updatePost.
  ///
  /// In en, this message translates to:
  /// **'Update Post'**
  String get updatePost;

  /// No description provided for @submitPost.
  ///
  /// In en, this message translates to:
  /// **'Submit Post'**
  String get submitPost;

  /// No description provided for @postIdIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Post ID is required'**
  String get postIdIsRequired;

  /// No description provided for @discussion.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get discussion;

  /// No description provided for @unableToLoadPostPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load post. Please try again.'**
  String get unableToLoadPostPleaseTryAgain;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get loadMore;

  /// No description provided for @linkedBuild.
  ///
  /// In en, this message translates to:
  /// **'Linked Build'**
  String get linkedBuild;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Login required'**
  String get loginRequired;

  /// No description provided for @error3.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String error3(Object error);

  /// No description provided for @logInToReply.
  ///
  /// In en, this message translates to:
  /// **'Log in to reply'**
  String get logInToReply;

  /// No description provided for @writeAReply.
  ///
  /// In en, this message translates to:
  /// **'Write a reply...'**
  String get writeAReply;

  /// No description provided for @shareYourThoughtsOrReplyToOtherCommentsYou.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts or reply to other comments. You can attach images. Press Enter to submit.'**
  String get shareYourThoughtsOrReplyToOtherCommentsYou;

  /// No description provided for @specification.
  ///
  /// In en, this message translates to:
  /// **'Specification:'**
  String get specification;

  /// No description provided for @pricePin.
  ///
  /// In en, this message translates to:
  /// **'Price: {totalPrice} PLN'**
  String pricePin(Object totalPrice);

  /// No description provided for @priceNA.
  ///
  /// In en, this message translates to:
  /// **'Price: N/A'**
  String get priceNA;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @ourMission.
  ///
  /// In en, this message translates to:
  /// **'Our Mission'**
  String get ourMission;

  /// No description provided for @atKazaBuildOurMissionIsToDemystifyThe.
  ///
  /// In en, this message translates to:
  /// **'At Kaza Build, our mission is to demystify the process of building a personal computer. We believe that everyone, from seasoned enthusiasts to absolute beginners, should have the power to create a machine perfectly tailored to their needs without the usual hassle. Our platform provides intuitive tools, comprehensive compatibility checks, and a vibrant community to guide you every step of the way.'**
  String get atKazaBuildOurMissionIsToDemystifyThe;

  /// No description provided for @meetTheTeam.
  ///
  /// In en, this message translates to:
  /// **'Meet the Team'**
  String get meetTheTeam;

  /// No description provided for @founder.
  ///
  /// In en, this message translates to:
  /// **'Founder'**
  String get founder;

  /// No description provided for @ourStory.
  ///
  /// In en, this message translates to:
  /// **'Our Story'**
  String get ourStory;

  /// No description provided for @kazaBuildStartedAsAPassionProjectAmongA.
  ///
  /// In en, this message translates to:
  /// **'Kaza Build started as a passion project among a group of friends tired of the confusing and often frustrating experience of picking PC parts. We envisioned a smarter, more user-friendly platform that could prevent compatibility errors and help users find the best components for their budget. From a simple spreadsheet to a full-fledged application, our goal has remained the same: to empower builders and foster a community of creators.'**
  String get kazaBuildStartedAsAPassionProjectAmongA;

  /// No description provided for @buildingYourDreamPcSimplified.
  ///
  /// In en, this message translates to:
  /// **'Building Your Dream PC, Simplified.'**
  String get buildingYourDreamPcSimplified;

  /// No description provided for @stillHaveQuestions.
  ///
  /// In en, this message translates to:
  /// **'Still have questions?'**
  String get stillHaveQuestions;

  /// No description provided for @ifYouCouldntFindTheAnswerYoureLookingFor.
  ///
  /// In en, this message translates to:
  /// **'If you couldn\'t find the answer you\'re looking for, please contact our support team or visit our feedback page.'**
  String get ifYouCouldntFindTheAnswerYoureLookingFor;

  /// No description provided for @whatIsKazaBuild.
  ///
  /// In en, this message translates to:
  /// **'What is KazaBuild?'**
  String get whatIsKazaBuild;

  /// No description provided for @kazabuildIsAComprehensivePcBuildingPlatformThatHelps.
  ///
  /// In en, this message translates to:
  /// **'KazaBuild is a comprehensive PC building platform that helps you plan, build, and share your custom PC configurations. You can browse components, check compatibility, create builds, and get recommendations based on your needs.'**
  String get kazabuildIsAComprehensivePcBuildingPlatformThatHelps;

  /// No description provided for @toCreateABuildNavigateToTheBuildNow.
  ///
  /// In en, this message translates to:
  /// **'To create a build, navigate to the \"Build Now\" page from the main menu. You can add components by category (CPU, GPU, RAM, etc.), and our system will automatically check compatibility between components. Once you\'re satisfied with your build, you can save it and share it with the community.'**
  String get toCreateABuildNavigateToTheBuildNow;

  /// No description provided for @howDoesComponentCompatibilityCheckingWork.
  ///
  /// In en, this message translates to:
  /// **'How does component compatibility checking work?'**
  String get howDoesComponentCompatibilityCheckingWork;

  /// No description provided for @kazabuildAutomaticallyChecksCompatibilityBetweenComponentsAsYouAdd.
  ///
  /// In en, this message translates to:
  /// **'KazaBuild automatically checks compatibility between components as you add them to your build. The system verifies socket compatibility for CPUs and motherboards, RAM compatibility, power supply requirements, case size constraints, and other technical specifications to ensure your build will work together.'**
  String get kazabuildAutomaticallyChecksCompatibilityBetweenComponentsAsYouAdd;

  /// No description provided for @weStriveToKeepOurComponentDatabaseAsCurrent.
  ///
  /// In en, this message translates to:
  /// **'We strive to keep our component database as current as possible. Prices are updated regularly, but we recommend checking with retailers for the most current pricing before making a purchase. Prices may vary by region and availability.'**
  String get weStriveToKeepOurComponentDatabaseAsCurrent;

  /// No description provided for @yesOnceYouCreateABuildYouCanPublish.
  ///
  /// In en, this message translates to:
  /// **'Yes! Once you create a build, you can publish it to the community. Other users can view your builds, rate them, and get inspiration for their own projects. You can also keep builds private if you prefer.'**
  String get yesOnceYouCreateABuildYouCanPublish;

  /// No description provided for @isKazaBuildFreeToUse.
  ///
  /// In en, this message translates to:
  /// **'Is KazaBuild free to use?'**
  String get isKazaBuildFreeToUse;

  /// No description provided for @yesKazaBuildIsCompletelyFreeToUseYouCan.
  ///
  /// In en, this message translates to:
  /// **'Yes, KazaBuild is completely free to use. You can create unlimited builds, browse components, participate in forums, and access all features without any cost.'**
  String get yesKazaBuildIsCompletelyFreeToUseYouCan;

  /// No description provided for @howDoIFindSimilarBuildsToMine.
  ///
  /// In en, this message translates to:
  /// **'How do I find similar builds to mine?'**
  String get howDoIFindSimilarBuildsToMine;

  /// No description provided for @youCanBrowseTheExploreBuildsSectionToSee.
  ///
  /// In en, this message translates to:
  /// **'You can browse the \"Explore Builds\" section to see builds shared by the community. Use filters to find builds with similar components, price ranges, or use cases. You can also search by tags or component types.'**
  String get youCanBrowseTheExploreBuildsSectionToSee;

  /// No description provided for @absolutelyYouCanCreateAndSaveAsManyBuilds.
  ///
  /// In en, this message translates to:
  /// **'Absolutely! You can create and save as many builds as you want. Each build is saved to your profile, and you can access, edit, or delete them at any time from your profile page.'**
  String get absolutelyYouCanCreateAndSaveAsManyBuilds;

  /// No description provided for @whatIfINeedHelpChoosingComponents.
  ///
  /// In en, this message translates to:
  /// **'What if I need help choosing components?'**
  String get whatIfINeedHelpChoosingComponents;

  /// No description provided for @kazabuildOffersSeveralResourcesToHelpYouUseOur.
  ///
  /// In en, this message translates to:
  /// **'KazaBuild offers several resources to help you: use our Quiz feature to get personalized recommendations based on your needs, browse our Guides section for detailed information, or participate in the Forums to ask questions and get advice from the community.'**
  String get kazabuildOffersSeveralResourcesToHelpYouUseOur;

  /// No description provided for @howDoIUpdateOrDeleteABuild.
  ///
  /// In en, this message translates to:
  /// **'How do I update or delete a build?'**
  String get howDoIUpdateOrDeleteABuild;

  /// No description provided for @youCanManageYourBuildsFromYourProfilePage.
  ///
  /// In en, this message translates to:
  /// **'You can manage your builds from your profile page. Click on any of your saved builds to view details, make changes, or delete it. Published builds can be edited or unpublished at any time.'**
  String get youCanManageYourBuildsFromYourProfilePage;

  /// No description provided for @suggestion.
  ///
  /// In en, this message translates to:
  /// **'Suggestion'**
  String get suggestion;

  /// No description provided for @bugReport.
  ///
  /// In en, this message translates to:
  /// **'Bug Report'**
  String get bugReport;

  /// No description provided for @weValueYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'We Value Your Feedback'**
  String get weValueYourFeedback;

  /// No description provided for @helpUsImproveKazaBuildBySharingYourThoughts.
  ///
  /// In en, this message translates to:
  /// **'Help us improve Kaza Build by sharing your thoughts.'**
  String get helpUsImproveKazaBuildBySharingYourThoughts;

  /// No description provided for @whatKindOfFeedbackIsThis.
  ///
  /// In en, this message translates to:
  /// **'What kind of feedback is this?'**
  String get whatKindOfFeedbackIsThis;

  /// No description provided for @enterYourFullNameOrUsername.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name or username'**
  String get enterYourFullNameOrUsername;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @wellUseThisToRespondToYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'We\'ll use this to respond to your feedback'**
  String get wellUseThisToRespondToYourFeedback;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @briefSummaryOfYourFeedbackEGBugReport.
  ///
  /// In en, this message translates to:
  /// **'Brief summary of your feedback (e.g., \"Bug Report\", \"Feature Request\")'**
  String get briefSummaryOfYourFeedbackEGBugReport;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @provideDetailedInformationAboutYourFeedbackSuggestionsOrIssues.
  ///
  /// In en, this message translates to:
  /// **'Provide detailed information about your feedback, suggestions, or issues'**
  String get provideDetailedInformationAboutYourFeedbackSuggestionsOrIssues;

  /// No description provided for @rateYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Rate your experience'**
  String get rateYourExperience;

  /// No description provided for @requiredText.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredText;

  /// No description provided for @pleaseGiveARating.
  ///
  /// In en, this message translates to:
  /// **'Please give a rating!'**
  String get pleaseGiveARating;

  /// No description provided for @pleaseLoginFirst.
  ///
  /// In en, this message translates to:
  /// **'Please login first.'**
  String get pleaseLoginFirst;

  /// No description provided for @successfullySent.
  ///
  /// In en, this message translates to:
  /// **'Successfully Sent'**
  String get successfullySent;

  /// No description provided for @yourFeedbackHasBeenSuccessfullySentThankYou.
  ///
  /// In en, this message translates to:
  /// **'Your feedback has been successfully sent.\nThank you!'**
  String get yourFeedbackHasBeenSuccessfullySentThankYou;

  /// No description provided for @submitFeedback.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT FEEDBACK'**
  String get submitFeedback;

  /// No description provided for @failedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get failedToLoad;

  /// No description provided for @failedToLoadImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get failedToLoadImage;

  /// No description provided for @failedToUploadImages.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload images: {error}'**
  String failedToUploadImages(Object error);

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'📷 Image'**
  String get image;

  /// No description provided for @deleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete Message'**
  String get deleteMessage;

  /// No description provided for @areYouSureYouWantToDeleteThisMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this message? This action cannot be undone.'**
  String get areYouSureYouWantToDeleteThisMessage;

  /// No description provided for @messageDeletedSuccessfully2.
  ///
  /// In en, this message translates to:
  /// **'Message deleted successfully'**
  String get messageDeletedSuccessfully2;

  /// No description provided for @editMessage.
  ///
  /// In en, this message translates to:
  /// **'Edit Message'**
  String get editMessage;

  /// No description provided for @enterMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter message...'**
  String get enterMessage;

  /// No description provided for @messageUpdatedSuccessfully2.
  ///
  /// In en, this message translates to:
  /// **'Message updated successfully'**
  String get messageUpdatedSuccessfully2;

  /// No description provided for @pleaseLogInToViewMessages.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view messages'**
  String get pleaseLogInToViewMessages;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @areYouSureYouWantToDeleteThisMessage2.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this message?'**
  String get areYouSureYouWantToDeleteThisMessage2;

  /// No description provided for @typeAMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeAMessage;

  /// No description provided for @goToLogin.
  ///
  /// In en, this message translates to:
  /// **'Go to Login'**
  String get goToLogin;

  /// No description provided for @newMessage.
  ///
  /// In en, this message translates to:
  /// **'New Message'**
  String get newMessage;

  /// No description provided for @startAConversationByMessagingAnotherUser.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation by messaging another user'**
  String get startAConversationByMessagingAnotherUser;

  /// No description provided for @noMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get noMessages;

  /// No description provided for @loadingUser.
  ///
  /// In en, this message translates to:
  /// **'Loading user...'**
  String get loadingUser;

  /// No description provided for @errorLoadingReceivedMessages.
  ///
  /// In en, this message translates to:
  /// **'Error loading received messages'**
  String get errorLoadingReceivedMessages;

  /// No description provided for @errorLoadingSentMessages.
  ///
  /// In en, this message translates to:
  /// **'Error loading sent messages'**
  String get errorLoadingSentMessages;

  /// No description provided for @errorLoadingUsers.
  ///
  /// In en, this message translates to:
  /// **'Error loading users'**
  String get errorLoadingUsers;

  /// No description provided for @noUsersMatchYourSearch.
  ///
  /// In en, this message translates to:
  /// **'No users match your search'**
  String get noUsersMatchYourSearch;

  /// No description provided for @previousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get previousPage;

  /// No description provided for @nextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get nextPage;

  /// No description provided for @pleaseLogInToViewYourNotifications.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view your notifications.'**
  String get pleaseLogInToViewYourNotifications;

  /// No description provided for @errorLoadingNotifications.
  ///
  /// In en, this message translates to:
  /// **'Error loading notifications: {error}'**
  String errorLoadingNotifications(Object error);

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noNotificationsMatchYourSearch.
  ///
  /// In en, this message translates to:
  /// **'No notifications match your search'**
  String get noNotificationsMatchYourSearch;

  /// No description provided for @markAsUnread.
  ///
  /// In en, this message translates to:
  /// **'Mark as unread'**
  String get markAsUnread;

  /// No description provided for @markAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsRead;

  /// No description provided for @deleteNotification.
  ///
  /// In en, this message translates to:
  /// **'Delete Notification'**
  String get deleteNotification;

  /// No description provided for @areYouSureYouWantToDeleteThisNotification.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this notification?'**
  String get areYouSureYouWantToDeleteThisNotification;

  /// No description provided for @notificationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Notification deleted'**
  String get notificationDeleted;

  /// No description provided for @offer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get offer;

  /// No description provided for @errorLoadingFilters.
  ///
  /// In en, this message translates to:
  /// **'Error loading filters'**
  String get errorLoadingFilters;

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter {label}...'**
  String enter(Object label);

  /// No description provided for @noOptionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No options available'**
  String get noOptionsAvailable;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selected(Object count);

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search {label}...'**
  String search(Object label);

  /// No description provided for @cpuSpecifications.
  ///
  /// In en, this message translates to:
  /// **'CPU Specifications'**
  String get cpuSpecifications;

  /// No description provided for @gpuSpecifications.
  ///
  /// In en, this message translates to:
  /// **'GPU Specifications'**
  String get gpuSpecifications;

  /// No description provided for @motherboardSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Motherboard Specifications'**
  String get motherboardSpecifications;

  /// No description provided for @ramSpecifications.
  ///
  /// In en, this message translates to:
  /// **'RAM Specifications'**
  String get ramSpecifications;

  /// No description provided for @memorySpecifications.
  ///
  /// In en, this message translates to:
  /// **'Memory Specifications'**
  String get memorySpecifications;

  /// No description provided for @storageSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Storage Specifications'**
  String get storageSpecifications;

  /// No description provided for @powerSupplySpecifications.
  ///
  /// In en, this message translates to:
  /// **'Power Supply Specifications'**
  String get powerSupplySpecifications;

  /// No description provided for @coolerSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Cooler Specifications'**
  String get coolerSpecifications;

  /// No description provided for @caseFanSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Case Fan Specifications'**
  String get caseFanSpecifications;

  /// No description provided for @caseSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Case Specifications'**
  String get caseSpecifications;

  /// No description provided for @monitorSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Monitor Specifications'**
  String get monitorSpecifications;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @air.
  ///
  /// In en, this message translates to:
  /// **'Air'**
  String get air;

  /// No description provided for @componentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Component not found'**
  String get componentNotFound;

  /// No description provided for @failedToLoadComponents.
  ///
  /// In en, this message translates to:
  /// **'Failed to load components'**
  String get failedToLoadComponents;

  /// No description provided for @parts4.
  ///
  /// In en, this message translates to:
  /// **'Parts:'**
  String get parts4;

  /// No description provided for @totalPrice2.
  ///
  /// In en, this message translates to:
  /// **'Total Price:'**
  String get totalPrice2;

  /// No description provided for @estWattage.
  ///
  /// In en, this message translates to:
  /// **'Est. Wattage:'**
  String get estWattage;

  /// No description provided for @noProductsMatchYourCriteria.
  ///
  /// In en, this message translates to:
  /// **'No products match your criteria.'**
  String get noProductsMatchYourCriteria;

  /// No description provided for @desktopProcessor.
  ///
  /// In en, this message translates to:
  /// **'Desktop Processor'**
  String get desktopProcessor;

  /// No description provided for @graphicsCard.
  ///
  /// In en, this message translates to:
  /// **'Graphics Card'**
  String get graphicsCard;

  /// No description provided for @cpuCooler.
  ///
  /// In en, this message translates to:
  /// **'CPU Cooler'**
  String get cpuCooler;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @notLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Not logged in.'**
  String get notLoggedIn;

  /// No description provided for @errorLoadingProfile.
  ///
  /// In en, this message translates to:
  /// **'Error loading profile: {error}'**
  String errorLoadingProfile(Object error);

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get userNotFound;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @editUser.
  ///
  /// In en, this message translates to:
  /// **'Edit User'**
  String get editUser;

  /// No description provided for @couldNotLoadBuilds.
  ///
  /// In en, this message translates to:
  /// **'Could not load builds'**
  String get couldNotLoadBuilds;

  /// No description provided for @myForumPosts.
  ///
  /// In en, this message translates to:
  /// **'My Forum Posts'**
  String get myForumPosts;

  /// No description provided for @forumPosts.
  ///
  /// In en, this message translates to:
  /// **'Forum Posts'**
  String get forumPosts;

  /// No description provided for @couldNotLoadForumPosts.
  ///
  /// In en, this message translates to:
  /// **'Could not load forum posts'**
  String get couldNotLoadForumPosts;

  /// No description provided for @noForumPostsYet.
  ///
  /// In en, this message translates to:
  /// **'No forum posts yet'**
  String get noForumPostsYet;

  /// No description provided for @startADiscussionInTheForum.
  ///
  /// In en, this message translates to:
  /// **'Start a discussion in the forum!'**
  String get startADiscussionInTheForum;

  /// No description provided for @thisUserHasntPostedInTheForumYet.
  ///
  /// In en, this message translates to:
  /// **'This user hasn\'t posted in the forum yet.'**
  String get thisUserHasntPostedInTheForumYet;

  /// No description provided for @goToForum.
  ///
  /// In en, this message translates to:
  /// **'Go to Forum'**
  String get goToForum;

  /// No description provided for @noBuildsYet.
  ///
  /// In en, this message translates to:
  /// **'No builds yet'**
  String get noBuildsYet;

  /// No description provided for @createYourFirstPcBuildToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Create your first PC build to get started!'**
  String get createYourFirstPcBuildToGetStarted;

  /// No description provided for @createYourFirstBuild.
  ///
  /// In en, this message translates to:
  /// **'Create Your First Build'**
  String get createYourFirstBuild;

  /// No description provided for @unfollowedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Unfollowed successfully'**
  String get unfollowedSuccessfully;

  /// No description provided for @errorFollowRelationshipNotFound.
  ///
  /// In en, this message translates to:
  /// **'Error: Follow relationship not found'**
  String get errorFollowRelationshipNotFound;

  /// No description provided for @followedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Followed successfully'**
  String get followedSuccessfully;

  /// No description provided for @unfollow.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unfollow;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @areYouSureYouWantToDeleteThisBuild.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this build? This action cannot be undone.'**
  String get areYouSureYouWantToDeleteThisBuild;

  /// No description provided for @errorDeletingBuild.
  ///
  /// In en, this message translates to:
  /// **'Error deleting build: {error}'**
  String errorDeletingBuild(Object error);

  /// No description provided for @editForumPost.
  ///
  /// In en, this message translates to:
  /// **'Edit Forum Post'**
  String get editForumPost;

  /// No description provided for @deleteForumPost.
  ///
  /// In en, this message translates to:
  /// **'Delete Forum Post'**
  String get deleteForumPost;

  /// No description provided for @areYouSureYouWantToDeleteThisForum.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this forum post? This action cannot be undone.'**
  String get areYouSureYouWantToDeleteThisForum;

  /// No description provided for @forumPostDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Forum post deleted successfully'**
  String get forumPostDeletedSuccessfully;

  /// No description provided for @errorDeletingForumPost.
  ///
  /// In en, this message translates to:
  /// **'Error deleting forum post: {error}'**
  String errorDeletingForumPost(Object error);

  /// No description provided for @errorLoadingCurrentUser.
  ///
  /// In en, this message translates to:
  /// **'Error loading current user: {error}'**
  String errorLoadingCurrentUser(Object error);

  /// No description provided for @youDoNotHavePermissionToEditThisUser.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to edit this user'**
  String get youDoNotHavePermissionToEditThisUser;

  /// No description provided for @errorLoadingUser.
  ///
  /// In en, this message translates to:
  /// **'Error loading user: {error}'**
  String errorLoadingUser(Object error);

  /// No description provided for @userNotFound2.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound2;

  /// No description provided for @editUserProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit User Profile'**
  String get editUserProfile;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @editing.
  ///
  /// In en, this message translates to:
  /// **'Editing: {displayName} (@{username})'**
  String editing(Object displayName, Object username);

  /// No description provided for @roleManagement.
  ///
  /// In en, this message translates to:
  /// **'Role Management'**
  String get roleManagement;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @moderator.
  ///
  /// In en, this message translates to:
  /// **'Moderator'**
  String get moderator;

  /// No description provided for @administrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get administrator;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @assignUserRole.
  ///
  /// In en, this message translates to:
  /// **'Assign User Role'**
  String get assignUserRole;

  /// No description provided for @assigningRoleTo.
  ///
  /// In en, this message translates to:
  /// **'Assigning role to: {displayName} (@{username})'**
  String assigningRoleTo(Object displayName, Object username);

  /// No description provided for @banExpirationDateOptional.
  ///
  /// In en, this message translates to:
  /// **'Ban Expiration Date (Optional)'**
  String get banExpirationDateOptional;

  /// No description provided for @leaveEmptyForPermanentBan.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for permanent ban'**
  String get leaveEmptyForPermanentBan;

  /// No description provided for @selectExpirationDate.
  ///
  /// In en, this message translates to:
  /// **'Select expiration date'**
  String get selectExpirationDate;

  /// No description provided for @clearExpirationPermanentBan.
  ///
  /// In en, this message translates to:
  /// **'Clear expiration (permanent ban)'**
  String get clearExpirationPermanentBan;

  /// No description provided for @followersOnly.
  ///
  /// In en, this message translates to:
  /// **'Followers Only'**
  String get followersOnly;

  /// No description provided for @whoCanViewYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Who can view your profile?'**
  String get whoCanViewYourProfile;

  /// No description provided for @everyoneCanViewYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Everyone can view your profile'**
  String get everyoneCanViewYourProfile;

  /// No description provided for @onlyStaffCanViewYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Only staff can view your profile'**
  String get onlyStaffCanViewYourProfile;

  /// No description provided for @onlyUsersYouFollowCanViewYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Only users you follow can view your profile'**
  String get onlyUsersYouFollowCanViewYourProfile;

  /// No description provided for @enter2.
  ///
  /// In en, this message translates to:
  /// **'Enter {title}'**
  String enter2(Object title);

  /// No description provided for @errorPickingImage.
  ///
  /// In en, this message translates to:
  /// **'Error picking image: {error}'**
  String errorPickingImage(Object error);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @unableToLoadComponentsForThisBuild.
  ///
  /// In en, this message translates to:
  /// **'Unable to load components for this build.'**
  String get unableToLoadComponentsForThisBuild;

  /// No description provided for @failedToOpenBuild.
  ///
  /// In en, this message translates to:
  /// **'Failed to open build: {error}'**
  String failedToOpenBuild(Object error);

  /// No description provided for @allComponents.
  ///
  /// In en, this message translates to:
  /// **'All components'**
  String get allComponents;

  /// No description provided for @backendServerIsNotRespondingPleaseCheckIfThe.
  ///
  /// In en, this message translates to:
  /// **'Backend server is not responding. Please check if the server is running on localhost.'**
  String get backendServerIsNotRespondingPleaseCheckIfThe;

  /// No description provided for @backendServerIsTakingTooLongToRespondPlease.
  ///
  /// In en, this message translates to:
  /// **'Backend server is taking too long to respond. Please check if the server is running and accessible.'**
  String get backendServerIsTakingTooLongToRespondPlease;

  /// No description provided for @verifyTheBackendServerIsRunning.
  ///
  /// In en, this message translates to:
  /// **'Verify the backend server is running'**
  String get verifyTheBackendServerIsRunning;

  /// No description provided for @checkIfTheServerPortIsCorrect.
  ///
  /// In en, this message translates to:
  /// **'Check if the server port is correct'**
  String get checkIfTheServerPortIsCorrect;

  /// No description provided for @tryRestartingTheBackendServer.
  ///
  /// In en, this message translates to:
  /// **'Try restarting the backend server'**
  String get tryRestartingTheBackendServer;

  /// No description provided for @requestWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request was cancelled.'**
  String get requestWasCancelled;

  /// No description provided for @ensureTheBackendServerIsRunning.
  ///
  /// In en, this message translates to:
  /// **'Ensure the backend server is running'**
  String get ensureTheBackendServerIsRunning;

  /// No description provided for @checkTheApiUrlConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Check the API URL configuration'**
  String get checkTheApiUrlConfiguration;

  /// No description provided for @verifyTheServerIsAccessible.
  ///
  /// In en, this message translates to:
  /// **'Verify the server is accessible'**
  String get verifyTheServerIsAccessible;

  /// No description provided for @securityCertificateErrorPleaseContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Security certificate error. Please contact support.'**
  String get securityCertificateErrorPleaseContactSupport;

  /// No description provided for @anUnexpectedErrorOccurredPleaseTryAgainLater.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again later.'**
  String get anUnexpectedErrorOccurredPleaseTryAgainLater;

  /// No description provided for @yourAccountIsNotVerifiedPleaseCheckYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Your account is not verified. Please check your email for the verification link.'**
  String get yourAccountIsNotVerifiedPleaseCheckYourEmail;

  /// No description provided for @checkYourEmailInbox.
  ///
  /// In en, this message translates to:
  /// **'Check your email inbox'**
  String get checkYourEmailInbox;

  /// No description provided for @checkSpamFolder.
  ///
  /// In en, this message translates to:
  /// **'Check spam folder'**
  String get checkSpamFolder;

  /// No description provided for @requestANewVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Request a new verification email'**
  String get requestANewVerificationEmail;

  /// No description provided for @thisEmailIsAlreadyRegisteredPleaseUseADifferent.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered. Please use a different email or try logging in.'**
  String get thisEmailIsAlreadyRegisteredPleaseUseADifferent;

  /// No description provided for @thisUsernameIsAlreadyTakenPleaseChooseADifferent.
  ///
  /// In en, this message translates to:
  /// **'This username is already taken. Please choose a different username.'**
  String get thisUsernameIsAlreadyTakenPleaseChooseADifferent;

  /// No description provided for @yourSessionHasExpiredPleaseLogInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again.'**
  String get yourSessionHasExpiredPleaseLogInAgain;

  /// No description provided for @tooManyRequestsPleaseWaitSecondsBeforeTryingAgain.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait {retryAfter} seconds before trying again.'**
  String tooManyRequestsPleaseWaitSecondsBeforeTryingAgain(Object retryAfter);

  /// No description provided for @tooManyRequestsPleaseWaitAMomentAndTry.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment and try again.'**
  String get tooManyRequestsPleaseWaitAMomentAndTry;

  /// No description provided for @validationErrorPleaseCheckYourInput.
  ///
  /// In en, this message translates to:
  /// **'Validation error. Please check your input.'**
  String get validationErrorPleaseCheckYourInput;

  /// No description provided for @checkAllRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Check all required fields'**
  String get checkAllRequiredFields;

  /// No description provided for @verifyInputFormat.
  ///
  /// In en, this message translates to:
  /// **'Verify input format'**
  String get verifyInputFormat;

  /// No description provided for @invalidRequestPleaseCheckYourInputAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Invalid request. Please check your input and try again.'**
  String get invalidRequestPleaseCheckYourInputAndTryAgain;

  /// No description provided for @invalidCredentialsPleaseCheckYourEmailUsernameAndPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials. Please check your email/username and password.'**
  String get invalidCredentialsPleaseCheckYourEmailUsernameAndPassword;

  /// No description provided for @checkYourEmailUsername.
  ///
  /// In en, this message translates to:
  /// **'Check your email/username'**
  String get checkYourEmailUsername;

  /// No description provided for @verifyYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Verify your password'**
  String get verifyYourPassword;

  /// No description provided for @tryResettingYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Try resetting your password'**
  String get tryResettingYourPassword;

  /// No description provided for @youDoNotHavePermissionToPerformThisAction.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to perform this action.'**
  String get youDoNotHavePermissionToPerformThisAction;

  /// No description provided for @theRequestedResourceWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested resource was not found.'**
  String get theRequestedResourceWasNotFound;

  /// No description provided for @thisInformationIsAlreadyInUsePleaseTryDifferent.
  ///
  /// In en, this message translates to:
  /// **'This information is already in use. Please try different values.'**
  String get thisInformationIsAlreadyInUsePleaseTryDifferent;

  /// No description provided for @backendServerErrorPleaseCheckTheServerLogsAnd.
  ///
  /// In en, this message translates to:
  /// **'Backend server error. Please check the server logs and ensure all services are running correctly.'**
  String get backendServerErrorPleaseCheckTheServerLogsAnd;

  /// No description provided for @checkBackendServerLogs.
  ///
  /// In en, this message translates to:
  /// **'Check backend server logs'**
  String get checkBackendServerLogs;

  /// No description provided for @verifyDatabaseConnection.
  ///
  /// In en, this message translates to:
  /// **'Verify database connection'**
  String get verifyDatabaseConnection;

  /// No description provided for @restartTheBackendServer.
  ///
  /// In en, this message translates to:
  /// **'Restart the backend server'**
  String get restartTheBackendServer;

  /// No description provided for @anErrorOccurredPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get anErrorOccurredPleaseTryAgain;

  /// No description provided for @anUnexpectedErrorOccurredPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get anUnexpectedErrorOccurredPleaseTryAgain;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions:'**
  String get suggestions;

  /// No description provided for @technicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical Details'**
  String get technicalDetails;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @criticalError.
  ///
  /// In en, this message translates to:
  /// **'Critical Error'**
  String get criticalError;

  /// No description provided for @errorDetails.
  ///
  /// In en, this message translates to:
  /// **'Error Details'**
  String get errorDetails;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @theInternalServersAreExperiencingIssuesPleaseTryTo.
  ///
  /// In en, this message translates to:
  /// **'The internal servers are experiencing issues. Please try to reconnect later.'**
  String get theInternalServersAreExperiencingIssuesPleaseTryTo;

  /// No description provided for @theRequestedItemCouldNotBeFound.
  ///
  /// In en, this message translates to:
  /// **'The requested item could not be found.'**
  String get theRequestedItemCouldNotBeFound;

  /// No description provided for @theServerEncounteredAnErrorPleaseTryAgainLater.
  ///
  /// In en, this message translates to:
  /// **'The server encountered an error. Please try again later.'**
  String get theServerEncounteredAnErrorPleaseTryAgainLater;

  /// No description provided for @theRequestWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get theRequestWasCancelled;

  /// No description provided for @pleaseCheckYourInputAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please check your input and try again.'**
  String get pleaseCheckYourInputAndTryAgain;

  /// No description provided for @emailIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailIsRequired;

  /// No description provided for @usernameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Username is required'**
  String get usernameIsRequired;

  /// No description provided for @usernameMustBeAtLeast8CharactersLong.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 8 characters long'**
  String get usernameMustBeAtLeast8CharactersLong;

  /// No description provided for @usernameCannotBeLongerThan50Characters.
  ///
  /// In en, this message translates to:
  /// **'Username cannot be longer than 50 characters'**
  String get usernameCannotBeLongerThan50Characters;

  /// No description provided for @displayNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Display name is required'**
  String get displayNameIsRequired;

  /// No description provided for @displayNameMustBeAtLeast8CharactersLong.
  ///
  /// In en, this message translates to:
  /// **'Display name must be at least 8 characters long'**
  String get displayNameMustBeAtLeast8CharactersLong;

  /// No description provided for @displayNameCannotBeLongerThan50Characters.
  ///
  /// In en, this message translates to:
  /// **'Display name cannot be longer than 50 characters'**
  String get displayNameCannotBeLongerThan50Characters;

  /// No description provided for @passwordMustBeAtLeast8CharactersLong.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get passwordMustBeAtLeast8CharactersLong;

  /// No description provided for @pleaseEnterAValidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get pleaseEnterAValidPhoneNumber;

  /// No description provided for @descriptionCannotBeLongerThan1000Characters.
  ///
  /// In en, this message translates to:
  /// **'Description cannot be longer than 1000 characters'**
  String get descriptionCannotBeLongerThan1000Characters;

  /// No description provided for @isRequired.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is required'**
  String isRequired(Object fieldName);

  /// No description provided for @mustBeAtLeastCharactersLong.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} must be at least {min} characters long'**
  String mustBeAtLeastCharactersLong(Object fieldName, Object min);

  /// No description provided for @cannotBeLongerThanCharacters.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} cannot be longer than {max} characters'**
  String cannotBeLongerThanCharacters(Object fieldName, Object max);

  /// No description provided for @pleaseConfirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseConfirmYourPassword;

  /// No description provided for @reloading.
  ///
  /// In en, this message translates to:
  /// **'Reloading...'**
  String get reloading;

  /// No description provided for @uploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed: {error}'**
  String uploadFailed(Object error);

  /// No description provided for @clickToRetry.
  ///
  /// In en, this message translates to:
  /// **'Click to retry'**
  String get clickToRetry;

  /// No description provided for @noBuildsToDisplay.
  ///
  /// In en, this message translates to:
  /// **'No builds to display.'**
  String get noBuildsToDisplay;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'FEATURED'**
  String get featured;

  /// No description provided for @popular2.
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get popular2;

  /// No description provided for @viewBuild.
  ///
  /// In en, this message translates to:
  /// **'View Build'**
  String get viewBuild;

  /// No description provided for @nA.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get nA;

  /// No description provided for @statusPublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get statusPublished;

  /// No description provided for @statusOfficial.
  ///
  /// In en, this message translates to:
  /// **'Official'**
  String get statusOfficial;

  /// No description provided for @statusGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get statusGenerated;

  /// No description provided for @roleSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get roleSystem;

  /// No description provided for @imagesSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} image} other{{count} images}} selected'**
  String imagesSelected(num count);

  /// No description provided for @showingBuilds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Showing {count} build} other{Showing {count} builds}}'**
  String showingBuilds(num count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} day ago} other{{count} days ago}}'**
  String daysAgo(num count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} hour ago} other{{count} hours ago}}'**
  String hoursAgo(num count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} minute ago} other{{count} minutes ago}}'**
  String minutesAgo(num count);

  /// No description provided for @weeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} week ago} other{{count} weeks ago}}'**
  String weeksAgo(num count);

  /// No description provided for @monthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} month ago} other{{count} months ago}}'**
  String monthsAgo(num count);

  /// No description provided for @moreCount.
  ///
  /// In en, this message translates to:
  /// **'+ {count} more'**
  String moreCount(Object count);

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pageOf(Object page, Object total);

  /// No description provided for @componentDataSource.
  ///
  /// In en, this message translates to:
  /// **'Component data is sourced from buildcores open db (e.g., component schema at {url}).'**
  String componentDataSource(Object url);

  /// No description provided for @searchGraphicsCards.
  ///
  /// In en, this message translates to:
  /// **'Search graphics cards...'**
  String get searchGraphicsCards;

  /// No description provided for @searchMotherboards.
  ///
  /// In en, this message translates to:
  /// **'Search motherboards...'**
  String get searchMotherboards;

  /// No description provided for @searchMemory.
  ///
  /// In en, this message translates to:
  /// **'Search memory...'**
  String get searchMemory;

  /// No description provided for @searchStorage.
  ///
  /// In en, this message translates to:
  /// **'Search storage...'**
  String get searchStorage;

  /// No description provided for @searchPowerSupplies.
  ///
  /// In en, this message translates to:
  /// **'Search power supplies...'**
  String get searchPowerSupplies;

  /// No description provided for @searchCoolers.
  ///
  /// In en, this message translates to:
  /// **'Search coolers...'**
  String get searchCoolers;

  /// No description provided for @searchCaseFans.
  ///
  /// In en, this message translates to:
  /// **'Search case fans...'**
  String get searchCaseFans;

  /// No description provided for @searchCases.
  ///
  /// In en, this message translates to:
  /// **'Search cases...'**
  String get searchCases;

  /// No description provided for @searchMonitors.
  ///
  /// In en, this message translates to:
  /// **'Search monitors...'**
  String get searchMonitors;

  /// No description provided for @resetTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired reset token. Please request a new password reset link.'**
  String get resetTokenInvalid;

  /// No description provided for @resetLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This reset link has expired. Please request a new password reset link.'**
  String get resetLinkExpired;

  /// No description provided for @resetPasswordError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while resetting your password. Please try again.'**
  String get resetPasswordError;

  /// No description provided for @confirmationTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired confirmation token. Please request a new confirmation email.'**
  String get confirmationTokenInvalid;

  /// No description provided for @confirmationLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This confirmation link has expired. Please request a new confirmation email.'**
  String get confirmationLinkExpired;

  /// No description provided for @mustBeLoggedInToSaveBuild.
  ///
  /// In en, this message translates to:
  /// **'You must be logged in to save a build.'**
  String get mustBeLoggedInToSaveBuild;

  /// No description provided for @mustBeLoggedInToComment.
  ///
  /// In en, this message translates to:
  /// **'You must be logged in to post a comment'**
  String get mustBeLoggedInToComment;

  /// No description provided for @commentCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Comment text cannot be empty'**
  String get commentCannotBeEmpty;

  /// No description provided for @userNotLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'User not logged in'**
  String get userNotLoggedIn;

  /// No description provided for @accountNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Account not verified'**
  String get accountNotVerified;

  /// No description provided for @accountBanned.
  ///
  /// In en, this message translates to:
  /// **'Account banned.'**
  String get accountBanned;

  /// No description provided for @loginAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Login already in use'**
  String get loginAlreadyInUse;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Email already in use'**
  String get emailAlreadyInUse;

  /// No description provided for @oldPasswordIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Old password incorrect!'**
  String get oldPasswordIncorrect;

  /// No description provided for @userRegisteredConfirmEmail.
  ///
  /// In en, this message translates to:
  /// **'User registered! Please confirm via email.'**
  String get userRegisteredConfirmEmail;

  /// No description provided for @passwordResetInstructionsSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset instructions sent!'**
  String get passwordResetInstructionsSent;

  /// No description provided for @forumEntryPosted.
  ///
  /// In en, this message translates to:
  /// **'New Forum Entry Posted successfully!'**
  String get forumEntryPosted;

  /// No description provided for @forumPostUpdated.
  ///
  /// In en, this message translates to:
  /// **'Forum Post updated successfully!'**
  String get forumPostUpdated;

  /// No description provided for @commentPosted.
  ///
  /// In en, this message translates to:
  /// **'Comment posted successfully!'**
  String get commentPosted;

  /// No description provided for @commentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Comment updated successfully!'**
  String get commentUpdated;

  /// No description provided for @imageLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Image allocation limit reached! You can only add up to 5 images.'**
  String get imageLimitReached;

  /// No description provided for @cores2.
  ///
  /// In en, this message translates to:
  /// **'Cores'**
  String get cores2;

  /// No description provided for @coresThreads.
  ///
  /// In en, this message translates to:
  /// **'Cores/Threads'**
  String get coresThreads;

  /// No description provided for @baseBoost.
  ///
  /// In en, this message translates to:
  /// **'Base/Boost'**
  String get baseBoost;

  /// No description provided for @microarch.
  ///
  /// In en, this message translates to:
  /// **'MicroArch'**
  String get microarch;

  /// No description provided for @arch.
  ///
  /// In en, this message translates to:
  /// **'Arch'**
  String get arch;

  /// No description provided for @graphics.
  ///
  /// In en, this message translates to:
  /// **'Graphics'**
  String get graphics;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @maxGpu.
  ///
  /// In en, this message translates to:
  /// **'Max GPU'**
  String get maxGpu;

  /// No description provided for @maxCooler.
  ///
  /// In en, this message translates to:
  /// **'Max Cooler'**
  String get maxCooler;

  /// No description provided for @radiator.
  ///
  /// In en, this message translates to:
  /// **'Radiator'**
  String get radiator;

  /// No description provided for @fanQty.
  ///
  /// In en, this message translates to:
  /// **'Fan Qty'**
  String get fanQty;

  /// No description provided for @airflow.
  ///
  /// In en, this message translates to:
  /// **'Airflow'**
  String get airflow;

  /// No description provided for @noise.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get noise;

  /// No description provided for @led.
  ///
  /// In en, this message translates to:
  /// **'LED'**
  String get led;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @panel.
  ///
  /// In en, this message translates to:
  /// **'Panel'**
  String get panel;

  /// No description provided for @sync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sync;

  /// No description provided for @generalInformation.
  ///
  /// In en, this message translates to:
  /// **'General Information'**
  String get generalInformation;

  /// No description provided for @performance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performance;

  /// No description provided for @connectivity.
  ///
  /// In en, this message translates to:
  /// **'Connectivity'**
  String get connectivity;

  /// No description provided for @headersConnectors.
  ///
  /// In en, this message translates to:
  /// **'Headers & Connectors'**
  String get headersConnectors;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @dimensions.
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get dimensions;

  /// No description provided for @display.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get display;

  /// No description provided for @compatibilitySection.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get compatibilitySection;

  /// No description provided for @socketType.
  ///
  /// In en, this message translates to:
  /// **'Socket Type'**
  String get socketType;

  /// No description provided for @performanceCores.
  ///
  /// In en, this message translates to:
  /// **'Performance Cores'**
  String get performanceCores;

  /// No description provided for @efficiencyCores.
  ///
  /// In en, this message translates to:
  /// **'Efficiency Cores'**
  String get efficiencyCores;

  /// No description provided for @totalThreads.
  ///
  /// In en, this message translates to:
  /// **'Total Threads'**
  String get totalThreads;

  /// No description provided for @baseClockPCores.
  ///
  /// In en, this message translates to:
  /// **'Base Clock (P-cores)'**
  String get baseClockPCores;

  /// No description provided for @boostClockPCores.
  ///
  /// In en, this message translates to:
  /// **'Boost Clock (P-cores)'**
  String get boostClockPCores;

  /// No description provided for @baseClockECores.
  ///
  /// In en, this message translates to:
  /// **'Base Clock (E-cores)'**
  String get baseClockECores;

  /// No description provided for @boostClockECores.
  ///
  /// In en, this message translates to:
  /// **'Boost Clock (E-cores)'**
  String get boostClockECores;

  /// No description provided for @sata6GbSPorts.
  ///
  /// In en, this message translates to:
  /// **'SATA 6 Gb/s Ports'**
  String get sata6GbSPorts;

  /// No description provided for @sata3GbSPorts.
  ///
  /// In en, this message translates to:
  /// **'SATA 3 Gb/s Ports'**
  String get sata3GbSPorts;

  /// No description provided for @wirelessStandard.
  ///
  /// In en, this message translates to:
  /// **'Wireless Standard'**
  String get wirelessStandard;

  /// No description provided for @mainPowerConnector.
  ///
  /// In en, this message translates to:
  /// **'Main Power Connector'**
  String get mainPowerConnector;

  /// No description provided for @optionalCpuFanHeaders.
  ///
  /// In en, this message translates to:
  /// **'Optional CPU Fan Headers'**
  String get optionalCpuFanHeaders;

  /// No description provided for @temperatureSensorHeaders.
  ///
  /// In en, this message translates to:
  /// **'Temperature Sensor Headers'**
  String get temperatureSensorHeaders;

  /// No description provided for @thunderboltHeaders.
  ///
  /// In en, this message translates to:
  /// **'Thunderbolt Headers'**
  String get thunderboltHeaders;

  /// No description provided for @comPortHeaders.
  ///
  /// In en, this message translates to:
  /// **'COM Port Headers'**
  String get comPortHeaders;

  /// No description provided for @powerButtonHeader.
  ///
  /// In en, this message translates to:
  /// **'Power Button Header'**
  String get powerButtonHeader;

  /// No description provided for @resetButtonHeader.
  ///
  /// In en, this message translates to:
  /// **'Reset Button Header'**
  String get resetButtonHeader;

  /// No description provided for @powerLedHeader.
  ///
  /// In en, this message translates to:
  /// **'Power LED Header'**
  String get powerLedHeader;

  /// No description provided for @hddLedHeader.
  ///
  /// In en, this message translates to:
  /// **'HDD LED Header'**
  String get hddLedHeader;

  /// No description provided for @totalCapacity.
  ///
  /// In en, this message translates to:
  /// **'Total Capacity'**
  String get totalCapacity;

  /// No description provided for @moduleQuantity.
  ///
  /// In en, this message translates to:
  /// **'Module Quantity'**
  String get moduleQuantity;

  /// No description provided for @registeredType.
  ///
  /// In en, this message translates to:
  /// **'Registered Type'**
  String get registeredType;

  /// No description provided for @powerOutput.
  ///
  /// In en, this message translates to:
  /// **'Power Output'**
  String get powerOutput;

  /// No description provided for @efficiencyRating.
  ///
  /// In en, this message translates to:
  /// **'Efficiency Rating'**
  String get efficiencyRating;

  /// No description provided for @fanlessMode.
  ///
  /// In en, this message translates to:
  /// **'Fanless Mode'**
  String get fanlessMode;

  /// No description provided for @rearConnectingMbSupport.
  ///
  /// In en, this message translates to:
  /// **'Rear Connecting MB Support'**
  String get rearConnectingMbSupport;

  /// No description provided for @internal35Bays.
  ///
  /// In en, this message translates to:
  /// **'Internal 3.5\" Bays'**
  String get internal35Bays;

  /// No description provided for @internal25Bays.
  ///
  /// In en, this message translates to:
  /// **'Internal 2.5\" Bays'**
  String get internal25Bays;

  /// No description provided for @external35Bays.
  ///
  /// In en, this message translates to:
  /// **'External 3.5\" Bays'**
  String get external35Bays;

  /// No description provided for @external525Bays.
  ///
  /// In en, this message translates to:
  /// **'External 5.25\" Bays'**
  String get external525Bays;

  /// No description provided for @expansionSlots.
  ///
  /// In en, this message translates to:
  /// **'Expansion Slots'**
  String get expansionSlots;

  /// No description provided for @width.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width;

  /// No description provided for @depth.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get depth;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @maxCoolerHeight.
  ///
  /// In en, this message translates to:
  /// **'Max Cooler Height'**
  String get maxCoolerHeight;

  /// No description provided for @connectorType.
  ///
  /// In en, this message translates to:
  /// **'Connector Type'**
  String get connectorType;

  /// No description provided for @controllerType.
  ///
  /// In en, this message translates to:
  /// **'Controller Type'**
  String get controllerType;

  /// No description provided for @psuShrouded.
  ///
  /// In en, this message translates to:
  /// **'PSU Shrouded'**
  String get psuShrouded;

  /// No description provided for @psuIncluded.
  ///
  /// In en, this message translates to:
  /// **'PSU Included'**
  String get psuIncluded;

  /// No description provided for @driveType.
  ///
  /// In en, this message translates to:
  /// **'Drive Type'**
  String get driveType;

  /// No description provided for @horizontalResolution.
  ///
  /// In en, this message translates to:
  /// **'Horizontal Resolution'**
  String get horizontalResolution;

  /// No description provided for @verticalResolution.
  ///
  /// In en, this message translates to:
  /// **'Vertical Resolution'**
  String get verticalResolution;

  /// No description provided for @waterCooling.
  ///
  /// In en, this message translates to:
  /// **'Water Cooling'**
  String get waterCooling;

  /// No description provided for @guideCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} guide} other{{count} guides}}'**
  String guideCount(num count);

  /// No description provided for @answerCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} answer} other{{count} answers}}'**
  String answerCount(num count);

  /// No description provided for @slotCount.
  ///
  /// In en, this message translates to:
  /// **'{count} slots'**
  String slotCount(Object count);

  /// No description provided for @bitWidth.
  ///
  /// In en, this message translates to:
  /// **'{bits} bit'**
  String bitWidth(Object bits);

  /// No description provided for @nitsValue.
  ///
  /// In en, this message translates to:
  /// **'{value} nits'**
  String nitsValue(Object value);

  /// No description provided for @unitInch.
  ///
  /// In en, this message translates to:
  /// **'inch'**
  String get unitInch;

  /// No description provided for @unitYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get unitYear;

  /// No description provided for @missingConfirmationToken.
  ///
  /// In en, this message translates to:
  /// **'Invalid confirmation link. Token is missing. Please use the complete link from your email that includes the token.'**
  String get missingConfirmationToken;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(Object count);

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @homeQuizCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Find My PC Build'**
  String get homeQuizCardTitle;

  /// No description provided for @homeQuizCardBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended for Beginners'**
  String get homeQuizCardBadge;

  /// No description provided for @homeQuizCardDescription.
  ///
  /// In en, this message translates to:
  /// **'Answer 4 simple questions to get 3 ready-to-use PC builds tailored to your needs and budget.'**
  String get homeQuizCardDescription;

  /// No description provided for @homeQuizCardAction.
  ///
  /// In en, this message translates to:
  /// **'Start Guided Quiz'**
  String get homeQuizCardAction;

  /// No description provided for @homeBuilderCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Build From Scratch'**
  String get homeBuilderCardTitle;

  /// No description provided for @homeBuilderCardBadge.
  ///
  /// In en, this message translates to:
  /// **'Full Manual Control'**
  String get homeBuilderCardBadge;

  /// No description provided for @homeBuilderCardDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick every component manually with automatic compatibility checks and live price estimates.'**
  String get homeBuilderCardDescription;

  /// No description provided for @homeBuilderCardAction.
  ///
  /// In en, this message translates to:
  /// **'Open PC Builder'**
  String get homeBuilderCardAction;

  /// No description provided for @quizIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Find the Right PC for You!'**
  String get quizIntroTitle;

  /// No description provided for @quizIntroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Answer 4 quick questions in about 1 minute to receive 3 customized PC builds!'**
  String get quizIntroSubtitle;

  /// No description provided for @quizIntroStep1Title.
  ///
  /// In en, this message translates to:
  /// **'1. Tell us how the PC will be used'**
  String get quizIntroStep1Title;

  /// No description provided for @quizIntroStep1Desc.
  ///
  /// In en, this message translates to:
  /// **'Choose everyday tasks, gaming, creative work, or specialized apps.'**
  String get quizIntroStep1Desc;

  /// No description provided for @quizIntroStep2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Set priorities and budget'**
  String get quizIntroStep2Title;

  /// No description provided for @quizIntroStep2Desc.
  ///
  /// In en, this message translates to:
  /// **'Pick what matters most and choose a budget range in PLN.'**
  String get quizIntroStep2Desc;

  /// No description provided for @quizIntroStep3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Compare 3 tailored builds'**
  String get quizIntroStep3Title;

  /// No description provided for @quizIntroStep3Desc.
  ///
  /// In en, this message translates to:
  /// **'Review specially prepared explanations for each tier to see which one fits your needs.'**
  String get quizIntroStep3Desc;

  /// No description provided for @quizIntroForSomeoneElseTitle.
  ///
  /// In en, this message translates to:
  /// **'Building a PC for someone else?'**
  String get quizIntroForSomeoneElseTitle;

  /// No description provided for @quizIntroForSomeoneElseDesc.
  ///
  /// In en, this message translates to:
  /// **'Simply answer the questions as if you were the person who will use the computer!'**
  String get quizIntroForSomeoneElseDesc;

  /// No description provided for @quizIntroSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in required to generate builds'**
  String get quizIntroSignInTitle;

  /// No description provided for @quizIntroSignInDesc.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first so we can save your answers and generate 3 personalized PC builds.'**
  String get quizIntroSignInDesc;

  /// No description provided for @quizIntroStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start Questionnaire'**
  String get quizIntroStartButton;

  /// No description provided for @quizNoQuestions.
  ///
  /// In en, this message translates to:
  /// **'No questions available'**
  String get quizNoQuestions;

  /// No description provided for @quizErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading questions'**
  String get quizErrorLoading;

  /// No description provided for @quizStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String quizStepOf(Object current, Object total);

  /// No description provided for @quizSelectOneHint.
  ///
  /// In en, this message translates to:
  /// **'Choose one option'**
  String get quizSelectOneHint;

  /// No description provided for @quizSelectMultipleHint.
  ///
  /// In en, this message translates to:
  /// **'You can choose one or more options'**
  String get quizSelectMultipleHint;

  /// No description provided for @quizOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — choose any that matter, or skip to continue'**
  String get quizOptionalHint;

  /// No description provided for @quizBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get quizBack;

  /// No description provided for @quizSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get quizSkip;

  /// No description provided for @quizGenerateBuilds.
  ///
  /// In en, this message translates to:
  /// **'Generate Builds'**
  String get quizGenerateBuilds;

  /// No description provided for @quizSelectionRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Selection required'**
  String get quizSelectionRequiredTitle;

  /// No description provided for @quizSelectionRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please choose at least one answer to continue.'**
  String get quizSelectionRequiredMessage;

  /// No description provided for @quizOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get quizOk;

  /// No description provided for @quizGeneratingTitle.
  ///
  /// In en, this message translates to:
  /// **'Generating your 3 recommended builds...'**
  String get quizGeneratingTitle;

  /// No description provided for @quizGeneratingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We are matching compatible components in PLN based on your answers.'**
  String get quizGeneratingSubtitle;

  /// No description provided for @quizNoMatchingComponents.
  ///
  /// In en, this message translates to:
  /// **'We could not find components that match your answers. Please retake the quiz and adjust your choices.'**
  String get quizNoMatchingComponents;

  /// No description provided for @quizGenerationFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate builds. Please try again.'**
  String get quizGenerationFailed;

  /// No description provided for @quizTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get quizTryAgain;

  /// No description provided for @quizRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake Quiz'**
  String get quizRetake;

  /// No description provided for @quizQ01Usage.
  ///
  /// In en, this message translates to:
  /// **'What will you mainly use this PC for?'**
  String get quizQ01Usage;

  /// No description provided for @quizAUsageEverydayTitle.
  ///
  /// In en, this message translates to:
  /// **'Everyday Use & Study'**
  String get quizAUsageEverydayTitle;

  /// No description provided for @quizAUsageEverydayDesc.
  ///
  /// In en, this message translates to:
  /// **'Web browsing, movies, Office apps, and online classes.'**
  String get quizAUsageEverydayDesc;

  /// No description provided for @quizAUsageGamingTitle.
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get quizAUsageGamingTitle;

  /// No description provided for @quizAUsageGamingDesc.
  ///
  /// In en, this message translates to:
  /// **'Playing modern 3D games smoothly with good visuals.'**
  String get quizAUsageGamingDesc;

  /// No description provided for @quizAUsageCreativeTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo & Video Editing'**
  String get quizAUsageCreativeTitle;

  /// No description provided for @quizAUsageCreativeDesc.
  ///
  /// In en, this message translates to:
  /// **'Editing videos, graphic design, drawing, and content creation.'**
  String get quizAUsageCreativeDesc;

  /// No description provided for @quizAUsage3dTitle.
  ///
  /// In en, this message translates to:
  /// **'3D Design & Engineering'**
  String get quizAUsage3dTitle;

  /// No description provided for @quizAUsage3dDesc.
  ///
  /// In en, this message translates to:
  /// **'3D modeling, CAD software, architecture, and rendering.'**
  String get quizAUsage3dDesc;

  /// No description provided for @quizAUsageCodingAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Programming, Data & AI'**
  String get quizAUsageCodingAiTitle;

  /// No description provided for @quizAUsageCodingAiDesc.
  ///
  /// In en, this message translates to:
  /// **'Software development, data analysis, and AI workloads.'**
  String get quizAUsageCodingAiDesc;

  /// No description provided for @quizAUsageStreamingTitle.
  ///
  /// In en, this message translates to:
  /// **'Streaming & Music'**
  String get quizAUsageStreamingTitle;

  /// No description provided for @quizAUsageStreamingDesc.
  ///
  /// In en, this message translates to:
  /// **'Live broadcasting, video recording, and music production.'**
  String get quizAUsageStreamingDesc;

  /// No description provided for @quizQ02Workload.
  ///
  /// In en, this message translates to:
  /// **'How demanding are your daily tasks?'**
  String get quizQ02Workload;

  /// No description provided for @quizAWorkloadLightTitle.
  ///
  /// In en, this message translates to:
  /// **'Light & Casual'**
  String get quizAWorkloadLightTitle;

  /// No description provided for @quizAWorkloadLightDesc.
  ///
  /// In en, this message translates to:
  /// **'Basic apps, a few browser tabs, or occasional light gaming.'**
  String get quizAWorkloadLightDesc;

  /// No description provided for @quizAWorkloadModerateTitle.
  ///
  /// In en, this message translates to:
  /// **'Regular Multitasking'**
  String get quizAWorkloadModerateTitle;

  /// No description provided for @quizAWorkloadModerateDesc.
  ///
  /// In en, this message translates to:
  /// **'Many open programs, regular gaming, or hobby projects.'**
  String get quizAWorkloadModerateDesc;

  /// No description provided for @quizAWorkloadHeavyTitle.
  ///
  /// In en, this message translates to:
  /// **'Heavy Daily Use'**
  String get quizAWorkloadHeavyTitle;

  /// No description provided for @quizAWorkloadHeavyDesc.
  ///
  /// In en, this message translates to:
  /// **'Long gaming sessions, large files, or demanding software.'**
  String get quizAWorkloadHeavyDesc;

  /// No description provided for @quizAWorkloadProTitle.
  ///
  /// In en, this message translates to:
  /// **'Professional Workstation'**
  String get quizAWorkloadProTitle;

  /// No description provided for @quizAWorkloadProDesc.
  ///
  /// In en, this message translates to:
  /// **'Full-time rendering, AI training, or heavy production work.'**
  String get quizAWorkloadProDesc;

  /// No description provided for @quizQ03Priority.
  ///
  /// In en, this message translates to:
  /// **'What matters most to you in your PC?'**
  String get quizQ03Priority;

  /// No description provided for @quizAPriorityGraphicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Strong Graphics'**
  String get quizAPriorityGraphicsTitle;

  /// No description provided for @quizAPriorityGraphicsDesc.
  ///
  /// In en, this message translates to:
  /// **'Higher visual detail and sharper screen resolution.'**
  String get quizAPriorityGraphicsDesc;

  /// No description provided for @quizAPriorityMultitaskingTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast Multitasking'**
  String get quizAPriorityMultitaskingTitle;

  /// No description provided for @quizAPriorityMultitaskingDesc.
  ///
  /// In en, this message translates to:
  /// **'Extra processor cores for running many apps at once.'**
  String get quizAPriorityMultitaskingDesc;

  /// No description provided for @quizAPriorityQuietTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiet Operation'**
  String get quizAPriorityQuietTitle;

  /// No description provided for @quizAPriorityQuietDesc.
  ///
  /// In en, this message translates to:
  /// **'Low fan noise for focus, recording, or shared rooms.'**
  String get quizAPriorityQuietDesc;

  /// No description provided for @quizAPriorityReliabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast & Reliable Storage'**
  String get quizAPriorityReliabilityTitle;

  /// No description provided for @quizAPriorityReliabilityDesc.
  ///
  /// In en, this message translates to:
  /// **'Solid-state storage (SSD) for quick startup and loading.'**
  String get quizAPriorityReliabilityDesc;

  /// No description provided for @quizAPriorityLooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Modern Look & Lighting'**
  String get quizAPriorityLooksTitle;

  /// No description provided for @quizAPriorityLooksDesc.
  ///
  /// In en, this message translates to:
  /// **'Stylish case and customizable RGB lighting.'**
  String get quizAPriorityLooksDesc;

  /// No description provided for @quizQ04Budget.
  ///
  /// In en, this message translates to:
  /// **'What is your budget?'**
  String get quizQ04Budget;

  /// No description provided for @quizABudgetEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'2 000 – 3 200 zł'**
  String get quizABudgetEntryTitle;

  /// No description provided for @quizABudgetEntryDesc.
  ///
  /// In en, this message translates to:
  /// **'Entry level for everyday use and light tasks.'**
  String get quizABudgetEntryDesc;

  /// No description provided for @quizABudgetBalancedTitle.
  ///
  /// In en, this message translates to:
  /// **'3 200 – 4 800 zł'**
  String get quizABudgetBalancedTitle;

  /// No description provided for @quizABudgetBalancedDesc.
  ///
  /// In en, this message translates to:
  /// **'Balanced price and performance for most users.'**
  String get quizABudgetBalancedDesc;

  /// No description provided for @quizABudgetMidHighTitle.
  ///
  /// In en, this message translates to:
  /// **'4 800 – 7 000 zł'**
  String get quizABudgetMidHighTitle;

  /// No description provided for @quizABudgetMidHighDesc.
  ///
  /// In en, this message translates to:
  /// **'Upper mid-range for smooth gaming and creative work.'**
  String get quizABudgetMidHighDesc;

  /// No description provided for @quizABudgetPerformanceTitle.
  ///
  /// In en, this message translates to:
  /// **'7 000 – 10 500 zł'**
  String get quizABudgetPerformanceTitle;

  /// No description provided for @quizABudgetPerformanceDesc.
  ///
  /// In en, this message translates to:
  /// **'High performance for demanding games and heavy apps.'**
  String get quizABudgetPerformanceDesc;

  /// No description provided for @quizABudgetEnthusiastTitle.
  ///
  /// In en, this message translates to:
  /// **'10 500 – 15 000 zł'**
  String get quizABudgetEnthusiastTitle;

  /// No description provided for @quizABudgetEnthusiastDesc.
  ///
  /// In en, this message translates to:
  /// **'Top-tier hardware for maximum power and longevity.'**
  String get quizABudgetEnthusiastDesc;

  /// No description provided for @quizResultsSignInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view your personalized recommendations.'**
  String get quizResultsSignInPrompt;

  /// No description provided for @quizResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Recommended Builds'**
  String get quizResultsTitle;

  /// No description provided for @quizResultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Based on your answers, we prepared 3 compatible builds across different price tiers.'**
  String get quizResultsSubtitle;

  /// No description provided for @quizResultsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No builds were generated for your answers.'**
  String get quizResultsEmptyTitle;

  /// No description provided for @quizResultsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your preferences and run the quiz again.'**
  String get quizResultsEmptySubtitle;

  /// No description provided for @quizResultsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your builds.'**
  String get quizResultsLoadError;

  /// No description provided for @quizResultsBuildOwnButton.
  ///
  /// In en, this message translates to:
  /// **'Build Your Own PC'**
  String get quizResultsBuildOwnButton;

  /// No description provided for @quizResultsEstimatedPrice.
  ///
  /// In en, this message translates to:
  /// **'Estimated price'**
  String get quizResultsEstimatedPrice;

  /// No description provided for @quizResultsPriceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Estimated total in PLN. Verify final prices with individual vendors.'**
  String get quizResultsPriceDisclaimer;

  /// No description provided for @quizResultsWhyFitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Why this build fits you'**
  String get quizResultsWhyFitsTitle;

  /// No description provided for @quizResultsBestForLabel.
  ///
  /// In en, this message translates to:
  /// **'Tailored for: {usages}'**
  String quizResultsBestForLabel(Object usages);

  /// No description provided for @quizResultsShowAllComponents.
  ///
  /// In en, this message translates to:
  /// **'Show all components ({count})'**
  String quizResultsShowAllComponents(Object count);

  /// No description provided for @quizResultsLoadingComponents.
  ///
  /// In en, this message translates to:
  /// **'Loading components...'**
  String get quizResultsLoadingComponents;

  /// No description provided for @quizResultsComponentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Components unavailable'**
  String get quizResultsComponentsUnavailable;

  /// No description provided for @quizResultsCustomizeButton.
  ///
  /// In en, this message translates to:
  /// **'Customize in Builder'**
  String get quizResultsCustomizeButton;

  /// No description provided for @quizResultsDefaultSummary.
  ///
  /// In en, this message translates to:
  /// **'A balanced build tailored to your preferences.'**
  String get quizResultsDefaultSummary;

  /// No description provided for @quizTierBudgetBadge.
  ///
  /// In en, this message translates to:
  /// **'Budget-Friendly'**
  String get quizTierBudgetBadge;

  /// No description provided for @quizTierBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Value Starter Build'**
  String get quizTierBudgetTitle;

  /// No description provided for @quizTierBudgetSummary.
  ///
  /// In en, this message translates to:
  /// **'Covers your core needs while keeping the total cost at the lower end of your budget.'**
  String get quizTierBudgetSummary;

  /// No description provided for @quizTierBalancedBadge.
  ///
  /// In en, this message translates to:
  /// **'Balanced Choice'**
  String get quizTierBalancedBadge;

  /// No description provided for @quizTierBalancedTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended All-Rounder'**
  String get quizTierBalancedTitle;

  /// No description provided for @quizTierBalancedSummary.
  ///
  /// In en, this message translates to:
  /// **'Hits the best balance between everyday speed, graphics capability, and price.'**
  String get quizTierBalancedSummary;

  /// No description provided for @quizTierPerformanceBadge.
  ///
  /// In en, this message translates to:
  /// **'Max Performance'**
  String get quizTierPerformanceBadge;

  /// No description provided for @quizTierPerformanceTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Power Build'**
  String get quizTierPerformanceTitle;

  /// No description provided for @quizTierPerformanceSummary.
  ///
  /// In en, this message translates to:
  /// **'Uses the top of your budget for stronger hardware and longer future usability.'**
  String get quizTierPerformanceSummary;

  /// No description provided for @quizHighlightHighVramGpu.
  ///
  /// In en, this message translates to:
  /// **'High-memory graphics card for demanding 3D games, rendering, and heavy visuals.'**
  String get quizHighlightHighVramGpu;

  /// No description provided for @quizHighlightCapableGpu.
  ///
  /// In en, this message translates to:
  /// **'Dedicated graphics card well suited for smooth modern gaming and creative apps.'**
  String get quizHighlightCapableGpu;

  /// No description provided for @quizHighlightMultiCoreCpu.
  ///
  /// In en, this message translates to:
  /// **'Multi-core processor built to handle heavy multitasking smoothly.'**
  String get quizHighlightMultiCoreCpu;

  /// No description provided for @quizHighlightLargeRam.
  ///
  /// In en, this message translates to:
  /// **'High memory capacity for large projects, editing, and many open programs.'**
  String get quizHighlightLargeRam;

  /// No description provided for @quizHighlightSolidRam.
  ///
  /// In en, this message translates to:
  /// **'Solid memory capacity for comfortable everyday multitasking and gaming.'**
  String get quizHighlightSolidRam;

  /// No description provided for @quizHighlightFastSsd.
  ///
  /// In en, this message translates to:
  /// **'Fast SSD storage for quick system startup and short loading times.'**
  String get quizHighlightFastSsd;

  /// No description provided for @quizHighlightQuietCooling.
  ///
  /// In en, this message translates to:
  /// **'Low-noise cooling selected for quieter day-to-day operation.'**
  String get quizHighlightQuietCooling;

  /// No description provided for @quizHighlightHighResMonitor.
  ///
  /// In en, this message translates to:
  /// **'High-resolution monitor included for sharp text, detail, and extra workspace.'**
  String get quizHighlightHighResMonitor;

  /// No description provided for @quizHighlightHighRefreshMonitor.
  ///
  /// In en, this message translates to:
  /// **'High-refresh-rate monitor included for smooth motion and responsive gameplay.'**
  String get quizHighlightHighRefreshMonitor;

  /// No description provided for @quizHighlightRgbAesthetics.
  ///
  /// In en, this message translates to:
  /// **'Lighting-ready components selected for a modern, customizable look.'**
  String get quizHighlightRgbAesthetics;

  /// No description provided for @adminQuizKeyNotice.
  ///
  /// In en, this message translates to:
  /// **'Note: Core quiz questions and answers use fixed database keys linked to build generation logic and app translations. Avoid renaming core keys unless backend and localization files are updated together.'**
  String get adminQuizKeyNotice;

  /// No description provided for @adminQuizKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Key: {key}'**
  String adminQuizKeyLabel(Object key);

  /// No description provided for @quizHighlightLowestCostOption.
  ///
  /// In en, this message translates to:
  /// **'Most affordable choice in your budget, leaving extra money for accessories or savings.'**
  String get quizHighlightLowestCostOption;

  /// No description provided for @quizHighlightStrongestGraphics.
  ///
  /// In en, this message translates to:
  /// **'Features the strongest graphics card among your 3 options for higher visual quality.'**
  String get quizHighlightStrongestGraphics;

  /// No description provided for @quizHighlightStrongestProcessor.
  ///
  /// In en, this message translates to:
  /// **'Features the strongest processor among your 3 options for demanding tasks.'**
  String get quizHighlightStrongestProcessor;

  /// No description provided for @quizHighlightBestDisplayOption.
  ///
  /// In en, this message translates to:
  /// **'Includes the sharpest or smoothest monitor out of the 3 suggested builds.'**
  String get quizHighlightBestDisplayOption;

  /// No description provided for @quizHighlightNvmeStorage.
  ///
  /// In en, this message translates to:
  /// **'Ultra-fast NVMe storage for near-instant system startup and file loading.'**
  String get quizHighlightNvmeStorage;

  /// No description provided for @quizHighlightLargeStorage.
  ///
  /// In en, this message translates to:
  /// **'Generous storage space (2 TB+) for large games, videos, and project files.'**
  String get quizHighlightLargeStorage;

  /// No description provided for @quizHighlightDdr5Platform.
  ///
  /// In en, this message translates to:
  /// **'Modern DDR5 platform built for faster memory speeds and easier future upgrades.'**
  String get quizHighlightDdr5Platform;

  /// No description provided for @quizHighlightWifiReady.
  ///
  /// In en, this message translates to:
  /// **'Motherboard includes built-in Wi-Fi so you can connect wirelessly right away.'**
  String get quizHighlightWifiReady;

  /// No description provided for @quizHighlightUpgradeHeadroom.
  ///
  /// In en, this message translates to:
  /// **'Extra memory slots and power headroom make future upgrades simple.'**
  String get quizHighlightUpgradeHeadroom;

  /// No description provided for @quizHighlightLiquidCooling.
  ///
  /// In en, this message translates to:
  /// **'Liquid CPU cooler included to keep temperatures steady during long, heavy sessions.'**
  String get quizHighlightLiquidCooling;

  /// No description provided for @quizHighlightHighEfficiencyPsu.
  ///
  /// In en, this message translates to:
  /// **'High-efficiency power supply selected for lower heat and electricity waste.'**
  String get quizHighlightHighEfficiencyPsu;

  /// No description provided for @quizHighlightWideIpsOledDisplay.
  ///
  /// In en, this message translates to:
  /// **'Large 27\"+ IPS or OLED monitor for accurate colors and comfortable viewing.'**
  String get quizHighlightWideIpsOledDisplay;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @userManual.
  ///
  /// In en, this message translates to:
  /// **'User manual'**
  String get userManual;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn More'**
  String get learnMore;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
