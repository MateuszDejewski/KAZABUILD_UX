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
}
