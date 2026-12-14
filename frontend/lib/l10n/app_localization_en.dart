// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'English';

  @override
  String get appTitle => 'Kaza Build';

  @override
  String get exploreBuilds => 'Explore Builds';

  @override
  String get discoverAmazingBuilds =>
      'Discover amazing PC builds from the community';

  @override
  String get searchBuilds => 'Search builds...';

  @override
  String get myBuilds => 'My Builds';

  @override
  String get takeQuiz => 'Take Quiz';

  @override
  String get startBuild => 'Start Build';

  @override
  String get close => 'Close';

  @override
  String get addToBuild => 'Add to Build';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get newText => 'New';

  @override
  String get filters => 'Filters';

  @override
  String get sortBy => 'Sort By';

  @override
  String get latest => 'Latest';

  @override
  String get popular => 'Popular';

  @override
  String get price => 'Price';

  @override
  String get clearAllFilters => 'Clear All Filters';

  @override
  String buildsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'builds',
      one: 'build',
    );
    return '$count $_temp0';
  }

  @override
  String get home => 'Home';

  @override
  String get explore => 'Explore';

  @override
  String get parts => 'Parts';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';

  @override
  String get login => 'Login';

  @override
  String get signUp => 'Sign Up';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get pcBuildingPlatform => 'PC Building Platform';

  @override
  String get buildNow => 'Build Now';

  @override
  String get openInBuilder => 'Open in Builder';

  @override
  String get guides => 'Guides';

  @override
  String get forums => 'Forums';

  @override
  String get adminPanel => 'Admin Panel';

  @override
  String get signIn => 'Sign In';

  @override
  String get welcome => 'Welcome';

  @override
  String get viewProfile => 'View Profile';

  @override
  String get cpu => 'CPU';

  @override
  String get gpu => 'GPU';

  @override
  String get motherboard => 'Motherboard';

  @override
  String get memoryRam => 'Memory (RAM)';

  @override
  String get storage => 'Storage';

  @override
  String get powerSupply => 'Power Supply';

  @override
  String get cooler => 'Cooler';

  @override
  String get caseFan => 'Case Fan';

  @override
  String get pcCase => 'Case';

  @override
  String get monitor => 'Monitor';

  @override
  String get saveBuild => 'Save Build';

  @override
  String get buildName => 'Build Name';

  @override
  String get description => 'Description (Optional)';

  @override
  String get tags => 'Tags (Optional)';

  @override
  String get noTagsAvailable => 'No tags available';

  @override
  String get errorLoadingTags => 'Error loading tags';

  @override
  String get buildSavedSuccessfully => 'Build saved successfully!';

  @override
  String get failedToSaveBuild => 'Failed to save build';

  @override
  String get startNewBuild => 'Start New Build?';

  @override
  String get unsavedChanges =>
      'You have unsaved changes. Are you sure you want to clear the current build?';

  @override
  String get clearBuild => 'Clear Build';

  @override
  String get postBuild => 'Post Build';

  @override
  String get enterBuildName => 'Enter a name for your build';

  @override
  String get describeBuild => 'Describe your build...';

  @override
  String get pleaseEnterName => 'Please enter a name';

  @override
  String get all => 'All';

  @override
  String get any => 'Any';

  @override
  String get noGuidesFound => 'No guides found in this category';

  @override
  String get guidesTitle => 'PC Building Guides';

  @override
  String get guidesDescription => 'Learn from expert guides and tutorials';

  @override
  String get newest => 'Newest';

  @override
  String get oldest => 'Oldest';

  @override
  String get troubleshooting => 'Troubleshooting';

  @override
  String get buildAdvice => 'Build Advice';

  @override
  String get showOffBuild => 'Show Off Your Build';

  @override
  String get startDiscussion => 'Start Discussion';

  @override
  String get noPostsFound => 'No posts found';

  @override
  String get error => 'Error';

  @override
  String get searchPosts => 'Search posts...';

  @override
  String get frequentlyAskedQuestions => 'Frequently Asked Questions';

  @override
  String get findAnswersToCommonQuestions =>
      'Find answers to common questions about KAZABUILD';

  @override
  String get whatIsKazabuild => 'What is KAZABUILD?';

  @override
  String get whatIsKazabuildAnswer =>
      'KAZABUILD is a comprehensive PC building platform where enthusiasts can create, share, and explore custom PC builds. Whether you\'re a beginner or an expert, KAZABUILD helps you design the perfect PC configuration, get expert advice, and connect with the PC building community.';

  @override
  String get howDoICreateABuild => 'How do I create a PC build?';

  @override
  String get howDoICreateABuildAnswer =>
      'Creating a PC build is easy! Click on \"Build Now\" from the navigation menu, and you\'ll be guided through our interactive build wizard. You can select components from various categories like CPU, GPU, RAM, storage, and more. Our system will help you check compatibility and suggest optimal configurations based on your needs and budget.';

  @override
  String get arePricesUpToDate => 'Are the component prices up to date?';

  @override
  String get arePricesUpToDateAnswer =>
      'We strive to keep our component database and pricing as up-to-date as possible. However, prices can fluctuate frequently in the market. We recommend checking the latest prices from official retailers before making a purchase. Our platform provides a good estimate to help you plan your budget.';

  @override
  String get canIShareMyBuilds => 'Can I share my builds with others?';

  @override
  String get canIShareMyBuildsAnswer =>
      'Absolutely! KAZABUILD is designed to be a social platform. You can share your builds with the community, get feedback, and inspire others. You can also explore builds created by other users, save your favorites, and learn from different configurations.';

  @override
  String get howDoICheckCompatibility =>
      'How do I check component compatibility?';

  @override
  String get howDoICheckCompatibilityAnswer =>
      'Our build wizard automatically checks component compatibility as you select parts. The system validates factors like socket compatibility, power supply requirements, case size, and more. If there are any compatibility issues, you\'ll be notified with suggestions for compatible alternatives.';

  @override
  String get isKazabuildFree => 'Is KAZABUILD free to use?';

  @override
  String get isKazabuildFreeAnswer =>
      'Yes! KAZABUILD is completely free to use. You can create unlimited builds, browse the community, participate in forums, and access all our guides and resources without any cost. Simply create an account to get started and unlock additional features like saving your builds and joining discussions.';

  @override
  String get howCanIGetHelp => 'How can I get help with my build?';

  @override
  String get howCanIGetHelpAnswer =>
      'There are several ways to get help on KAZABUILD. You can post questions in our forums, where experienced builders and enthusiasts will be happy to help. You can also browse our comprehensive guides section for tutorials and tips. Additionally, you can comment on similar builds in the community to get specific advice.';

  @override
  String get canISaveMultipleBuilds => 'Can I save multiple builds?';

  @override
  String get canISaveMultipleBuildsAnswer =>
      'Yes! Once you create an account, you can save multiple builds and access them anytime. This is perfect for planning different builds for various purposes like gaming, content creation, or workstation setups. You can also edit, duplicate, and share your saved builds.';

  @override
  String get links => 'Links';

  @override
  String get info => 'Info';

  @override
  String get aboutUs => 'About Us';

  @override
  String get contactFeedback => 'Contact & Feedback';

  @override
  String get copyright => '© KAZA BUILD';

  @override
  String get builds => 'Builds';

  @override
  String get pcPartsCategories => 'PC Parts Categories';

  @override
  String get chooseCategoryToBrowse =>
      'Choose a category to browse available PC components';

  @override
  String get errorLoadingParts => 'Error loading parts';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'items',
      one: 'item',
    );
    return '$count $_temp0';
  }

  @override
  String get priceNotAvailable => 'Price N/A';

  @override
  String get manageAccountSettings =>
      'Manage your account settings and preferences';

  @override
  String get profilePicture => 'Profile Picture';

  @override
  String get profileInformation => 'Profile Information';

  @override
  String get displayName => 'Display Name';

  @override
  String get username => 'Username';

  @override
  String get usernameCannotBeChanged => 'Username cannot be changed';

  @override
  String get bio => 'Bio';

  @override
  String get notSet => 'Not set';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get address => 'Address';

  @override
  String get privacySecurity => 'Privacy & Security';

  @override
  String get profilePrivacy => 'Profile Privacy';

  @override
  String get private => 'Private';

  @override
  String get public => 'Public';

  @override
  String get changePassword => 'Change Password';

  @override
  String get updateAccountPassword => 'Update your account password';

  @override
  String get preferences => 'Preferences';

  @override
  String get theme => 'Theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get supportedFormats =>
      'Supported formats: JPG, JPEG, PNG, GIF, WEBP, AVIF, BMP, TIFF, HEIC, ICO. Max size: 25MB.';

  @override
  String get profilePictureUpdated => 'Profile picture updated successfully!';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get updateFailed => 'Update failed';

  @override
  String get failedToUpload => 'Failed to upload';

  @override
  String get editAddress => 'Edit Address';

  @override
  String get country => 'Country';

  @override
  String get provinceState => 'Province / State';

  @override
  String get city => 'City';

  @override
  String get street => 'Street';

  @override
  String get number => 'Number';

  @override
  String get postalCode => 'Postal Code';

  @override
  String get apartmentOptional => 'Apartment (Optional)';

  @override
  String get displayNameMustBeAtLeast4 =>
      'Display name must be at least 4 characters';

  @override
  String get enterDisplayName => 'Enter Display Name';

  @override
  String get enterBio => 'Enter Bio';

  @override
  String get enterPhoneNumber => 'Enter Phone Number';

  @override
  String get manufacturer => 'Manufacturer';

  @override
  String get type => 'Type';

  @override
  String get releaseDate => 'Release Date';

  @override
  String get email => 'Email';

  @override
  String get noBuildsFound => 'No builds found';

  @override
  String get tryAdjustingFilters =>
      'Try adjusting your filters or check back later';

  @override
  String get errorLoadingBuilds => 'Error loading builds';

  @override
  String get retry => 'Retry';

  @override
  String get status => 'Status';

  @override
  String get noImage => 'No Image';

  @override
  String get clickToViewComponents => 'Click to view components';

  @override
  String get components => 'Components';

  @override
  String get comments => 'Comments';

  @override
  String get noImageAvailable => 'No Image Available';

  @override
  String get postedOn => 'Posted on';

  @override
  String get wishlistBuild => 'Wishlist Build';

  @override
  String get noComponentsListed => 'No components listed';

  @override
  String fromVendors(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vendors',
      one: 'vendor',
    );
    return 'from $count $_temp0';
  }

  @override
  String get signInToComment => 'Sign in to comment on this build';

  @override
  String get pleaseSignInToComment =>
      'Please sign in to comment. Use the navigation to go to login.';

  @override
  String get writeComment => 'Write a comment...';

  @override
  String get post => 'Post';

  @override
  String get pleaseSignInToCommentShort => 'Please sign in to comment';

  @override
  String get failedToLoadComments => 'Failed to load comments';

  @override
  String get noCommentsYet => 'No comments yet. Be the first to comment!';

  @override
  String get pleaseSignInToRate => 'Please sign in to rate this build.';

  @override
  String get pleaseSignInToRateBuilds => 'Please sign in to rate builds';

  @override
  String get failedToSubmitRating => 'Failed to submit rating';

  @override
  String get removeRating => 'Remove rating';

  @override
  String get rate => 'Rate';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get vendors => 'Vendors';

  @override
  String get similarBuilds => 'Similar Builds';

  @override
  String get series => 'Series';

  @override
  String get socket => 'Socket';

  @override
  String get chipset => 'Chipset';

  @override
  String get formFactor => 'Form Factor';

  @override
  String get memoryType => 'Memory Type';

  @override
  String get ramType => 'RAM Type';

  @override
  String get capacity => 'Capacity';

  @override
  String get speed => 'Speed';

  @override
  String get tdp => 'TDP';

  @override
  String get length => 'Length';

  @override
  String get height => 'Height';

  @override
  String get baseClock => 'Base Clock';

  @override
  String get boostClock => 'Boost Clock';

  @override
  String get coreCount => 'Core Count';

  @override
  String get threads => 'Threads';

  @override
  String get vram => 'VRAM';

  @override
  String get microarchitecture => 'Microarchitecture';

  @override
  String get coreFamily => 'Core Family';

  @override
  String get totalCores => 'Total Cores';

  @override
  String get pCores => 'P-Cores';

  @override
  String get eCores => 'E-Cores';

  @override
  String get l1Cache => 'L1 Cache';

  @override
  String get l2Cache => 'L2 Cache';

  @override
  String get l3Cache => 'L3 Cache';

  @override
  String get l4Cache => 'L4 Cache';

  @override
  String get lithography => 'Lithography';

  @override
  String get packaging => 'Packaging';

  @override
  String get includesCooler => 'Includes Cooler';

  @override
  String get smtSupport => 'SMT Support';

  @override
  String get eccSupport => 'ECC Support';

  @override
  String get integratedGraphics => 'Integrated Graphics';

  @override
  String get memoryClock => 'Memory Clock';

  @override
  String get memoryBusWidth => 'Memory Bus Width';

  @override
  String get slotWidth => 'Slot Width';

  @override
  String get totalSlots => 'Total Slots';

  @override
  String get coolingType => 'Cooling Type';

  @override
  String get frameSync => 'Frame Sync';

  @override
  String get ramSlots => 'RAM Slots';

  @override
  String get maxRam => 'Max RAM';

  @override
  String get cpuFanHeaders => 'CPU Fan Headers';

  @override
  String get caseFanHeaders => 'Case Fan Headers';

  @override
  String get pumpHeaders => 'Pump Headers';

  @override
  String get audioChipset => 'Audio Chipset';

  @override
  String get maxAudioChannels => 'Max Audio Channels';

  @override
  String get raidSupport => 'RAID Support';

  @override
  String get biosFlashback => 'BIOS Flashback';

  @override
  String get clearCmos => 'Clear CMOS';

  @override
  String get casLatency => 'CAS Latency';

  @override
  String get timings => 'Timings';

  @override
  String get modules => 'Modules';

  @override
  String get moduleCapacity => 'Module Capacity';

  @override
  String get ecc => 'ECC';

  @override
  String get registered => 'Registered';

  @override
  String get heatSpreader => 'Heat Spreader';

  @override
  String get rgb => 'RGB';

  @override
  String get voltage => 'Voltage';

  @override
  String get interface => 'Interface';

  @override
  String get nvme => 'NVMe';

  @override
  String get wattage => 'Wattage';

  @override
  String get efficiency => 'Efficiency';

  @override
  String get modularity => 'Modularity';

  @override
  String get fanless => 'Fanless';

  @override
  String get radiatorSize => 'Radiator Size';

  @override
  String get fanSize => 'Fan Size';

  @override
  String get fanQuantity => 'Fan Quantity';

  @override
  String get minFanSpeed => 'Min Fan Speed';

  @override
  String get maxFanSpeed => 'Max Fan Speed';

  @override
  String get minNoise => 'Min Noise';

  @override
  String get maxNoise => 'Max Noise';

  @override
  String get fanlessOperation => 'Fanless Operation';

  @override
  String get size => 'Size';

  @override
  String get quantity => 'Quantity';

  @override
  String get minAirflow => 'Min Airflow';

  @override
  String get maxAirflow => 'Max Airflow';

  @override
  String get pwm => 'PWM';

  @override
  String get ledType => 'LED Type';

  @override
  String get connector => 'Connector';

  @override
  String get controller => 'Controller';

  @override
  String get staticPressure => 'Static Pressure';

  @override
  String get flowDirection => 'Flow Direction';

  @override
  String get powerSupplyShrouded => 'Power Supply Shrouded';

  @override
  String get includedPsu => 'Included PSU';

  @override
  String get transparentSidePanel => 'Transparent Side Panel';

  @override
  String get sidePanelType => 'Side Panel Type';

  @override
  String get maxGpuLength => 'Max GPU Length';

  @override
  String get maxCpuCoolerHeight => 'Max CPU Cooler Height';

  @override
  String get screenSize => 'Screen Size';

  @override
  String get resolution => 'Resolution';

  @override
  String get refreshRate => 'Refresh Rate';

  @override
  String get panelType => 'Panel Type';

  @override
  String get responseTime => 'Response Time';

  @override
  String get viewingAngle => 'Viewing Angle';

  @override
  String get aspectRatio => 'Aspect Ratio';

  @override
  String get maxBrightness => 'Max Brightness';

  @override
  String get hdr => 'HDR';

  @override
  String get adaptiveSync => 'Adaptive Sync';

  @override
  String get sata6Gbs => 'SATA 6 Gb/s';

  @override
  String get sata3Gbs => 'SATA 3 Gb/s';

  @override
  String get u2Ports => 'U.2 Ports';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get argb5vHeaders => 'ARGB 5V Headers';

  @override
  String get rgb12vHeaders => 'RGB 12V Headers';

  @override
  String get internal35BayAmount => '3.5\" Bays';

  @override
  String get internal25BayAmount => '2.5\" Bays';

  @override
  String get external525BayAmount => '5.25\" Bays';

  @override
  String get external35BayAmount => '3.5\" External Bays';

  @override
  String get waterCooled => 'Water Cooled';

  @override
  String get airCooled => 'Air Cooled';

  @override
  String get heroTitle =>
      'Not sure where to start?\njust take this short quiz to get started';

  @override
  String get heroDescription =>
      'We feature build generations, compatibility, price conversion, community builds, and forum discussions';

  @override
  String get buildGenerations => 'build generations';

  @override
  String get compatibility => 'compatibility';

  @override
  String get priceConversion => 'price conversion';

  @override
  String get communityBuilds => 'community builds';

  @override
  String get forumDiscussions => 'forum discussions';

  @override
  String get appName => 'KAZABUILD';

  @override
  String get unread => 'Unread';

  @override
  String get notifications => 'Notifications';

  @override
  String get messages => 'Messages';

  @override
  String get messagesDescription => 'Connect and communicate with other users.';

  @override
  String get searchNotifications => 'Search notifications...';

  @override
  String get searchMessages => 'Search messages...';

  @override
  String get noFeaturedBuilds => 'No featured builds selected yet';

  @override
  String get featuredBuilds => 'Featured Builds';

  @override
  String get couldNotLoadFeaturedBuilds => 'Could not load featured builds';

  @override
  String get pcBuilder => 'PC Builder';

  @override
  String get configurePcBuild =>
      'Configure your custom PC build with compatibility checking.';

  @override
  String get buildSuccessfullySaved =>
      'Build successfully saved to your profile';

  @override
  String get replies => 'Replies';

  @override
  String get noRepliesYet => 'No replies yet. Be the first!';

  @override
  String get signInToContinue => 'Sign in to continue your journey';

  @override
  String get compatibleProducts => 'Compatible Products';

  @override
  String compatibleProductsCount(Object count) {
    return 'Compatible Products ($count)';
  }

  @override
  String compatibleProductsCountPage(Object count, Object page) {
    return 'Compatible Products ($count) • Page $page';
  }

  @override
  String get page => 'Page';

  @override
  String get compare => 'Compare';

  @override
  String compareCount(Object max, Object selected) {
    return 'Compare ($selected/$max)';
  }

  @override
  String get clear => 'Clear';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get compatibilityFilter => 'Compatibility Filter';

  @override
  String get componentComparison => 'Component Comparison';

  @override
  String get spec => 'Spec';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get searchProcessors => 'Search processors...';

  @override
  String maxComparisonLimit(Object max) {
    return 'You can compare up to $max components at once.';
  }

  @override
  String get clearSelection => 'Clear Selection';

  @override
  String get unknown => 'Unknown';

  @override
  String get user => 'User';

  @override
  String get registrationSuccessfulPleaseCheckYourEmailToVerifyYour =>
      'Registration successful! Please check your email to verify your account.';

  @override
  String get passwordResetLinkSentPleaseCheckYourEmail =>
      'Password reset link sent! Please check your email.';

  @override
  String get passwordHasBeenResetSuccessfullyYouCanNowLog =>
      'Password has been reset successfully! You can now log in.';

  @override
  String get registrationConfirmedSuccessfullyYouCanNowLogIn =>
      'Registration confirmed successfully! You can now log in.';

  @override
  String get postCreatedSuccessfully => 'Post created successfully!';

  @override
  String get postUpdatedSuccessfully => 'Post updated successfully!';

  @override
  String get quickRead => 'Quick read';

  @override
  String get underAMinute => 'Under a minute';

  @override
  String minRead(Object round) {
    return '$round min read';
  }

  @override
  String get contentComingSoon => 'Content coming soon.';

  @override
  String get messageSentSuccessfully => 'Message sent successfully!';

  @override
  String get messageUpdatedSuccessfully => 'Message updated successfully!';

  @override
  String get messageDeletedSuccessfully => 'Message deleted successfully!';

  @override
  String get invalidPostId => 'Invalid post ID';

  @override
  String get backToForums => 'Back to Forums';

  @override
  String get postNotFound => 'Post not found';

  @override
  String get errorLoadingPost => 'Error loading post';

  @override
  String get userManagement => 'User Management';

  @override
  String get buildManagement => 'Build Management';

  @override
  String get forumModeration => 'Forum Moderation';

  @override
  String get partsManagement => 'Parts Management';

  @override
  String get guidesManagement => 'Guides Management';

  @override
  String get quizManagement => 'Quiz Management';

  @override
  String get tagsManagement => 'Tags Management';

  @override
  String get adminSettings => 'Admin Settings';

  @override
  String get sendNotifications => 'Send Notifications';

  @override
  String get adminAccessDebug => 'Admin Access Debug';

  @override
  String get noUserLoggedIn => 'No user logged in';

  @override
  String get pleaseLogInFirst => 'Please log in first';

  @override
  String get userInformation => 'User Information';

  @override
  String get userRole => 'User Role';

  @override
  String get roleValue => 'Role Value';

  @override
  String get isAdministrator => 'Is Administrator';

  @override
  String get rawJsonRole => 'Raw JSON Role';

  @override
  String get checkConsoleLogs => 'Check console logs';

  @override
  String get adminAccessGranted => 'Admin Access: GRANTED';

  @override
  String get adminAccessDenied => 'Admin Access: DENIED';

  @override
  String get youHaveAdministratorPrivilegesAndCanAccessTheAdmin =>
      'You have administrator privileges and can access the admin panel.';

  @override
  String youDoNotHaveAdministratorPrivilegesRequiredRolesAdministrator(
    Object name,
    Object valueText,
  ) {
    return 'You do not have administrator privileges. Required roles: ADMINISTRATOR (6), OWNER (7), or SYSTEM (8). Your role: $name ($valueText).';
  }

  @override
  String get troubleshooting2 => 'Troubleshooting:';

  @override
  String get step1CheckBrowserConsoleF12ForDetailedLogs =>
      '1. Check browser console (F12) for detailed logs';

  @override
  String get step2VerifyYourRoleInTheDatabaseIs =>
      '2. Verify your role in the database is ADMINISTRATOR, OWNER, or SYSTEM';

  @override
  String get step3TryLoggingOutAndLoggingBackIn =>
      '3. Try logging out and logging back in';

  @override
  String get step4CheckThatBackendIsReturningUserRoleCorrectly =>
      '4. Check that backend is returning UserRole correctly';

  @override
  String get requiredRoles => 'Required Roles';

  @override
  String get administratorValue6 => '• ADMINISTRATOR (value: 6)';

  @override
  String get ownerValue7 => '• OWNER (value: 7)';

  @override
  String get yourCurrentRole => 'Your Current Role';

  @override
  String value(Object name, Object valueText) {
    return '• $name (value: $valueText)';
  }

  @override
  String get errorLoadingUserData => 'Error loading user data';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get users => 'Users';

  @override
  String get quiz => 'Quiz';

  @override
  String get tags2 => 'Tags';

  @override
  String get backToSite => 'Back to Site';

  @override
  String get admin => 'Admin';

  @override
  String get createBuild => 'Create Build';

  @override
  String get exportText => 'Export';

  @override
  String get searchBuildsByNameAuthorOrId =>
      'Search builds by name, author, or ID...';

  @override
  String errorLoadingBuilds2(Object error) {
    return 'Error loading builds: $error';
  }

  @override
  String get totalBuilds => 'Total Builds';

  @override
  String get published => 'Published';

  @override
  String get drafts => 'Drafts';

  @override
  String get official => 'Official';

  @override
  String get userId => 'User ID';

  @override
  String get buildId => 'Build ID';

  @override
  String get lastEdited => 'Last Edited';

  @override
  String get actions => 'Actions';

  @override
  String get unnamedBuild => 'Unnamed Build';

  @override
  String user2(Object userId) {
    return 'User: $userId';
  }

  @override
  String published2(Object publishedAt) {
    return 'Published: $publishedAt';
  }

  @override
  String lastEdited2(Object lastEditedAt) {
    return 'Last edited: $lastEditedAt';
  }

  @override
  String created(Object databaseEntryAt) {
    return 'Created: $databaseEntryAt';
  }

  @override
  String get view => 'View';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get deleteBuild => 'Delete Build';

  @override
  String areYouSureYouWantToDeleteThisAction(Object name) {
    return 'Are you sure you want to delete \"$name\"? This action cannot be undone.';
  }

  @override
  String areYouSureYouWantToDeleteThisAction2(Object title) {
    return 'Are you sure you want to delete \"$title\"? This action cannot be undone.';
  }

  @override
  String get buildDeletedSuccessfully => 'Build deleted successfully';

  @override
  String showingBuildsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Showing $start-$end builds (Page $currentPage$hasMore)';
  }

  @override
  String get noBuilds => 'No builds';

  @override
  String page2(Object currentPage) {
    return 'Page $currentPage';
  }

  @override
  String get pleaseEnterBothComponentIDs => 'Please enter both Component IDs';

  @override
  String createdSuccessfullyId(Object id) {
    return '✅ Created successfully! ID: $id';
  }

  @override
  String error2(Object error) {
    return '❌ Error: $error';
  }

  @override
  String get pleaseEnterCompatibilityId => 'Please enter Compatibility ID';

  @override
  String foundComponent(Object compatibleComponentId, Object componentId) {
    return '✅ Found: Component $componentId ↔ $compatibleComponentId';
  }

  @override
  String foundCompatibilities(Object count) {
    return '✅ Found $count compatibilities';
  }

  @override
  String get pleaseEnterComponentId => 'Please enter Component ID';

  @override
  String foundCompatibleComponents(Object count) {
    return '✅ Found $count compatible components';
  }

  @override
  String get componentsAreCompatible => '✅ Components ARE compatible';

  @override
  String get componentsAreNotCompatible => '❌ Components are NOT compatible';

  @override
  String get updatedSuccessfully => '✅ Updated successfully!';

  @override
  String get deletedSuccessfully => '✅ Deleted successfully!';

  @override
  String get componentCompatibilityApiTest =>
      'Component Compatibility API Test';

  @override
  String get testAllComponentCompatibilityApiEndpoints =>
      'Test all ComponentCompatibility API endpoints';

  @override
  String get step1CreateCompatibilityAdminOnly =>
      '1. CREATE Compatibility (Admin Only)';

  @override
  String get componentId => 'Component ID';

  @override
  String get compatibleComponentId => 'Compatible Component ID';

  @override
  String get createCompatibility => 'Create Compatibility';

  @override
  String get step2GetSingleCompatibility => '2. GET Single Compatibility';

  @override
  String get compatibilityId => 'Compatibility ID';

  @override
  String get getCompatibility => 'Get Compatibility';

  @override
  String get step3GetAllCompatibilities => '3. GET All Compatibilities';

  @override
  String get searchQueryOptional => 'Search Query (Optional)';

  @override
  String get getAllCompatibilities => 'Get All Compatibilities';

  @override
  String get step4GetCompatibleComponentsForComponent =>
      '4. GET Compatible Components for Component';

  @override
  String get getCompatibleComponents => 'Get Compatible Components';

  @override
  String get step5CheckIfComponentsAreCompatible =>
      '5. CHECK if Components are Compatible';

  @override
  String get componentId1 => 'Component ID 1';

  @override
  String get componentId2 => 'Component ID 2';

  @override
  String get checkCompatibility => 'Check Compatibility';

  @override
  String get step6UpdateCompatibilityNoteAdminOnly =>
      '6. UPDATE Compatibility Note (Admin Only)';

  @override
  String get noteOptional => 'Note (Optional)';

  @override
  String get updateCompatibility => 'Update Compatibility';

  @override
  String get step7DeleteCompatibilityAdminOnly =>
      '7. DELETE Compatibility (Admin Only)';

  @override
  String get deleteCompatibility => 'Delete Compatibility';

  @override
  String get adminDashboard => 'Admin Dashboard';

  @override
  String get dashboardOverview => 'Dashboard Overview';

  @override
  String get errorLoadingDashboardData => 'Error loading dashboard data';

  @override
  String get unableToLoadDashboardDataPleaseTryAgain =>
      'Unable to load dashboard data. Please try again.';

  @override
  String get welcomeToAdminDashboard => 'Welcome to Admin Dashboard';

  @override
  String get manageYourPlatformReviewContentAndMonitorActivityFrom =>
      'Manage your platform, review content, and monitor activity from one central location.';

  @override
  String newUserRegistered(Object login) {
    return 'New user registered: $login';
  }

  @override
  String buildCreated(Object name) {
    return 'Build created: $name';
  }

  @override
  String forumPostPublished(Object title) {
    return 'Forum post published: $title';
  }

  @override
  String get untitled => 'Untitled';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get noRecentActivity => 'No recent activity';

  @override
  String get justNow => 'Just now';

  @override
  String get manageUsers => 'Manage Users';

  @override
  String get reviewBuilds => 'Review Builds';

  @override
  String get moderateForums => 'Moderate Forums';

  @override
  String get updateParts => 'Update Parts';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get featuredBuildsNameContainsFeatured =>
      'Featured Builds (name contains \"featured\")';

  @override
  String get noDescription => 'No description';

  @override
  String failedToLoadFeaturedBuilds(Object error) {
    return 'Failed to load featured builds: $error';
  }

  @override
  String get noBuildsWithFeaturedInTheName =>
      'No builds with \"featured\" in the name';

  @override
  String get newPost => 'New Post';

  @override
  String get searchPostsByTitleAuthorOrTopic =>
      'Search posts by title, author, or topic...';

  @override
  String get noForumPostsFound => 'No forum posts found';

  @override
  String unableToLoadForumPosts(Object error) {
    return 'Unable to load forum posts: $error';
  }

  @override
  String get totalPosts => 'Total Posts';

  @override
  String get topics => 'Topics';

  @override
  String get todaysPosts => 'Today\'s Posts';

  @override
  String get filtered => 'Filtered';

  @override
  String get postTitle => 'Post Title';

  @override
  String get creatorId => 'Creator ID';

  @override
  String get topic => 'Topic';

  @override
  String get posted => 'Posted';

  @override
  String get postId => 'Post ID';

  @override
  String get untitledPost => 'Untitled Post';

  @override
  String get general => 'General';

  @override
  String get gaming => 'Gaming';

  @override
  String get hardware => 'Hardware';

  @override
  String get software => 'Software';

  @override
  String creator(Object creatorId) {
    return 'Creator: $creatorId';
  }

  @override
  String posted2(Object postedAt) {
    return 'Posted: $postedAt';
  }

  @override
  String get deletePost => 'Delete Post';

  @override
  String get postDeletedSuccessfully => 'Post deleted successfully';

  @override
  String showingPostsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Showing $start-$end posts (Page $currentPage$hasMore)';
  }

  @override
  String get noPosts => 'No posts';

  @override
  String get createGuide => 'Create Guide';

  @override
  String get searchGuides => 'Search guides...';

  @override
  String get searchGuidesByTitleAuthorOrCategory =>
      'Search guides by title, author, or category...';

  @override
  String get noGuidesFound2 => 'No guides found';

  @override
  String get failedToLoadGuides => 'Failed to load guides';

  @override
  String get totalGuides => 'Total Guides';

  @override
  String get categories => 'Categories';

  @override
  String get showing => 'Showing';

  @override
  String byAuthor(Object author) {
    return 'By $author';
  }

  @override
  String get imageDeletedSuccessfully => 'Image deleted successfully!';

  @override
  String failedToDeleteImage(Object error) {
    return 'Failed to delete image: $error';
  }

  @override
  String get imageUploadedSuccessfully => 'Image uploaded successfully!';

  @override
  String failedToUploadImage(Object error) {
    return 'Failed to upload image: $error';
  }

  @override
  String failedToPickImage(Object error) {
    return 'Failed to pick image: $error';
  }

  @override
  String get editGuide => 'Edit Guide';

  @override
  String get title => 'Title';

  @override
  String get titleIsRequired => 'Title is required';

  @override
  String get titleMustBeAtLeast5Characters =>
      'Title must be at least 5 characters';

  @override
  String get titleCannotBeLongerThan100Characters =>
      'Title cannot be longer than 100 characters';

  @override
  String get author => 'Author';

  @override
  String get authorIsRequired => 'Author is required';

  @override
  String get authorMustBeAtLeast5Characters =>
      'Author must be at least 5 characters';

  @override
  String get authorCannotBeLongerThan50Characters =>
      'Author cannot be longer than 50 characters';

  @override
  String get category => 'Category';

  @override
  String get categoryIsRequired => 'Category is required';

  @override
  String get categoryMustBeAtLeast5Characters =>
      'Category must be at least 5 characters';

  @override
  String get categoryCannotBeLongerThan50Characters =>
      'Category cannot be longer than 50 characters';

  @override
  String get timeToReadMinutes => 'Time to read (minutes)';

  @override
  String get timeToReadIsRequired => 'Time to read is required';

  @override
  String get enterAValidNumber => 'Enter a valid number';

  @override
  String get timeToReadMustBeBetween0And1000 =>
      'Time to read must be between 0 and 1000 minutes';

  @override
  String publishedDate(Object selectedDate) {
    return 'Published date: $selectedDate';
  }

  @override
  String get changeDate => 'Change date';

  @override
  String get guideContent => 'Guide content';

  @override
  String get contentIsRequired => 'Content is required';

  @override
  String get contentMustBeAtLeast50Characters =>
      'Content must be at least 50 characters';

  @override
  String get noteOptional2 => 'Note (optional)';

  @override
  String get guideImage => 'Guide Image';

  @override
  String get uploading => 'Uploading...';

  @override
  String get changeImage => 'Change Image';

  @override
  String get uploadImage => 'Upload Image';

  @override
  String get saveTheGuideFirstToUploadAnImage =>
      'Save the guide first to upload an image';

  @override
  String get skip => 'Skip';

  @override
  String get guideCreatedAndImageUploadedSuccessfully =>
      'Guide created and image uploaded successfully!';

  @override
  String get guideCreatedSuccessfully => 'Guide created successfully!';

  @override
  String get timeToReadMustBeANumber => 'Time to read must be a number';

  @override
  String get guideCreatedYouCanNowUploadAnImage =>
      'Guide created! You can now upload an image.';

  @override
  String get guideUpdatedSuccessfully => 'Guide updated successfully';

  @override
  String get guideCreatedSuccessfully2 => 'Guide created successfully';

  @override
  String get done => 'Done';

  @override
  String get create => 'Create';

  @override
  String get deleteGuide => 'Delete Guide';

  @override
  String areYouSureYouWantToDelete(Object title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String guideDeleted(Object title) {
    return 'Guide \"$title\" deleted';
  }

  @override
  String get sendNotification => 'Send Notification';

  @override
  String get createAndScheduleNotificationsForUsers =>
      'Create and schedule notifications for users';

  @override
  String get notificationType => 'Notification Type';

  @override
  String get body => 'Body';

  @override
  String get linkUrlOptional => 'Link URL (Optional)';

  @override
  String get targetUsers => 'Target Users';

  @override
  String get selectWhichUserRolesWillReceiveThisNotification =>
      'Select which user roles will receive this notification';

  @override
  String get scheduling => 'Scheduling';

  @override
  String get selectNotificationType => 'Select notification type';

  @override
  String get reminder => 'Reminder';

  @override
  String get offerPromotional => 'Offer / Promotional';

  @override
  String get adminNotification => 'Admin Notification';

  @override
  String get none => 'None';

  @override
  String get notificationTitle => 'Notification Title';

  @override
  String get enterNotificationTitle => 'Enter notification title';

  @override
  String get titleCannotExceed50Characters =>
      'Title cannot exceed 50 characters';

  @override
  String get notificationBody => 'Notification Body';

  @override
  String get enterNotificationMessageHtmlSupported =>
      'Enter notification message (HTML supported)';

  @override
  String get bodyIsRequired => 'Body is required';

  @override
  String get bodyCannotExceed1000Characters =>
      'Body cannot exceed 1000 characters';

  @override
  String get pleaseEnterAValidUrl => 'Please enter a valid URL';

  @override
  String get guests => 'Guests';

  @override
  String get unverified => 'Unverified';

  @override
  String get vip => 'VIP';

  @override
  String get moderators => 'Moderators';

  @override
  String get administrators => 'Administrators';

  @override
  String get owners => 'Owners';

  @override
  String get banned => 'Banned';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get scheduleForFuture => 'Schedule for future';

  @override
  String scheduledFor(Object formatScheduledDateTime) {
    return 'Scheduled for: $formatScheduledDateTime';
  }

  @override
  String get notificationWillBeSentImmediately =>
      'Notification will be sent immediately';

  @override
  String get selectDate => 'Select Date';

  @override
  String get selectTime => 'Select Time';

  @override
  String get reset => 'Reset';

  @override
  String get scheduleNotification => 'Schedule Notification';

  @override
  String get pleaseSelectAtLeastOneUserRole =>
      'Please select at least one user role';

  @override
  String get pleaseSelectBothDateAndTimeForScheduledNotification =>
      'Please select both date and time for scheduled notification';

  @override
  String get scheduledDateAndTimeMustBeInTheFuture =>
      'Scheduled date and time must be in the future';

  @override
  String get noUsersFoundWithTheSelectedRoles =>
      'No users found with the selected roles';

  @override
  String user3(Object error, Object userData) {
    return 'User $userData: $error';
  }

  @override
  String notificationScheduledSuccessfullyForUserS(Object successCount) {
    return 'Notification scheduled successfully for $successCount user(s)!';
  }

  @override
  String notificationSentSuccessfullyToUserS(Object successCount) {
    return 'Notification sent successfully to $successCount user(s)!';
  }

  @override
  String notificationSentToUserSButFailedForUser(
    Object failureCount,
    Object successCount,
  ) {
    return 'Notification sent to $successCount user(s), but failed for $failureCount user(s)';
  }

  @override
  String failedToSendNotificationsErrors(Object errors) {
    return 'Failed to send notifications. Errors: $errors';
  }

  @override
  String errorSendingNotifications(Object error) {
    return 'Error sending notifications: $error';
  }

  @override
  String get addPart => 'Add Part';

  @override
  String get searchParts => 'Search parts...';

  @override
  String get searchPartsByNameBrandOrModel =>
      'Search parts by name, brand, or model...';

  @override
  String get noComponentsFound => 'No components found';

  @override
  String get unableToLoadComponentsPleaseTryAgain =>
      'Unable to load components. Please try again.';

  @override
  String get totalComponents => 'Total Components';

  @override
  String get types => 'Types';

  @override
  String get withReleaseDate => 'With Release Date';

  @override
  String page3(Object currentPage, Object totalPages) {
    return 'Page $currentPage / $totalPages';
  }

  @override
  String get partName => 'Part Name';

  @override
  String get release => 'Release';

  @override
  String get memory => 'Memory';

  @override
  String get psu => 'PSU';

  @override
  String get unnamedComponent => 'Unnamed Component';

  @override
  String manufacturer2(Object manufacturer) {
    return 'Manufacturer: $manufacturer';
  }

  @override
  String release2(Object release) {
    return 'Release: $release';
  }

  @override
  String parts2(Object numberOfParts) {
    return 'Parts: $numberOfParts';
  }

  @override
  String showingComponentsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Showing $start-$end components (Page $currentPage$hasMore)';
  }

  @override
  String get noComponents => 'No components';

  @override
  String get deleteComponent => 'Delete Component';

  @override
  String get componentDeletedSuccessfully => 'Component deleted successfully';

  @override
  String get editComponent => 'Edit Component';

  @override
  String componentId3(Object id) {
    return 'Component ID: $id...';
  }

  @override
  String type2(Object componentType) {
    return 'Type: $componentType';
  }

  @override
  String get componentUpdatedSuccessfully => 'Component updated successfully';

  @override
  String get name => 'Name';

  @override
  String failedToLoadQuizData(Object error) {
    return 'Failed to load quiz data\n$error';
  }

  @override
  String get addQuestion => 'Add Question';

  @override
  String get noQuizQuestionsFound => 'No quiz questions found.';

  @override
  String get followUpQuestion => 'Follow-up question';

  @override
  String get editQuestion => 'Edit question';

  @override
  String get deleteQuestion => 'Delete question';

  @override
  String get editQuestion2 => 'Edit Question';

  @override
  String get question => 'Question';

  @override
  String get followUpAnswerOptional => 'Follow-up answer (optional)';

  @override
  String get noParentPrimaryQuestion => 'No parent (primary question)';

  @override
  String get questionTextIsRequired => 'Question text is required';

  @override
  String get questionCreated => 'Question created';

  @override
  String get questionUpdated => 'Question updated';

  @override
  String operationFailed(Object error) {
    return 'Operation failed: $error';
  }

  @override
  String get addAnswer => 'Add Answer';

  @override
  String get editAnswer => 'Edit Answer';

  @override
  String get answer => 'Answer';

  @override
  String get answerCannotBeEmpty => 'Answer cannot be empty';

  @override
  String get answerCreated => 'Answer created';

  @override
  String get couldNotEditAnswerPleaseRefreshAndTryAgain =>
      'Could not edit answer. Please refresh and try again.';

  @override
  String get answerUpdated => 'Answer updated';

  @override
  String get deletingThisQuestionWillAlsoRemoveItsAnswersContinue =>
      'Deleting this question will also remove its answers. Continue?';

  @override
  String get questionDeleted => 'Question deleted';

  @override
  String failedToDeleteQuestion(Object error) {
    return 'Failed to delete question: $error';
  }

  @override
  String get deleteAnswer => 'Delete answer';

  @override
  String get areYouSureYouWantToDeleteThisAnswer =>
      'Are you sure you want to delete this answer?';

  @override
  String get couldNotFindThisAnswerPleaseRefreshAndTry =>
      'Could not find this answer. Please refresh and try again.';

  @override
  String get answerDeleted => 'Answer deleted';

  @override
  String failedToDeleteAnswer(Object error) {
    return 'Failed to delete answer: $error';
  }

  @override
  String failedToRefreshQuizData(Object error) {
    return 'Failed to refresh quiz data: $error';
  }

  @override
  String get noAnswersDefinedForThisQuestionYet =>
      'No answers defined for this question yet.';

  @override
  String created2(Object createdAt) {
    return 'Created $createdAt';
  }

  @override
  String get editAnswer2 => 'Edit answer';

  @override
  String get quickAddAnswers => 'Quick add answers';

  @override
  String get enterAnswer => 'Enter answer';

  @override
  String get add => 'Add';

  @override
  String get bulkAddAnswers => 'Bulk add answers';

  @override
  String get answerCannotBeEmpty2 => 'Answer cannot be empty.';

  @override
  String get answerAdded => 'Answer added';

  @override
  String failedToAddAnswer(Object error) {
    return 'Failed to add answer: $error';
  }

  @override
  String get enterOneAnswerPerLine => 'Enter one answer per line.';

  @override
  String get exampleGamingOnUltraStreamingSetupVideoEditingWorkhorse =>
      'Example:\nGaming on ultra\nStreaming setup\nVideo editing workhorse';

  @override
  String get pleaseEnterAtLeastOneAnswer => 'Please enter at least one answer.';

  @override
  String get addAll => 'Add All';

  @override
  String answersAdded(Object count) {
    return '$count answers added';
  }

  @override
  String failedToAddAnswers(Object error) {
    return 'Failed to add answers: $error';
  }

  @override
  String get unknownServerError => 'Unknown server error';

  @override
  String get settingsSavedSuccessfully => 'Settings saved successfully!';

  @override
  String failedToSaveSettings(Object error) {
    return 'Failed to save settings: $error';
  }

  @override
  String get systemThemeIsHandledByTheApplicationBackendTheme =>
      'System theme is handled by the application. Backend theme unchanged.';

  @override
  String get themeUpdatedSuccessfully => 'Theme updated successfully!';

  @override
  String failedToUpdateTheme(Object error) {
    return 'Failed to update theme: $error';
  }

  @override
  String get cacheClearedSuccessfully => 'Cache cleared successfully!';

  @override
  String failedToClearCache(Object error) {
    return 'Failed to clear cache: $error';
  }

  @override
  String get resetSettings => 'Reset Settings';

  @override
  String get areYouSureYouWantToResetAllSettings =>
      'Are you sure you want to reset all settings to default values?';

  @override
  String get settingsResetToDefaultValues => 'Settings reset to default values';

  @override
  String errorLoadingSettings(Object error) {
    return 'Error loading settings: $error';
  }

  @override
  String get saving => 'Saving...';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get pleaseLogInToAccessSettings => 'Please log in to access settings';

  @override
  String get generalSettings => 'General Settings';

  @override
  String get enableDesktopNotifications => 'Enable desktop notifications';

  @override
  String get emailAlerts => 'Email Alerts';

  @override
  String get receiveEmailNotificationsForImportantEvents =>
      'Receive email notifications for important events';

  @override
  String get accountInformation => 'Account Information';

  @override
  String get role => 'Role';

  @override
  String get systemSettings => 'System Settings';

  @override
  String get clearCache => 'Clear Cache';

  @override
  String get clearApplicationCacheAndTemporaryFiles =>
      'Clear application cache and temporary files';

  @override
  String get systemInformation => 'System Information';

  @override
  String get viewSystemInformationAndVersion =>
      'View system information and version';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get resetAllSettings => 'Reset All Settings';

  @override
  String get restoreAllSettingsToDefaultValues =>
      'Restore all settings to default values';

  @override
  String get selectApplicationTheme => 'Select application theme';

  @override
  String get appVersion => 'App Version';

  @override
  String get flutterVersion => 'Flutter Version';

  @override
  String get platform => 'Platform';

  @override
  String get web => 'Web';

  @override
  String get buildDate => 'Build Date';

  @override
  String get addTag => 'Add Tag';

  @override
  String get searchTags => 'Search tags...';

  @override
  String get searchTagsByNameOrDescription =>
      'Search tags by name or description...';

  @override
  String get noTagsFound => 'No tags found';

  @override
  String get unableToLoadTagsPleaseTryAgain =>
      'Unable to load tags. Please try again.';

  @override
  String get totalTags => 'Total Tags';

  @override
  String get tagName => 'Tag Name';

  @override
  String get description2 => 'Description';

  @override
  String get created3 => 'Created';

  @override
  String showingTagsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Showing $start-$end tags (Page $currentPage$hasMore)';
  }

  @override
  String get noTags => 'No tags';

  @override
  String get addNewTag => 'Add New Tag';

  @override
  String get tagNameCannotBeEmpty => 'Tag name cannot be empty';

  @override
  String get tagAddedSuccessfully => 'Tag added successfully';

  @override
  String get editTag => 'Edit Tag';

  @override
  String get tagUpdatedSuccessfully => 'Tag updated successfully';

  @override
  String get deleteTag => 'Delete Tag';

  @override
  String get tagDeletedSuccessfully => 'Tag deleted successfully';

  @override
  String get searchUsers => 'Search users...';

  @override
  String get searchUsersByNameEmailOrId =>
      'Search users by name, email, or ID...';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get unableToLoadUsersPleaseTryAgain =>
      'Unable to load users. Please try again.';

  @override
  String get totalUsers => 'Total Users';

  @override
  String get activeUsers => 'Active Users';

  @override
  String get bannedUsers => 'Banned Users';

  @override
  String get newThisMonth => 'New This Month';

  @override
  String get joined => 'Joined';

  @override
  String get posts => 'Posts';

  @override
  String get unban => 'Unban';

  @override
  String get ban => 'Ban';

  @override
  String get banUser => 'Ban User';

  @override
  String banLogin(Object login) {
    return 'Ban $login?';
  }

  @override
  String get permanentBan => 'Permanent ban';

  @override
  String get selectBanExpiryDate => 'Select ban expiry date';

  @override
  String expires(Object selectedDate) {
    return 'Expires: $selectedDate';
  }

  @override
  String get userBannedSuccessfully => 'User banned successfully';

  @override
  String get unbanUser => 'Unban User';

  @override
  String areYouSureYouWantToUnban(Object login) {
    return 'Are you sure you want to unban $login?';
  }

  @override
  String get userUnbannedSuccessfully => 'User unbanned successfully';

  @override
  String get deleteUser => 'Delete User';

  @override
  String areYouSureYouWantToDeleteThisAction3(Object login) {
    return 'Are you sure you want to delete $login? This action cannot be undone.';
  }

  @override
  String get userDeletedSuccessfully => 'User deleted successfully';

  @override
  String joined2(Object registeredAt) {
    return 'Joined: $registeredAt';
  }

  @override
  String builds2(Object buildsCount) {
    return 'Builds: $buildsCount';
  }

  @override
  String posts2(Object postsCount) {
    return 'Posts: $postsCount';
  }

  @override
  String showingUsersPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Showing $start-$end users (Page $currentPage$hasMore)';
  }

  @override
  String get noUsers => 'No users';

  @override
  String get orContinueWith => 'or continue with';

  @override
  String get passwordChangedSuccessfully => 'Password changed successfully!';

  @override
  String get pleaseSignInToChangeYourPassword =>
      'Please sign in to change your password';

  @override
  String get changeYourPassword => 'Change Your Password';

  @override
  String get enterYourCurrentPasswordAndChooseANewOne =>
      'Enter your current password and choose a new one';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get enterYourCurrentPassword => 'Enter your current password';

  @override
  String get pleaseEnterYourCurrentPassword =>
      'Please enter your current password';

  @override
  String get passwordMustBeAtLeast8Characters =>
      'Password must be at least 8 characters';

  @override
  String get newPassword => 'New Password';

  @override
  String get enterYourNewPassword => 'Enter your new password';

  @override
  String get pleaseEnterANewPassword => 'Please enter a new password';

  @override
  String get newPasswordMustBeDifferentFromCurrentPassword =>
      'New password must be different from current password';

  @override
  String get confirmNewPassword => 'Confirm New Password';

  @override
  String get confirmYourNewPassword => 'Confirm your new password';

  @override
  String get pleaseConfirmYourNewPassword => 'Please confirm your new password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get passwordRequirements => 'Password Requirements:';

  @override
  String get atLeast8CharactersLongMustBeDifferentFrom =>
      '• At least 8 characters long\n• Must be different from current password\n• Use a combination of letters, numbers, and symbols for better security';

  @override
  String get unableToLoadUserDataPleaseTryAgain =>
      'Unable to load user data. Please try again.';

  @override
  String get confirmingYourRegistration => 'Confirming your registration...';

  @override
  String get registrationConfirmed => 'Registration Confirmed!';

  @override
  String get yourAccountHasBeenSuccessfullyConfirmedRedirectingToLogin =>
      'Your account has been successfully confirmed! Redirecting to login...';

  @override
  String get registrationFailed => 'Registration Failed';

  @override
  String get anErrorOccurredWhileConfirmingYourRegistrationPleaseTry =>
      'An error occurred while confirming your registration. Please try again or contact support.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get setNewPassword => 'Set New Password';

  @override
  String get pleaseEnterYourNewPasswordBelowMakeSureIts =>
      'Please enter your new password below. Make sure it\'s secure.';

  @override
  String get resetInformation => 'Reset Information:';

  @override
  String userId2(Object savedUserId) {
    return 'User ID: $savedUserId';
  }

  @override
  String token(Object savedToken) {
    return 'Token: $savedToken...';
  }

  @override
  String get passwordMustBeAtLeast6Characters =>
      'Password must be at least 6 characters';

  @override
  String get resetting => 'Resetting...';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get invalidOrMissingResetTokenTheResetLinkMay =>
      'Invalid or missing reset token. The reset link may have expired or is invalid. Please request a new password reset link.';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get noWorriesEnterYourEmailAddressAndWellSend =>
      'No worries! Enter your email address and we\'ll send you a link to reset your password.';

  @override
  String get secureReset => 'Secure Reset';

  @override
  String get wellSendYouASecureLinkToResetYour =>
      'We\'ll send you a secure link to reset your password';

  @override
  String get emailVerification => 'Email Verification';

  @override
  String get checkYourInboxForThePasswordResetLink =>
      'Check your inbox for the password reset link';

  @override
  String get safeSecure => 'Safe & Secure';

  @override
  String get yourAccountSecurityIsOurTopPriority =>
      'Your account security is our top priority';

  @override
  String get enterYourEmailToReceiveAResetLink =>
      'Enter your email to receive a reset link';

  @override
  String get emailAddress => 'Email address';

  @override
  String get pleaseEnterYourEmailAddress => 'Please enter your email address';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Please enter a valid email address';

  @override
  String get backToLogin => 'Back to Login';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get buildYourDreamPcWithOurComprehensivePlatformJoin =>
      'Build your dream PC with our comprehensive platform.\nJoin thousands of PC enthusiasts and share your builds.';

  @override
  String get lightningFast => 'Lightning Fast';

  @override
  String get quickAccessToAllYourBuilds => 'Quick access to all your builds';

  @override
  String get communityDriven => 'Community Driven';

  @override
  String get connectWithPcBuildingEnthusiasts =>
      'Connect with PC building enthusiasts';

  @override
  String get securePrivate => 'Secure & Private';

  @override
  String get yourDataIsSafeWithUs => 'Your data is safe with us';

  @override
  String get welcomeBack2 => 'Welcome Back';

  @override
  String get usernameOrEmail => 'Username or Email';

  @override
  String get usernameOrEmailIsRequired => 'Username or Email is required';

  @override
  String get password => 'Password';

  @override
  String get passwordIsRequired => 'Password is required';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPassword2 => 'Forgot password?';

  @override
  String get privacyAndTerms => 'Privacy and Terms';

  @override
  String get toProvideYouWithTheBestExperienceWeUse =>
      'To provide you with the best experience, we use your data to:';

  @override
  String get saveYourPcBuildsAndPersonalPreferences =>
      '• Save your PC builds and personal preferences.';

  @override
  String get personalizeContentAndSuggestions =>
      '• Personalize content and suggestions.';

  @override
  String get ensureTheSecurityOfOurPlatform =>
      '• Ensure the security of our platform.';

  @override
  String get weAlsoUseCookiesAndSimilarTechnologiesToHelp =>
      'We also use cookies and similar technologies to help us understand how you use our service. By clicking \"Accept\", you agree to our use of this data as described in our full Privacy Policy.';

  @override
  String get reject => 'Reject';

  @override
  String get accept => 'Accept';

  @override
  String get female => 'Female';

  @override
  String get male => 'Male';

  @override
  String get other => 'Other';

  @override
  String get preferNotToSay => 'Prefer not to say';

  @override
  String get joinOurCommunity => 'Join Our Community!';

  @override
  String get createYourAccountAndStartBuildingAmazingPCsShare =>
      'Create your account and start building amazing PCs.\nShare your builds, connect with enthusiasts, and get expert advice.';

  @override
  String get createBuilds => 'Create Builds';

  @override
  String get saveAndShareYourPcConfigurations =>
      'Save and share your PC configurations';

  @override
  String get joinCommunity => 'Join Community';

  @override
  String get getExpertAdvice => 'Get Expert Advice';

  @override
  String get learnFromExperiencedBuilders => 'Learn from experienced builders';

  @override
  String get createAccount => 'Create Account';

  @override
  String get joinKazabuildAndStartBuilding =>
      'Join KAZABUILD and start building';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get phoneNumberOptional => 'Phone Number (Optional)';

  @override
  String get birthDate => 'Birth Date';

  @override
  String get gender => 'Gender';

  @override
  String get addressOptional => 'Address (Optional)';

  @override
  String get countryOptional => 'Country (Optional)';

  @override
  String get cityOptional => 'City (Optional)';

  @override
  String get streetOptional => 'Street (Optional)';

  @override
  String get streetNo => 'Street No.';

  @override
  String get alreadyHaveAnAccount => 'Already have an account?';

  @override
  String get logIn => 'Log in';

  @override
  String get youMustAcceptTheTermsAndPrivacyPolicyTo =>
      'You must accept the terms and privacy policy to continue.';

  @override
  String pleaseCheckYourEmailToConfirmYourRegistration(Object successMessage) {
    return '$successMessage Please check your email to confirm your registration.';
  }

  @override
  String get byContinuingYouAgreeToOur => 'By continuing, you agree to our ';

  @override
  String get termsAndPrivacyPolicy => 'Terms and Privacy Policy';

  @override
  String get buildImageOptional => 'Build Image (Optional)';

  @override
  String get selectImage => 'Select Image';

  @override
  String get removeImage => 'Remove Image';

  @override
  String get clearAllComponents => 'Clear All Components';

  @override
  String get areYouSureYouWantToRemoveAllSelected =>
      'Are you sure you want to remove all selected components from your build?';

  @override
  String get clearAll => 'Clear All';

  @override
  String get allComponentsCleared => 'All components cleared';

  @override
  String get selectedComponentHasNoIdTryAnother =>
      'Selected component has no ID. Try another.';

  @override
  String failedToPublishBuild(Object error) {
    return 'Failed to publish build: $error';
  }

  @override
  String get pleaseLogInToPublishYourBuild =>
      'Please log in to publish your build.';

  @override
  String get pleaseAddAtLeastOneComponentToYourBuild =>
      'Please add at least one component to your build before posting.';

  @override
  String get buildSuccessfullyPublished => 'Build successfully published';

  @override
  String get componentProductPrice => '**Component** | **Product** | **Price**';

  @override
  String get invalidBuildLink => 'Invalid build link';

  @override
  String get saveBuildToGenerateLink => 'Save build to generate link';

  @override
  String get buildLinkCopied => 'Build link copied!';

  @override
  String get markup => 'Markup:';

  @override
  String get redditMarkup => 'Reddit Markup';

  @override
  String get redditMarkupCopied => 'Reddit markup copied!';

  @override
  String get textMarkup => 'Text Markup';

  @override
  String get textFormatCopied => 'Text format copied!';

  @override
  String get newBuild => 'New Build';

  @override
  String estW(Object estimatedWattage) {
    return 'Est: ${estimatedWattage}W';
  }

  @override
  String get totalPrice => 'TOTAL PRICE';

  @override
  String get saveList => 'Save List';

  @override
  String get share => 'Share';

  @override
  String get shareToExplore => 'Share to Explore';

  @override
  String get change => 'Change';

  @override
  String get remove => 'Remove';

  @override
  String addName(Object name) {
    return 'Add $name';
  }

  @override
  String get component => 'COMPONENT';

  @override
  String get selection => 'SELECTION';

  @override
  String get price2 => 'PRICE';

  @override
  String cores(Object coreTotal, Object socketType) {
    return '$coreTotal Cores • $socketType';
  }

  @override
  String get unknownUser => 'Unknown User';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get imageLinkCopiedToClipboard => 'Image link copied to clipboard';

  @override
  String get maximum5ImagesAllowedOnlyFirst5WillBe =>
      'Maximum 5 images allowed. Only first 5 will be uploaded.';

  @override
  String failedToPickImages(Object error) {
    return 'Failed to pick images: $error';
  }

  @override
  String commentPostedButImagesFailed(Object error) {
    return 'Comment posted but images failed: $error';
  }

  @override
  String failedToPostComment(Object error) {
    return 'Failed to post comment: $error';
  }

  @override
  String get shareYourThoughtsAboutThisBuildYouCanAlso =>
      'Share your thoughts about this build. You can also attach up to 5 images. Press Enter to submit.';

  @override
  String get addImages => 'Add images';

  @override
  String get copy => 'Copy';

  @override
  String get reply => 'Reply';

  @override
  String get copyImageLink => 'Copy image link';

  @override
  String get unauthorized => 'Unauthorized';

  @override
  String get unableToLoadBuildInformation =>
      'Unable to load build information.';

  @override
  String get youCanOnlyEditYourOwnBuilds =>
      'You can only edit your own builds.';

  @override
  String get goBack => 'Go Back';

  @override
  String get editBuild => 'Edit Build';

  @override
  String get enterBuildName2 => 'Enter build name';

  @override
  String get enterDescription => 'Enter description';

  @override
  String get draft => 'Draft';

  @override
  String get errorLoadingBuild => 'Error loading build';

  @override
  String get buildNameIsRequired => 'Build name is required';

  @override
  String get buildNameMustBeAtLeast3Characters =>
      'Build name must be at least 3 characters';

  @override
  String get successfullySaved => 'Successfully saved';

  @override
  String failedToUpdateBuild(Object error) {
    return 'Failed to update build: $error';
  }

  @override
  String get addComponent => 'Add Component';

  @override
  String get noComponentsAddedYetClickAddComponentToAdd =>
      'No components added yet. Click \"Add Component\" to add components to your build.';

  @override
  String get removeComponent => 'Remove component';

  @override
  String get selectComponentType => 'Select Component Type';

  @override
  String get componentAddedSuccessfully => 'Component added successfully';

  @override
  String failedToAddComponent(Object error) {
    return 'Failed to add component: $error';
  }

  @override
  String get removeComponent2 => 'Remove Component';

  @override
  String get areYouSureYouWantToRemoveThisComponent =>
      'Are you sure you want to remove this component from the build?';

  @override
  String get componentRemovedSuccessfully => 'Component removed successfully';

  @override
  String failedToRemoveComponent(Object error) {
    return 'Failed to remove component: $error';
  }

  @override
  String get dateRange => 'Date Range';

  @override
  String get last7Days => 'Last 7 Days';

  @override
  String get last30Days => 'Last 30 Days';

  @override
  String get last3Months => 'Last 3 Months';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get mb => 'MB';

  @override
  String get ram => 'RAM';

  @override
  String get ssd => 'SSD';

  @override
  String get fan => 'Fan';

  @override
  String get loadingComponents => 'Loading components...';

  @override
  String get showLess => 'Show less';

  @override
  String get errorLoadingPosts => 'Error loading posts';

  @override
  String mAgo(Object inMinutes) {
    return '${inMinutes}m ago';
  }

  @override
  String hAgo(Object inHours) {
    return '${inHours}h ago';
  }

  @override
  String dAgo(num inDays) {
    String _temp0 = intl.Intl.pluralLogic(
      inDays,
      locale: localeName,
      other: '${inDays}d ago',
    );
    return '$_temp0';
  }

  @override
  String moAgo(Object months) {
    return '${months}mo ago';
  }

  @override
  String yAgo(num years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '${years}y ago',
    );
    return '$_temp0';
  }

  @override
  String get communityForum => 'COMMUNITY FORUM';

  @override
  String get communityHub => 'Community Hub';

  @override
  String get connectShareAndLearnFromFellowPcBuildingEnthusiasts =>
      'Connect, share, and learn from fellow PC building enthusiasts';

  @override
  String get searchForTopics => 'Search for topics...';

  @override
  String get tryAdjustingYourFilters => 'Try adjusting your filters';

  @override
  String get generalDiscussion => 'General Discussion';

  @override
  String errorLoadingPost2(Object error) {
    return 'Error loading post: $error';
  }

  @override
  String checkOutMyNewBuild(Object name) {
    return 'Check out my new build: $name';
  }

  @override
  String iJustFinishedPlanningMyNewPcBuildAnd(Object description, Object name) {
    return 'I just finished planning my new PC build and wanted to share it with the community!\n\n**Build Name:** $name\n**Description:** $description\n\nLet me know what you think!';
  }

  @override
  String get youMustBeLoggedInToPost => 'You must be logged in to post.';

  @override
  String get success => 'Success!';

  @override
  String get yourPostHasBeenUpdatedSuccessfully =>
      'Your post has been updated successfully!';

  @override
  String get ok => 'OK';

  @override
  String get yourPostHasBeenCreatedSuccessfully =>
      'Your post has been created successfully!';

  @override
  String failedToCreatePost(Object error) {
    return 'Failed to create post: $error';
  }

  @override
  String get editPost => 'Edit Post';

  @override
  String get updateYourPostContent => 'Update your post content';

  @override
  String get shareYourThoughtsWithTheCommunity =>
      'Share your thoughts with the community';

  @override
  String get enterACatchyTitleForYourPost =>
      'Enter a catchy title for your post...';

  @override
  String get chooseAClearAndDescriptiveTitleThatSummarizesYour =>
      'Choose a clear and descriptive title that summarizes your post';

  @override
  String get titleCannotBeEmpty => 'Title cannot be empty';

  @override
  String get content => 'Content';

  @override
  String get writeYourPostContentHere => 'Write your post content here...';

  @override
  String get shareYourThoughtsQuestionsOrExperiencesYouCanAlso =>
      'Share your thoughts, questions, or experiences. You can also attach images below.';

  @override
  String get contentCannotBeEmpty => 'Content cannot be empty';

  @override
  String get attachImages => 'Attach Images';

  @override
  String get addImages2 => 'Add Images';

  @override
  String get updatePost => 'Update Post';

  @override
  String get submitPost => 'Submit Post';

  @override
  String get postIdIsRequired => 'Post ID is required';

  @override
  String get discussion => 'Discussion';

  @override
  String get unableToLoadPostPleaseTryAgain =>
      'Unable to load post. Please try again.';

  @override
  String get loadMore => 'Load More';

  @override
  String get linkedBuild => 'Linked Build';

  @override
  String get loginRequired => 'Login required';

  @override
  String error3(Object error) {
    return 'Error: $error';
  }

  @override
  String get logInToReply => 'Log in to reply';

  @override
  String get writeAReply => 'Write a reply...';

  @override
  String get shareYourThoughtsOrReplyToOtherCommentsYou =>
      'Share your thoughts or reply to other comments. You can attach images. Press Enter to submit.';

  @override
  String get specification => 'Specification:';

  @override
  String pricePin(Object totalPrice) {
    return 'Price: $totalPrice PLN';
  }

  @override
  String get priceNA => 'Price: N/A';

  @override
  String get showMore => 'Show more';

  @override
  String get ourMission => 'Our Mission';

  @override
  String get atKazaBuildOurMissionIsToDemystifyThe =>
      'At Kaza Build, our mission is to demystify the process of building a personal computer. We believe that everyone, from seasoned enthusiasts to absolute beginners, should have the power to create a machine perfectly tailored to their needs without the usual hassle. Our platform provides intuitive tools, comprehensive compatibility checks, and a vibrant community to guide you every step of the way.';

  @override
  String get meetTheTeam => 'Meet the Team';

  @override
  String get founder => 'Founder';

  @override
  String get ourStory => 'Our Story';

  @override
  String get kazaBuildStartedAsAPassionProjectAmongA =>
      'Kaza Build started as a passion project among a group of friends tired of the confusing and often frustrating experience of picking PC parts. We envisioned a smarter, more user-friendly platform that could prevent compatibility errors and help users find the best components for their budget. From a simple spreadsheet to a full-fledged application, our goal has remained the same: to empower builders and foster a community of creators.';

  @override
  String get buildingYourDreamPcSimplified =>
      'Building Your Dream PC, Simplified.';

  @override
  String get stillHaveQuestions => 'Still have questions?';

  @override
  String get ifYouCouldntFindTheAnswerYoureLookingFor =>
      'If you couldn\'t find the answer you\'re looking for, please contact our support team or visit our feedback page.';

  @override
  String get whatIsKazaBuild => 'What is KazaBuild?';

  @override
  String get kazabuildIsAComprehensivePcBuildingPlatformThatHelps =>
      'KazaBuild is a comprehensive PC building platform that helps you plan, build, and share your custom PC configurations. You can browse components, check compatibility, create builds, and get recommendations based on your needs.';

  @override
  String get toCreateABuildNavigateToTheBuildNow =>
      'To create a build, navigate to the \"Build Now\" page from the main menu. You can add components by category (CPU, GPU, RAM, etc.), and our system will automatically check compatibility between components. Once you\'re satisfied with your build, you can save it and share it with the community.';

  @override
  String get howDoesComponentCompatibilityCheckingWork =>
      'How does component compatibility checking work?';

  @override
  String
  get kazabuildAutomaticallyChecksCompatibilityBetweenComponentsAsYouAdd =>
      'KazaBuild automatically checks compatibility between components as you add them to your build. The system verifies socket compatibility for CPUs and motherboards, RAM compatibility, power supply requirements, case size constraints, and other technical specifications to ensure your build will work together.';

  @override
  String get weStriveToKeepOurComponentDatabaseAsCurrent =>
      'We strive to keep our component database as current as possible. Prices are updated regularly, but we recommend checking with retailers for the most current pricing before making a purchase. Prices may vary by region and availability.';

  @override
  String get yesOnceYouCreateABuildYouCanPublish =>
      'Yes! Once you create a build, you can publish it to the community. Other users can view your builds, rate them, and get inspiration for their own projects. You can also keep builds private if you prefer.';

  @override
  String get isKazaBuildFreeToUse => 'Is KazaBuild free to use?';

  @override
  String get yesKazaBuildIsCompletelyFreeToUseYouCan =>
      'Yes, KazaBuild is completely free to use. You can create unlimited builds, browse components, participate in forums, and access all features without any cost.';

  @override
  String get howDoIFindSimilarBuildsToMine =>
      'How do I find similar builds to mine?';

  @override
  String get youCanBrowseTheExploreBuildsSectionToSee =>
      'You can browse the \"Explore Builds\" section to see builds shared by the community. Use filters to find builds with similar components, price ranges, or use cases. You can also search by tags or component types.';

  @override
  String get absolutelyYouCanCreateAndSaveAsManyBuilds =>
      'Absolutely! You can create and save as many builds as you want. Each build is saved to your profile, and you can access, edit, or delete them at any time from your profile page.';

  @override
  String get whatIfINeedHelpChoosingComponents =>
      'What if I need help choosing components?';

  @override
  String get kazabuildOffersSeveralResourcesToHelpYouUseOur =>
      'KazaBuild offers several resources to help you: use our Quiz feature to get personalized recommendations based on your needs, browse our Guides section for detailed information, or participate in the Forums to ask questions and get advice from the community.';

  @override
  String get howDoIUpdateOrDeleteABuild => 'How do I update or delete a build?';

  @override
  String get youCanManageYourBuildsFromYourProfilePage =>
      'You can manage your builds from your profile page. Click on any of your saved builds to view details, make changes, or delete it. Published builds can be edited or unpublished at any time.';

  @override
  String get suggestion => 'Suggestion';

  @override
  String get bugReport => 'Bug Report';

  @override
  String get weValueYourFeedback => 'We Value Your Feedback';

  @override
  String get helpUsImproveKazaBuildBySharingYourThoughts =>
      'Help us improve Kaza Build by sharing your thoughts.';

  @override
  String get whatKindOfFeedbackIsThis => 'What kind of feedback is this?';

  @override
  String get enterYourFullNameOrUsername => 'Enter your full name or username';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get wellUseThisToRespondToYourFeedback =>
      'We\'ll use this to respond to your feedback';

  @override
  String get subject => 'Subject';

  @override
  String get briefSummaryOfYourFeedbackEGBugReport =>
      'Brief summary of your feedback (e.g., \"Bug Report\", \"Feature Request\")';

  @override
  String get message => 'Message';

  @override
  String get provideDetailedInformationAboutYourFeedbackSuggestionsOrIssues =>
      'Provide detailed information about your feedback, suggestions, or issues';

  @override
  String get rateYourExperience => 'Rate your experience';

  @override
  String get requiredText => 'Required';

  @override
  String get pleaseGiveARating => 'Please give a rating!';

  @override
  String get pleaseLoginFirst => 'Please login first.';

  @override
  String get successfullySent => 'Successfully Sent';

  @override
  String get yourFeedbackHasBeenSuccessfullySentThankYou =>
      'Your feedback has been successfully sent.\nThank you!';

  @override
  String get submitFeedback => 'SUBMIT FEEDBACK';

  @override
  String get failedToLoad => 'Failed to load';

  @override
  String get failedToLoadImage => 'Failed to load image';

  @override
  String failedToUploadImages(Object error) {
    return 'Failed to upload images: $error';
  }

  @override
  String get image => '📷 Image';

  @override
  String get deleteMessage => 'Delete Message';

  @override
  String get areYouSureYouWantToDeleteThisMessage =>
      'Are you sure you want to delete this message? This action cannot be undone.';

  @override
  String get messageDeletedSuccessfully2 => 'Message deleted successfully';

  @override
  String get editMessage => 'Edit Message';

  @override
  String get enterMessage => 'Enter message...';

  @override
  String get messageUpdatedSuccessfully2 => 'Message updated successfully';

  @override
  String get pleaseLogInToViewMessages => 'Please log in to view messages';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get areYouSureYouWantToDeleteThisMessage2 =>
      'Are you sure you want to delete this message?';

  @override
  String get typeAMessage => 'Type a message...';

  @override
  String get goToLogin => 'Go to Login';

  @override
  String get newMessage => 'New Message';

  @override
  String get startAConversationByMessagingAnotherUser =>
      'Start a conversation by messaging another user';

  @override
  String get noMessages => 'No messages';

  @override
  String get loadingUser => 'Loading user...';

  @override
  String get errorLoadingReceivedMessages => 'Error loading received messages';

  @override
  String get errorLoadingSentMessages => 'Error loading sent messages';

  @override
  String get errorLoadingUsers => 'Error loading users';

  @override
  String get noUsersMatchYourSearch => 'No users match your search';

  @override
  String get previousPage => 'Previous page';

  @override
  String get nextPage => 'Next page';

  @override
  String get pleaseLogInToViewYourNotifications =>
      'Please log in to view your notifications.';

  @override
  String errorLoadingNotifications(Object error) {
    return 'Error loading notifications: $error';
  }

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get noNotificationsMatchYourSearch =>
      'No notifications match your search';

  @override
  String get markAsUnread => 'Mark as unread';

  @override
  String get markAsRead => 'Mark as read';

  @override
  String get deleteNotification => 'Delete Notification';

  @override
  String get areYouSureYouWantToDeleteThisNotification =>
      'Are you sure you want to delete this notification?';

  @override
  String get notificationDeleted => 'Notification deleted';

  @override
  String get offer => 'Offer';

  @override
  String get errorLoadingFilters => 'Error loading filters';

  @override
  String enter(Object label) {
    return 'Enter $label...';
  }

  @override
  String get noOptionsAvailable => 'No options available';

  @override
  String selected(Object count) {
    return '$count selected';
  }

  @override
  String search(Object label) {
    return 'Search $label...';
  }

  @override
  String get cpuSpecifications => 'CPU Specifications';

  @override
  String get gpuSpecifications => 'GPU Specifications';

  @override
  String get motherboardSpecifications => 'Motherboard Specifications';

  @override
  String get ramSpecifications => 'RAM Specifications';

  @override
  String get memorySpecifications => 'Memory Specifications';

  @override
  String get storageSpecifications => 'Storage Specifications';

  @override
  String get powerSupplySpecifications => 'Power Supply Specifications';

  @override
  String get coolerSpecifications => 'Cooler Specifications';

  @override
  String get caseFanSpecifications => 'Case Fan Specifications';

  @override
  String get caseSpecifications => 'Case Specifications';

  @override
  String get monitorSpecifications => 'Monitor Specifications';

  @override
  String get water => 'Water';

  @override
  String get air => 'Air';

  @override
  String get componentNotFound => 'Component not found';

  @override
  String get failedToLoadComponents => 'Failed to load components';

  @override
  String get parts4 => 'Parts:';

  @override
  String get totalPrice2 => 'Total Price:';

  @override
  String get estWattage => 'Est. Wattage:';

  @override
  String get noProductsMatchYourCriteria => 'No products match your criteria.';

  @override
  String get desktopProcessor => 'Desktop Processor';

  @override
  String get graphicsCard => 'Graphics Card';

  @override
  String get cpuCooler => 'CPU Cooler';

  @override
  String get rating => 'Rating';

  @override
  String get notLoggedIn => 'Not logged in.';

  @override
  String errorLoadingProfile(Object error) {
    return 'Error loading profile: $error';
  }

  @override
  String get userNotFound => 'User not found.';

  @override
  String get about => 'About';

  @override
  String get signOut => 'Sign Out';

  @override
  String get editUser => 'Edit User';

  @override
  String get couldNotLoadBuilds => 'Could not load builds';

  @override
  String get myForumPosts => 'My Forum Posts';

  @override
  String get forumPosts => 'Forum Posts';

  @override
  String get couldNotLoadForumPosts => 'Could not load forum posts';

  @override
  String get noForumPostsYet => 'No forum posts yet';

  @override
  String get startADiscussionInTheForum => 'Start a discussion in the forum!';

  @override
  String get thisUserHasntPostedInTheForumYet =>
      'This user hasn\'t posted in the forum yet.';

  @override
  String get goToForum => 'Go to Forum';

  @override
  String get noBuildsYet => 'No builds yet';

  @override
  String get createYourFirstPcBuildToGetStarted =>
      'Create your first PC build to get started!';

  @override
  String get createYourFirstBuild => 'Create Your First Build';

  @override
  String get unfollowedSuccessfully => 'Unfollowed successfully';

  @override
  String get errorFollowRelationshipNotFound =>
      'Error: Follow relationship not found';

  @override
  String get followedSuccessfully => 'Followed successfully';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get follow => 'Follow';

  @override
  String get areYouSureYouWantToDeleteThisBuild =>
      'Are you sure you want to delete this build? This action cannot be undone.';

  @override
  String errorDeletingBuild(Object error) {
    return 'Error deleting build: $error';
  }

  @override
  String get editForumPost => 'Edit Forum Post';

  @override
  String get deleteForumPost => 'Delete Forum Post';

  @override
  String get areYouSureYouWantToDeleteThisForum =>
      'Are you sure you want to delete this forum post? This action cannot be undone.';

  @override
  String get forumPostDeletedSuccessfully => 'Forum post deleted successfully';

  @override
  String errorDeletingForumPost(Object error) {
    return 'Error deleting forum post: $error';
  }

  @override
  String errorLoadingCurrentUser(Object error) {
    return 'Error loading current user: $error';
  }

  @override
  String get youDoNotHavePermissionToEditThisUser =>
      'You do not have permission to edit this user';

  @override
  String errorLoadingUser(Object error) {
    return 'Error loading user: $error';
  }

  @override
  String get userNotFound2 => 'User not found';

  @override
  String get editUserProfile => 'Edit User Profile';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String editing(Object displayName, Object username) {
    return 'Editing: $displayName (@$username)';
  }

  @override
  String get roleManagement => 'Role Management';

  @override
  String get guest => 'Guest';

  @override
  String get moderator => 'Moderator';

  @override
  String get administrator => 'Administrator';

  @override
  String get owner => 'Owner';

  @override
  String get assignUserRole => 'Assign User Role';

  @override
  String assigningRoleTo(Object displayName, Object username) {
    return 'Assigning role to: $displayName (@$username)';
  }

  @override
  String get banExpirationDateOptional => 'Ban Expiration Date (Optional)';

  @override
  String get leaveEmptyForPermanentBan => 'Leave empty for permanent ban';

  @override
  String get selectExpirationDate => 'Select expiration date';

  @override
  String get clearExpirationPermanentBan => 'Clear expiration (permanent ban)';

  @override
  String get followersOnly => 'Followers Only';

  @override
  String get whoCanViewYourProfile => 'Who can view your profile?';

  @override
  String get everyoneCanViewYourProfile => 'Everyone can view your profile';

  @override
  String get onlyStaffCanViewYourProfile => 'Only staff can view your profile';

  @override
  String get onlyUsersYouFollowCanViewYourProfile =>
      'Only users you follow can view your profile';

  @override
  String enter2(Object title) {
    return 'Enter $title';
  }

  @override
  String errorPickingImage(Object error) {
    return 'Error picking image: $error';
  }

  @override
  String get back => 'Back';

  @override
  String get unableToLoadComponentsForThisBuild =>
      'Unable to load components for this build.';

  @override
  String failedToOpenBuild(Object error) {
    return 'Failed to open build: $error';
  }

  @override
  String get allComponents => 'All components';

  @override
  String get backendServerIsNotRespondingPleaseCheckIfThe =>
      'Backend server is not responding. Please check if the server is running on localhost.';

  @override
  String get backendServerIsTakingTooLongToRespondPlease =>
      'Backend server is taking too long to respond. Please check if the server is running and accessible.';

  @override
  String get verifyTheBackendServerIsRunning =>
      'Verify the backend server is running';

  @override
  String get checkIfTheServerPortIsCorrect =>
      'Check if the server port is correct';

  @override
  String get tryRestartingTheBackendServer =>
      'Try restarting the backend server';

  @override
  String get requestWasCancelled => 'Request was cancelled.';

  @override
  String get ensureTheBackendServerIsRunning =>
      'Ensure the backend server is running';

  @override
  String get checkTheApiUrlConfiguration => 'Check the API URL configuration';

  @override
  String get verifyTheServerIsAccessible => 'Verify the server is accessible';

  @override
  String get securityCertificateErrorPleaseContactSupport =>
      'Security certificate error. Please contact support.';

  @override
  String get anUnexpectedErrorOccurredPleaseTryAgainLater =>
      'An unexpected error occurred. Please try again later.';

  @override
  String get yourAccountIsNotVerifiedPleaseCheckYourEmail =>
      'Your account is not verified. Please check your email for the verification link.';

  @override
  String get checkYourEmailInbox => 'Check your email inbox';

  @override
  String get checkSpamFolder => 'Check spam folder';

  @override
  String get requestANewVerificationEmail => 'Request a new verification email';

  @override
  String get thisEmailIsAlreadyRegisteredPleaseUseADifferent =>
      'This email is already registered. Please use a different email or try logging in.';

  @override
  String get thisUsernameIsAlreadyTakenPleaseChooseADifferent =>
      'This username is already taken. Please choose a different username.';

  @override
  String get yourSessionHasExpiredPleaseLogInAgain =>
      'Your session has expired. Please log in again.';

  @override
  String tooManyRequestsPleaseWaitSecondsBeforeTryingAgain(Object retryAfter) {
    return 'Too many requests. Please wait $retryAfter seconds before trying again.';
  }

  @override
  String get tooManyRequestsPleaseWaitAMomentAndTry =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get validationErrorPleaseCheckYourInput =>
      'Validation error. Please check your input.';

  @override
  String get checkAllRequiredFields => 'Check all required fields';

  @override
  String get verifyInputFormat => 'Verify input format';

  @override
  String get invalidRequestPleaseCheckYourInputAndTryAgain =>
      'Invalid request. Please check your input and try again.';

  @override
  String get invalidCredentialsPleaseCheckYourEmailUsernameAndPassword =>
      'Invalid credentials. Please check your email/username and password.';

  @override
  String get checkYourEmailUsername => 'Check your email/username';

  @override
  String get verifyYourPassword => 'Verify your password';

  @override
  String get tryResettingYourPassword => 'Try resetting your password';

  @override
  String get youDoNotHavePermissionToPerformThisAction =>
      'You do not have permission to perform this action.';

  @override
  String get theRequestedResourceWasNotFound =>
      'The requested resource was not found.';

  @override
  String get thisInformationIsAlreadyInUsePleaseTryDifferent =>
      'This information is already in use. Please try different values.';

  @override
  String get backendServerErrorPleaseCheckTheServerLogsAnd =>
      'Backend server error. Please check the server logs and ensure all services are running correctly.';

  @override
  String get checkBackendServerLogs => 'Check backend server logs';

  @override
  String get verifyDatabaseConnection => 'Verify database connection';

  @override
  String get restartTheBackendServer => 'Restart the backend server';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'An error occurred. Please try again.';

  @override
  String get anUnexpectedErrorOccurredPleaseTryAgain =>
      'An unexpected error occurred. Please try again.';

  @override
  String get suggestions => 'Suggestions:';

  @override
  String get technicalDetails => 'Technical Details';

  @override
  String get information => 'Information';

  @override
  String get warning => 'Warning';

  @override
  String get criticalError => 'Critical Error';

  @override
  String get errorDetails => 'Error Details';

  @override
  String get details => 'Details';

  @override
  String get theInternalServersAreExperiencingIssuesPleaseTryTo =>
      'The internal servers are experiencing issues. Please try to reconnect later.';

  @override
  String get theRequestedItemCouldNotBeFound =>
      'The requested item could not be found.';

  @override
  String get theServerEncounteredAnErrorPleaseTryAgainLater =>
      'The server encountered an error. Please try again later.';

  @override
  String get theRequestWasCancelled => 'The request was cancelled.';

  @override
  String get pleaseCheckYourInputAndTryAgain =>
      'Please check your input and try again.';

  @override
  String get emailIsRequired => 'Email is required';

  @override
  String get usernameIsRequired => 'Username is required';

  @override
  String get usernameMustBeAtLeast8CharactersLong =>
      'Username must be at least 8 characters long';

  @override
  String get usernameCannotBeLongerThan50Characters =>
      'Username cannot be longer than 50 characters';

  @override
  String get displayNameIsRequired => 'Display name is required';

  @override
  String get displayNameMustBeAtLeast8CharactersLong =>
      'Display name must be at least 8 characters long';

  @override
  String get displayNameCannotBeLongerThan50Characters =>
      'Display name cannot be longer than 50 characters';

  @override
  String get passwordMustBeAtLeast8CharactersLong =>
      'Password must be at least 8 characters long';

  @override
  String get pleaseEnterAValidPhoneNumber =>
      'Please enter a valid phone number';

  @override
  String get descriptionCannotBeLongerThan1000Characters =>
      'Description cannot be longer than 1000 characters';

  @override
  String isRequired(Object fieldName) {
    return '$fieldName is required';
  }

  @override
  String mustBeAtLeastCharactersLong(Object fieldName, Object min) {
    return '$fieldName must be at least $min characters long';
  }

  @override
  String cannotBeLongerThanCharacters(Object fieldName, Object max) {
    return '$fieldName cannot be longer than $max characters';
  }

  @override
  String get pleaseConfirmYourPassword => 'Please confirm your password';

  @override
  String get reloading => 'Reloading...';

  @override
  String uploadFailed(Object error) {
    return 'Upload failed: $error';
  }

  @override
  String get clickToRetry => 'Click to retry';

  @override
  String get noBuildsToDisplay => 'No builds to display.';

  @override
  String get featured => 'FEATURED';

  @override
  String get popular2 => 'POPULAR';

  @override
  String get viewBuild => 'View Build';

  @override
  String get nA => 'N/A';

  @override
  String get statusPublished => 'Published';

  @override
  String get statusOfficial => 'Official';

  @override
  String get statusGenerated => 'Generated';

  @override
  String get roleSystem => 'System';

  @override
  String imagesSelected(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images',
      one: '$count image',
    );
    return '$_temp0 selected';
  }

  @override
  String showingBuilds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Showing $count builds',
      one: 'Showing $count build',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '$count day ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '$count hour ago',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '$count minute ago',
    );
    return '$_temp0';
  }

  @override
  String weeksAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks ago',
      one: '$count week ago',
    );
    return '$_temp0';
  }

  @override
  String monthsAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months ago',
      one: '$count month ago',
    );
    return '$_temp0';
  }

  @override
  String moreCount(Object count) {
    return '+ $count more';
  }

  @override
  String pageOf(Object page, Object total) {
    return 'Page $page of $total';
  }

  @override
  String componentDataSource(Object url) {
    return 'Component data is sourced from buildcores open db (e.g., component schema at $url).';
  }

  @override
  String get searchGraphicsCards => 'Search graphics cards...';

  @override
  String get searchMotherboards => 'Search motherboards...';

  @override
  String get searchMemory => 'Search memory...';

  @override
  String get searchStorage => 'Search storage...';

  @override
  String get searchPowerSupplies => 'Search power supplies...';

  @override
  String get searchCoolers => 'Search coolers...';

  @override
  String get searchCaseFans => 'Search case fans...';

  @override
  String get searchCases => 'Search cases...';

  @override
  String get searchMonitors => 'Search monitors...';

  @override
  String get resetTokenInvalid =>
      'Invalid or expired reset token. Please request a new password reset link.';

  @override
  String get resetLinkExpired =>
      'This reset link has expired. Please request a new password reset link.';

  @override
  String get resetPasswordError =>
      'An error occurred while resetting your password. Please try again.';

  @override
  String get confirmationTokenInvalid =>
      'Invalid or expired confirmation token. Please request a new confirmation email.';

  @override
  String get confirmationLinkExpired =>
      'This confirmation link has expired. Please request a new confirmation email.';

  @override
  String get mustBeLoggedInToSaveBuild =>
      'You must be logged in to save a build.';

  @override
  String get mustBeLoggedInToComment =>
      'You must be logged in to post a comment';

  @override
  String get commentCannotBeEmpty => 'Comment text cannot be empty';

  @override
  String get userNotLoggedIn => 'User not logged in';

  @override
  String get accountNotVerified => 'Account not verified';

  @override
  String get accountBanned => 'Account banned.';

  @override
  String get loginAlreadyInUse => 'Login already in use';

  @override
  String get emailAlreadyInUse => 'Email already in use';

  @override
  String get oldPasswordIncorrect => 'Old password incorrect!';

  @override
  String get userRegisteredConfirmEmail =>
      'User registered! Please confirm via email.';

  @override
  String get passwordResetInstructionsSent =>
      'Password reset instructions sent!';

  @override
  String get forumEntryPosted => 'New Forum Entry Posted successfully!';

  @override
  String get forumPostUpdated => 'Forum Post updated successfully!';

  @override
  String get commentPosted => 'Comment posted successfully!';

  @override
  String get commentUpdated => 'Comment updated successfully!';

  @override
  String get imageLimitReached =>
      'Image allocation limit reached! You can only add up to 5 images.';

  @override
  String get cores2 => 'Cores';

  @override
  String get coresThreads => 'Cores/Threads';

  @override
  String get baseBoost => 'Base/Boost';

  @override
  String get microarch => 'MicroArch';

  @override
  String get arch => 'Arch';

  @override
  String get graphics => 'Graphics';

  @override
  String get product => 'Product';

  @override
  String get maxGpu => 'Max GPU';

  @override
  String get maxCooler => 'Max Cooler';

  @override
  String get radiator => 'Radiator';

  @override
  String get fanQty => 'Fan Qty';

  @override
  String get airflow => 'Airflow';

  @override
  String get noise => 'Noise';

  @override
  String get led => 'LED';

  @override
  String get refresh => 'Refresh';

  @override
  String get panel => 'Panel';

  @override
  String get sync => 'Sync';

  @override
  String get generalInformation => 'General Information';

  @override
  String get performance => 'Performance';

  @override
  String get connectivity => 'Connectivity';

  @override
  String get headersConnectors => 'Headers & Connectors';

  @override
  String get features => 'Features';

  @override
  String get dimensions => 'Dimensions';

  @override
  String get display => 'Display';

  @override
  String get compatibilitySection => 'Compatibility';

  @override
  String get socketType => 'Socket Type';

  @override
  String get performanceCores => 'Performance Cores';

  @override
  String get efficiencyCores => 'Efficiency Cores';

  @override
  String get totalThreads => 'Total Threads';

  @override
  String get baseClockPCores => 'Base Clock (P-cores)';

  @override
  String get boostClockPCores => 'Boost Clock (P-cores)';

  @override
  String get baseClockECores => 'Base Clock (E-cores)';

  @override
  String get boostClockECores => 'Boost Clock (E-cores)';

  @override
  String get sata6GbSPorts => 'SATA 6 Gb/s Ports';

  @override
  String get sata3GbSPorts => 'SATA 3 Gb/s Ports';

  @override
  String get wirelessStandard => 'Wireless Standard';

  @override
  String get mainPowerConnector => 'Main Power Connector';

  @override
  String get optionalCpuFanHeaders => 'Optional CPU Fan Headers';

  @override
  String get temperatureSensorHeaders => 'Temperature Sensor Headers';

  @override
  String get thunderboltHeaders => 'Thunderbolt Headers';

  @override
  String get comPortHeaders => 'COM Port Headers';

  @override
  String get powerButtonHeader => 'Power Button Header';

  @override
  String get resetButtonHeader => 'Reset Button Header';

  @override
  String get powerLedHeader => 'Power LED Header';

  @override
  String get hddLedHeader => 'HDD LED Header';

  @override
  String get totalCapacity => 'Total Capacity';

  @override
  String get moduleQuantity => 'Module Quantity';

  @override
  String get registeredType => 'Registered Type';

  @override
  String get powerOutput => 'Power Output';

  @override
  String get efficiencyRating => 'Efficiency Rating';

  @override
  String get fanlessMode => 'Fanless Mode';

  @override
  String get rearConnectingMbSupport => 'Rear Connecting MB Support';

  @override
  String get internal35Bays => 'Internal 3.5\" Bays';

  @override
  String get internal25Bays => 'Internal 2.5\" Bays';

  @override
  String get external35Bays => 'External 3.5\" Bays';

  @override
  String get external525Bays => 'External 5.25\" Bays';

  @override
  String get expansionSlots => 'Expansion Slots';

  @override
  String get width => 'Width';

  @override
  String get depth => 'Depth';

  @override
  String get volume => 'Volume';

  @override
  String get weight => 'Weight';

  @override
  String get maxCoolerHeight => 'Max Cooler Height';

  @override
  String get connectorType => 'Connector Type';

  @override
  String get controllerType => 'Controller Type';

  @override
  String get psuShrouded => 'PSU Shrouded';

  @override
  String get psuIncluded => 'PSU Included';

  @override
  String get driveType => 'Drive Type';

  @override
  String get horizontalResolution => 'Horizontal Resolution';

  @override
  String get verticalResolution => 'Vertical Resolution';

  @override
  String get waterCooling => 'Water Cooling';

  @override
  String guideCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guides',
      one: '$count guide',
    );
    return '$_temp0';
  }

  @override
  String answerCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers',
      one: '$count answer',
    );
    return '$_temp0';
  }

  @override
  String slotCount(Object count) {
    return '$count slots';
  }

  @override
  String bitWidth(Object bits) {
    return '$bits bit';
  }

  @override
  String nitsValue(Object value) {
    return '$value nits';
  }

  @override
  String get unitInch => 'inch';

  @override
  String get unitYear => 'Year';

  @override
  String get missingConfirmationToken =>
      'Invalid confirmation link. Token is missing. Please use the complete link from your email that includes the token.';

  @override
  String get you => 'You';

  @override
  String selectedCount(Object count) {
    return '$count selected';
  }

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get homeQuizCardTitle => 'Find My PC Build';

  @override
  String get homeQuizCardBadge => 'Recommended for Beginners';

  @override
  String get homeQuizCardDescription =>
      'Answer 4 simple questions to get 3 ready-to-use PC builds tailored to your needs and budget.';

  @override
  String get homeQuizCardAction => 'Start Guided Quiz';

  @override
  String get homeBuilderCardTitle => 'Build From Scratch';

  @override
  String get homeBuilderCardBadge => 'Full Manual Control';

  @override
  String get homeBuilderCardDescription =>
      'Pick every component manually with automatic compatibility checks and live price estimates.';

  @override
  String get homeBuilderCardAction => 'Open PC Builder';

  @override
  String get quizIntroTitle => 'Let\'s Find the Right PC for You!';

  @override
  String get quizIntroSubtitle =>
      'Answer 4 quick questions in about 1 minute to receive 3 customized PC builds!';

  @override
  String get quizIntroStep1Title => '1. Tell us how the PC will be used';

  @override
  String get quizIntroStep1Desc =>
      'Choose everyday tasks, gaming, creative work, or specialized apps.';

  @override
  String get quizIntroStep2Title => '2. Set priorities and budget';

  @override
  String get quizIntroStep2Desc =>
      'Pick what matters most and choose a budget range in PLN.';

  @override
  String get quizIntroStep3Title => '3. Compare 3 tailored builds';

  @override
  String get quizIntroStep3Desc =>
      'Review specially prepared explanations for each tier to see which one fits your needs.';

  @override
  String get quizIntroForSomeoneElseTitle => 'Building a PC for someone else?';

  @override
  String get quizIntroForSomeoneElseDesc =>
      'Simply answer the questions as if you were the person who will use the computer!';

  @override
  String get quizIntroSignInTitle => 'Sign in required to generate builds';

  @override
  String get quizIntroSignInDesc =>
      'Please sign in first so we can save your answers and generate 3 personalized PC builds.';

  @override
  String get quizIntroStartButton => 'Start Questionnaire';

  @override
  String get quizNoQuestions => 'No questions available';

  @override
  String get quizErrorLoading => 'Error loading questions';

  @override
  String quizStepOf(Object current, Object total) {
    return 'Step $current of $total';
  }

  @override
  String get quizSelectOneHint => 'Choose one option';

  @override
  String get quizSelectMultipleHint => 'You can choose one or more options';

  @override
  String get quizOptionalHint =>
      'Optional — choose any that matter, or skip to continue';

  @override
  String get quizBack => 'Back';

  @override
  String get quizSkip => 'Skip';

  @override
  String get quizGenerateBuilds => 'Generate Builds';

  @override
  String get quizSelectionRequiredTitle => 'Selection required';

  @override
  String get quizSelectionRequiredMessage =>
      'Please choose at least one answer to continue.';

  @override
  String get quizOk => 'OK';

  @override
  String get quizGeneratingTitle => 'Generating your 3 recommended builds...';

  @override
  String get quizGeneratingSubtitle =>
      'We are matching compatible components in PLN based on your answers.';

  @override
  String get quizNoMatchingComponents =>
      'We could not find components that match your answers. Please retake the quiz and adjust your choices.';

  @override
  String get quizGenerationFailed =>
      'Failed to generate builds. Please try again.';

  @override
  String get quizTryAgain => 'Try Again';

  @override
  String get quizRetake => 'Retake Quiz';

  @override
  String get quizQ01Usage => 'What will you mainly use this PC for?';

  @override
  String get quizAUsageEverydayTitle => 'Everyday Use & Study';

  @override
  String get quizAUsageEverydayDesc =>
      'Web browsing, movies, Office apps, and online classes.';

  @override
  String get quizAUsageGamingTitle => 'Gaming';

  @override
  String get quizAUsageGamingDesc =>
      'Playing modern 3D games smoothly with good visuals.';

  @override
  String get quizAUsageCreativeTitle => 'Photo & Video Editing';

  @override
  String get quizAUsageCreativeDesc =>
      'Editing videos, graphic design, drawing, and content creation.';

  @override
  String get quizAUsage3dTitle => '3D Design & Engineering';

  @override
  String get quizAUsage3dDesc =>
      '3D modeling, CAD software, architecture, and rendering.';

  @override
  String get quizAUsageCodingAiTitle => 'Programming, Data & AI';

  @override
  String get quizAUsageCodingAiDesc =>
      'Software development, data analysis, and AI workloads.';

  @override
  String get quizAUsageStreamingTitle => 'Streaming & Music';

  @override
  String get quizAUsageStreamingDesc =>
      'Live broadcasting, video recording, and music production.';

  @override
  String get quizQ02Workload => 'How demanding are your daily tasks?';

  @override
  String get quizAWorkloadLightTitle => 'Light & Casual';

  @override
  String get quizAWorkloadLightDesc =>
      'Basic apps, a few browser tabs, or occasional light gaming.';

  @override
  String get quizAWorkloadModerateTitle => 'Regular Multitasking';

  @override
  String get quizAWorkloadModerateDesc =>
      'Many open programs, regular gaming, or hobby projects.';

  @override
  String get quizAWorkloadHeavyTitle => 'Heavy Daily Use';

  @override
  String get quizAWorkloadHeavyDesc =>
      'Long gaming sessions, large files, or demanding software.';

  @override
  String get quizAWorkloadProTitle => 'Professional Workstation';

  @override
  String get quizAWorkloadProDesc =>
      'Full-time rendering, AI training, or heavy production work.';

  @override
  String get quizQ03Priority => 'What matters most to you in your PC?';

  @override
  String get quizAPriorityGraphicsTitle => 'Strong Graphics';

  @override
  String get quizAPriorityGraphicsDesc =>
      'Higher visual detail and sharper screen resolution.';

  @override
  String get quizAPriorityMultitaskingTitle => 'Fast Multitasking';

  @override
  String get quizAPriorityMultitaskingDesc =>
      'Extra processor cores for running many apps at once.';

  @override
  String get quizAPriorityQuietTitle => 'Quiet Operation';

  @override
  String get quizAPriorityQuietDesc =>
      'Low fan noise for focus, recording, or shared rooms.';

  @override
  String get quizAPriorityReliabilityTitle => 'Fast & Reliable Storage';

  @override
  String get quizAPriorityReliabilityDesc =>
      'Solid-state storage (SSD) for quick startup and loading.';

  @override
  String get quizAPriorityLooksTitle => 'Modern Look & Lighting';

  @override
  String get quizAPriorityLooksDesc =>
      'Stylish case and customizable RGB lighting.';

  @override
  String get quizQ04Budget => 'What is your budget?';

  @override
  String get quizABudgetEntryTitle => '2 000 – 3 200 zł';

  @override
  String get quizABudgetEntryDesc =>
      'Entry level for everyday use and light tasks.';

  @override
  String get quizABudgetBalancedTitle => '3 200 – 4 800 zł';

  @override
  String get quizABudgetBalancedDesc =>
      'Balanced price and performance for most users.';

  @override
  String get quizABudgetMidHighTitle => '4 800 – 7 000 zł';

  @override
  String get quizABudgetMidHighDesc =>
      'Upper mid-range for smooth gaming and creative work.';

  @override
  String get quizABudgetPerformanceTitle => '7 000 – 10 500 zł';

  @override
  String get quizABudgetPerformanceDesc =>
      'High performance for demanding games and heavy apps.';

  @override
  String get quizABudgetEnthusiastTitle => '10 500 – 15 000 zł';

  @override
  String get quizABudgetEnthusiastDesc =>
      'Top-tier hardware for maximum power and longevity.';

  @override
  String get quizResultsSignInPrompt =>
      'Sign in to view your personalized recommendations.';

  @override
  String get quizResultsTitle => 'Your Recommended Builds';

  @override
  String get quizResultsSubtitle =>
      'Based on your answers, we prepared 3 compatible builds across different price tiers.';

  @override
  String get quizResultsEmptyTitle =>
      'No builds were generated for your answers.';

  @override
  String get quizResultsEmptySubtitle =>
      'Try adjusting your preferences and run the quiz again.';

  @override
  String get quizResultsLoadError => 'Unable to load your builds.';

  @override
  String get quizResultsBuildOwnButton => 'Build Your Own PC';

  @override
  String get quizResultsEstimatedPrice => 'Estimated price';

  @override
  String get quizResultsPriceDisclaimer =>
      'Estimated total in PLN. Verify final prices with individual vendors.';

  @override
  String get quizResultsWhyFitsTitle => 'Why this build fits you';

  @override
  String quizResultsBestForLabel(Object usages) {
    return 'Tailored for: $usages';
  }

  @override
  String quizResultsShowAllComponents(Object count) {
    return 'Show all components ($count)';
  }

  @override
  String get quizResultsLoadingComponents => 'Loading components...';

  @override
  String get quizResultsComponentsUnavailable => 'Components unavailable';

  @override
  String get quizResultsCustomizeButton => 'Customize in Builder';

  @override
  String get quizResultsDefaultSummary =>
      'A balanced build tailored to your preferences.';

  @override
  String get quizTierBudgetBadge => 'Budget-Friendly';

  @override
  String get quizTierBudgetTitle => 'Value Starter Build';

  @override
  String get quizTierBudgetSummary =>
      'Covers your core needs while keeping the total cost at the lower end of your budget.';

  @override
  String get quizTierBalancedBadge => 'Balanced Choice';

  @override
  String get quizTierBalancedTitle => 'Recommended All-Rounder';

  @override
  String get quizTierBalancedSummary =>
      'Hits the best balance between everyday speed, graphics capability, and price.';

  @override
  String get quizTierPerformanceBadge => 'Max Performance';

  @override
  String get quizTierPerformanceTitle => 'High-Power Build';

  @override
  String get quizTierPerformanceSummary =>
      'Uses the top of your budget for stronger hardware and longer future usability.';

  @override
  String get quizHighlightHighVramGpu =>
      'High-memory graphics card for demanding 3D games, rendering, and heavy visuals.';

  @override
  String get quizHighlightCapableGpu =>
      'Dedicated graphics card well suited for smooth modern gaming and creative apps.';

  @override
  String get quizHighlightMultiCoreCpu =>
      'Multi-core processor built to handle heavy multitasking smoothly.';

  @override
  String get quizHighlightLargeRam =>
      'High memory capacity for large projects, editing, and many open programs.';

  @override
  String get quizHighlightSolidRam =>
      'Solid memory capacity for comfortable everyday multitasking and gaming.';

  @override
  String get quizHighlightFastSsd =>
      'Fast SSD storage for quick system startup and short loading times.';

  @override
  String get quizHighlightQuietCooling =>
      'Low-noise cooling selected for quieter day-to-day operation.';

  @override
  String get quizHighlightHighResMonitor =>
      'High-resolution monitor included for sharp text, detail, and extra workspace.';

  @override
  String get quizHighlightHighRefreshMonitor =>
      'High-refresh-rate monitor included for smooth motion and responsive gameplay.';

  @override
  String get quizHighlightRgbAesthetics =>
      'Lighting-ready components selected for a modern, customizable look.';

  @override
  String get adminQuizKeyNotice =>
      'Note: Core quiz questions and answers use fixed database keys linked to build generation logic and app translations. Avoid renaming core keys unless backend and localization files are updated together.';

  @override
  String adminQuizKeyLabel(Object key) {
    return 'Key: $key';
  }

  @override
  String get quizHighlightLowestCostOption =>
      'Most affordable choice in your budget, leaving extra money for accessories or savings.';

  @override
  String get quizHighlightStrongestGraphics =>
      'Features the strongest graphics card among your 3 options for higher visual quality.';

  @override
  String get quizHighlightStrongestProcessor =>
      'Features the strongest processor among your 3 options for demanding tasks.';

  @override
  String get quizHighlightBestDisplayOption =>
      'Includes the sharpest or smoothest monitor out of the 3 suggested builds.';

  @override
  String get quizHighlightNvmeStorage =>
      'Ultra-fast NVMe storage for near-instant system startup and file loading.';

  @override
  String get quizHighlightLargeStorage =>
      'Generous storage space (2 TB+) for large games, videos, and project files.';

  @override
  String get quizHighlightDdr5Platform =>
      'Modern DDR5 platform built for faster memory speeds and easier future upgrades.';

  @override
  String get quizHighlightWifiReady =>
      'Motherboard includes built-in Wi-Fi so you can connect wirelessly right away.';

  @override
  String get quizHighlightUpgradeHeadroom =>
      'Extra memory slots and power headroom make future upgrades simple.';

  @override
  String get quizHighlightLiquidCooling =>
      'Liquid CPU cooler included to keep temperatures steady during long, heavy sessions.';

  @override
  String get quizHighlightHighEfficiencyPsu =>
      'High-efficiency power supply selected for lower heat and electricity waste.';

  @override
  String get quizHighlightWideIpsOledDisplay =>
      'Large 27\"+ IPS or OLED monitor for accurate colors and comfortable viewing.';

  @override
  String get help => 'Help';

  @override
  String get userManual => 'User manual';

  @override
  String get learnMore => 'Learn More';
}
