// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get language => 'Polski';

  @override
  String get appTitle => 'KazaBuild';

  @override
  String get exploreBuilds => 'Przeglądaj Buildy';

  @override
  String get discoverAmazingBuilds =>
      'Odkrywaj niesamowite buildy PC ze społeczności';

  @override
  String get searchBuilds => 'Szukaj buildów...';

  @override
  String get myBuilds => 'Moje Buildy';

  @override
  String get takeQuiz => 'Rozpocznij Quiz';

  @override
  String get startBuild => 'Rozpocznij Build';

  @override
  String get close => 'Zamknij';

  @override
  String get addToBuild => 'Dodaj do Builda';

  @override
  String get save => 'Zapisz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get newText => 'Nowy';

  @override
  String get filters => 'Filtry';

  @override
  String get sortBy => 'Sortuj';

  @override
  String get latest => 'Najnowsze';

  @override
  String get popular => 'Popularne';

  @override
  String get price => 'Cena';

  @override
  String get clearAllFilters => 'Wyczyść Wszystkie Filtry';

  @override
  String buildsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'buildy',
      one: 'build',
    );
    return '$count $_temp0';
  }

  @override
  String get home => 'Strona Główna';

  @override
  String get explore => 'Przeglądaj';

  @override
  String get parts => 'Części';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Ustawienia';

  @override
  String get logout => 'Wyloguj';

  @override
  String get login => 'Zaloguj';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get welcomeBack => 'Witaj Ponownie!';

  @override
  String get pcBuildingPlatform => 'Platforma Budowania PC';

  @override
  String get buildNow => 'Utwórz Build';

  @override
  String get openInBuilder => 'Otwórz w Kreatorze';

  @override
  String get guides => 'Przewodniki';

  @override
  String get forums => 'Fora';

  @override
  String get adminPanel => 'Panel Administratora';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get welcome => 'Witaj';

  @override
  String get viewProfile => 'Zobacz Profil';

  @override
  String get cpu => 'Procesor';

  @override
  String get gpu => 'Karta Graficzna';

  @override
  String get motherboard => 'Płyta Główna';

  @override
  String get memoryRam => 'Pamięć (RAM)';

  @override
  String get storage => 'Dysk';

  @override
  String get powerSupply => 'Zasilacz';

  @override
  String get cooler => 'Chłodzenie';

  @override
  String get caseFan => 'Wentylator Obudowy';

  @override
  String get pcCase => 'Obudowa';

  @override
  String get monitor => 'Monitor';

  @override
  String get saveBuild => 'Zapisz Build';

  @override
  String get buildName => 'Nazwa Builda';

  @override
  String get description => 'Opis (Opcjonalnie)';

  @override
  String get tags => 'Tagi (Opcjonalnie)';

  @override
  String get noTagsAvailable => 'Brak dostępnych tagów';

  @override
  String get errorLoadingTags => 'Błąd ładowania tagów';

  @override
  String get buildSavedSuccessfully => 'Build zapisany pomyślnie!';

  @override
  String get failedToSaveBuild => 'Nie udało się zapisać builda';

  @override
  String get startNewBuild => 'Rozpocząć Nowy Build?';

  @override
  String get unsavedChanges =>
      'Masz niezapisane zmiany. Czy na pewno chcesz wyczyścić obecny build?';

  @override
  String get clearBuild => 'Wyczyść Build';

  @override
  String get postBuild => 'Opublikuj Build';

  @override
  String get enterBuildName => 'Wprowadź nazwę dla swojego builda';

  @override
  String get describeBuild => 'Opisz swój build...';

  @override
  String get pleaseEnterName => 'Proszę wprowadzić nazwę';

  @override
  String get all => 'Wszystkie';

  @override
  String get any => 'Dowolne';

  @override
  String get noGuidesFound => 'Nie znaleziono przewodników w tej kategorii';

  @override
  String get guidesTitle => 'Przewodniki Budowania PC';

  @override
  String get guidesDescription =>
      'Ucz się z przewodników i tutoriali ekspertów';

  @override
  String get newest => 'Najnowsze';

  @override
  String get oldest => 'Najstarsze';

  @override
  String get troubleshooting => 'Rozwiązywanie Problemów';

  @override
  String get buildAdvice => 'Porady Budowania';

  @override
  String get showOffBuild => 'Pochwal Się Buildem';

  @override
  String get startDiscussion => 'Rozpocznij Dyskusję';

  @override
  String get noPostsFound => 'Nie znaleziono postów';

  @override
  String get error => 'Błąd';

  @override
  String get searchPosts => 'Szukaj postów...';

  @override
  String get frequentlyAskedQuestions => 'Często Zadawane Pytania';

  @override
  String get findAnswersToCommonQuestions =>
      'Znajdź odpowiedzi na najczęstsze pytania dotyczące KAZABUILD';

  @override
  String get whatIsKazabuild => 'Czym jest KAZABUILD?';

  @override
  String get whatIsKazabuildAnswer =>
      'KAZABUILD to kompleksowa platforma do budowania PC, gdzie entuzjaści mogą tworzyć, udostępniać i odkrywać niestandardowe buildy PC. Niezależnie od tego, czy jesteś początkujący, czy ekspert, KAZABUILD pomaga zaprojektować idealną konfigurację PC, uzyskać fachowe porady i połączyć się ze społecznością budowania PC.';

  @override
  String get howDoICreateABuild => 'Jak utworzyć build PC?';

  @override
  String get howDoICreateABuildAnswer =>
      'Tworzenie builda PC jest łatwe! Kliknij \"Utwórz Build\" w menu nawigacyjnym, a zostaniesz poprowadzony przez naszego interaktywnego kreatora buildów. Możesz wybierać komponenty z różnych kategorii, takich jak CPU, GPU, RAM, pamięć i nie tylko. Nasz system pomoże sprawdzić kompatybilność i zasugeruje optymalne konfiguracje na podstawie Twoich potrzeb i budżetu.';

  @override
  String get arePricesUpToDate => 'Czy ceny komponentów są aktualne?';

  @override
  String get arePricesUpToDateAnswer =>
      'Dążymy do tego, aby nasza baza danych komponentów i ceny były jak najbardziej aktualne. Jednak ceny mogą często się zmieniać na rynku. Zalecamy sprawdzenie najnowszych cen u oficjalnych sprzedawców przed zakupem. Nasza platforma zapewnia dobre oszacowanie, aby pomóc w planowaniu budżetu.';

  @override
  String get canIShareMyBuilds => 'Czy mogę udostępniać swoje buildy innym?';

  @override
  String get canIShareMyBuildsAnswer =>
      'Absolutnie! KAZABUILD został zaprojektowany jako platforma społecznościowa. Możesz udostępniać swoje buildy społeczności, otrzymywać feedback i inspirować innych. Możesz również przeglądać buildy utworzone przez innych użytkowników, zapisywać ulubione i uczyć się z różnych konfiguracji.';

  @override
  String get howDoICheckCompatibility =>
      'Jak sprawdzić kompatybilność komponentów?';

  @override
  String get howDoICheckCompatibilityAnswer =>
      'Nasz kreator buildów automatycznie sprawdza kompatybilność komponentów podczas wybierania części. System sprawdza czynniki takie jak kompatybilność gniazd, wymagania zasilacza, rozmiar obudowy i więcej. Jeśli wystąpią jakiekolwiek problemy z kompatybilnością, zostaniesz powiadomiony z sugestiami kompatybilnych alternatyw.';

  @override
  String get isKazabuildFree => 'Czy KAZABUILD jest darmowy?';

  @override
  String get isKazabuildFreeAnswer =>
      'Tak! KAZABUILD jest całkowicie darmowy. Możesz tworzyć nieograniczoną liczbę buildów, przeglądać społeczność, uczestniczyć w forach i uzyskać dostęp do wszystkich naszych przewodników i zasobów bez żadnych kosztów. Po prostu utwórz konto, aby rozpocząć i odblokować dodatkowe funkcje, takie jak zapisywanie buildów i udział w dyskusjach.';

  @override
  String get howCanIGetHelp => 'Jak mogę uzyskać pomoc z moim buildem?';

  @override
  String get howCanIGetHelpAnswer =>
      'Istnieje kilka sposobów na uzyskanie pomocy w KAZABUILD. Możesz publikować pytania na naszych forach, gdzie doświadczeni budowniczowie i entuzjaści chętnie pomogą. Możesz również przeglądać naszą kompleksową sekcję przewodników, aby znaleźć samouczki i porady. Dodatkowo możesz komentować podobne buildy w społeczności, aby uzyskać konkretne porady.';

  @override
  String get canISaveMultipleBuilds => 'Czy mogę zapisywać wiele buildów?';

  @override
  String get canISaveMultipleBuildsAnswer =>
      'Tak! Po utworzeniu konta możesz zapisywać wiele buildów i uzyskiwać do nich dostęp w dowolnym momencie. To idealne do planowania różnych buildów do różnych celów, takich jak gry, tworzenie treści lub konfiguracje workstation. Możesz również edytować, duplikować i udostępniać swoje zapisane buildy.';

  @override
  String get links => 'Linki';

  @override
  String get info => 'Informacje';

  @override
  String get aboutUs => 'O Nas';

  @override
  String get contactFeedback => 'Kontakt & Opinie';

  @override
  String get copyright => '© KAZA BUILD';

  @override
  String get builds => 'Buildy';

  @override
  String get pcPartsCategories => 'Kategorie Części PC';

  @override
  String get chooseCategoryToBrowse =>
      'Wybierz kategorię, aby przeglądać dostępne komponenty PC';

  @override
  String get errorLoadingParts => 'Błąd ładowania części';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'przedmiotów',
      one: 'przedmiot',
    );
    return '$count $_temp0';
  }

  @override
  String get priceNotAvailable => 'Cena Niedostępna';

  @override
  String get manageAccountSettings =>
      'Zarządzaj ustawieniami konta i preferencjami';

  @override
  String get profilePicture => 'Zdjęcie Profilowe';

  @override
  String get profileInformation => 'Informacje Profilowe';

  @override
  String get displayName => 'Nazwa Wyświetlana';

  @override
  String get username => 'Nazwa Użytkownika';

  @override
  String get usernameCannotBeChanged =>
      'Nazwa użytkownika nie może zostać zmieniona';

  @override
  String get bio => 'Biografia';

  @override
  String get notSet => 'Nie ustawiono';

  @override
  String get phoneNumber => 'Numer Telefonu';

  @override
  String get address => 'Adres';

  @override
  String get privacySecurity => 'Prywatność & Bezpieczeństwo';

  @override
  String get profilePrivacy => 'Prywatność Profilu';

  @override
  String get private => 'Prywatny';

  @override
  String get public => 'Publiczny';

  @override
  String get changePassword => 'Zmień Hasło';

  @override
  String get updateAccountPassword => 'Zaktualizuj hasło do konta';

  @override
  String get preferences => 'Preferencje';

  @override
  String get theme => 'Motyw';

  @override
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get system => 'Systemowy';

  @override
  String get chooseFromGallery => 'Wybierz z Galerii';

  @override
  String get takePhoto => 'Zrób Zdjęcie';

  @override
  String get supportedFormats =>
      'Obsługiwane formaty: JPG, JPEG, PNG, GIF, WEBP, AVIF, BMP, TIFF, HEIC, ICO. Maksymalny rozmiar: 25MB.';

  @override
  String get profilePictureUpdated =>
      'Zdjęcie profilowe zostało pomyślnie zaktualizowane!';

  @override
  String get profileUpdated => 'Profil został pomyślnie zaktualizowany!';

  @override
  String get updateFailed => 'Aktualizacja nie powiodła się';

  @override
  String get failedToUpload => 'Przesłanie nie powiodło się';

  @override
  String get editAddress => 'Edytuj Adres';

  @override
  String get country => 'Kraj';

  @override
  String get provinceState => 'Województwo / Stan';

  @override
  String get city => 'Miasto';

  @override
  String get street => 'Ulica';

  @override
  String get number => 'Numer';

  @override
  String get postalCode => 'Kod Pocztowy';

  @override
  String get apartmentOptional => 'Mieszkanie (Opcjonalnie)';

  @override
  String get displayNameMustBeAtLeast4 =>
      'Nazwa wyświetlana musi mieć co najmniej 4 znaki';

  @override
  String get enterDisplayName => 'Wprowadź Nazwę Wyświetlaną';

  @override
  String get enterBio => 'Wprowadź Biografię';

  @override
  String get enterPhoneNumber => 'Wprowadź Numer Telefonu';

  @override
  String get manufacturer => 'Producent';

  @override
  String get type => 'Typ';

  @override
  String get releaseDate => 'Data Wydania';

  @override
  String get email => 'Email';

  @override
  String get noBuildsFound => 'Nie znaleziono buildów';

  @override
  String get tryAdjustingFilters =>
      'Spróbuj dostosować filtry lub sprawdź ponownie później';

  @override
  String get errorLoadingBuilds => 'Błąd ładowania buildów';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get status => 'Status';

  @override
  String get noImage => 'Brak Obrazu';

  @override
  String get clickToViewComponents => 'Kliknij, aby zobaczyć komponenty';

  @override
  String get components => 'Komponenty';

  @override
  String get comments => 'Komentarze';

  @override
  String get noImageAvailable => 'Brak Obrazu';

  @override
  String get postedOn => 'Opublikowano';

  @override
  String get wishlistBuild => 'Dodaj do Listy Życzeń';

  @override
  String get noComponentsListed => 'Brak wymienionych komponentów';

  @override
  String fromVendors(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sprzedawców',
      one: 'sprzedawcy',
    );
    return 'od $count $_temp0';
  }

  @override
  String get signInToComment => 'Zaloguj się, aby skomentować ten build';

  @override
  String get pleaseSignInToComment =>
      'Proszę zalogować się, aby komentować. Użyj nawigacji, aby przejść do logowania.';

  @override
  String get writeComment => 'Napisz komentarz...';

  @override
  String get post => 'Opublikuj';

  @override
  String get pleaseSignInToCommentShort =>
      'Proszę zalogować się, aby komentować';

  @override
  String get failedToLoadComments => 'Nie udało się załadować komentarzy';

  @override
  String get noCommentsYet =>
      'Brak komentarzy. Bądź pierwszy, który skomentuje!';

  @override
  String get pleaseSignInToRate =>
      'Proszę zalogować się, aby ocenić ten build.';

  @override
  String get pleaseSignInToRateBuilds =>
      'Proszę zalogować się, aby oceniać buildy';

  @override
  String get failedToSubmitRating => 'Nie udało się przesłać oceny';

  @override
  String get removeRating => 'Usuń ocenę';

  @override
  String get rate => 'Oceń';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get vendors => 'Sprzedawcy';

  @override
  String get similarBuilds => 'Podobne Buildy';

  @override
  String get series => 'Seria';

  @override
  String get socket => 'Gniazdo';

  @override
  String get chipset => 'Chipset';

  @override
  String get formFactor => 'Format';

  @override
  String get memoryType => 'Typ Pamięci';

  @override
  String get ramType => 'Typ RAM';

  @override
  String get capacity => 'Pojemność';

  @override
  String get speed => 'Prędkość';

  @override
  String get tdp => 'TDP';

  @override
  String get length => 'Długość';

  @override
  String get height => 'Wysokość';

  @override
  String get baseClock => 'Podstawowa Częstotliwość';

  @override
  String get boostClock => 'Boost Częstotliwość';

  @override
  String get coreCount => 'Liczba Rdzeni';

  @override
  String get threads => 'Wątki';

  @override
  String get vram => 'VRAM';

  @override
  String get microarchitecture => 'Mikroarchitektura';

  @override
  String get coreFamily => 'Rodzina Rdzeni';

  @override
  String get totalCores => 'Całkowita Liczba Rdzeni';

  @override
  String get pCores => 'Rdzenie P';

  @override
  String get eCores => 'Rdzenie E';

  @override
  String get l1Cache => 'Pamięć Podręczna L1';

  @override
  String get l2Cache => 'Pamięć Podręczna L2';

  @override
  String get l3Cache => 'Pamięć Podręczna L3';

  @override
  String get l4Cache => 'Pamięć Podręczna L4';

  @override
  String get lithography => 'Litografia';

  @override
  String get packaging => 'Opakowanie';

  @override
  String get includesCooler => 'Zawiera Chłodzenie';

  @override
  String get smtSupport => 'Wsparcie SMT';

  @override
  String get eccSupport => 'Wsparcie ECC';

  @override
  String get integratedGraphics => 'Zintegrowana Grafika';

  @override
  String get memoryClock => 'Częstotliwość Pamięci';

  @override
  String get memoryBusWidth => 'Szerokość Szyny Pamięci';

  @override
  String get slotWidth => 'Szerokość Gniazda';

  @override
  String get totalSlots => 'Całkowita Liczba Gniazd';

  @override
  String get coolingType => 'Typ Chłodzenia';

  @override
  String get frameSync => 'Synchronizacja Klatek';

  @override
  String get ramSlots => 'Gniazda RAM';

  @override
  String get maxRam => 'Maksymalna Pamięć RAM';

  @override
  String get cpuFanHeaders => 'Złącza Wentylatora CPU';

  @override
  String get caseFanHeaders => 'Złącza Wentylatora Obudowy';

  @override
  String get pumpHeaders => 'Złącza Pompy';

  @override
  String get audioChipset => 'Chipset Audio';

  @override
  String get maxAudioChannels => 'Maksymalna Liczba Kanałów Audio';

  @override
  String get raidSupport => 'Wsparcie RAID';

  @override
  String get biosFlashback => 'BIOS Flashback';

  @override
  String get clearCmos => 'Wyczyść CMOS';

  @override
  String get casLatency => 'Opóźnienie CAS';

  @override
  String get timings => 'Czasy';

  @override
  String get modules => 'Moduły';

  @override
  String get moduleCapacity => 'Pojemność Modułu';

  @override
  String get ecc => 'ECC';

  @override
  String get registered => 'Zarejestrowany';

  @override
  String get heatSpreader => 'Rozpraszacz Ciepła';

  @override
  String get rgb => 'RGB';

  @override
  String get voltage => 'Napięcie';

  @override
  String get interface => 'Interfejs';

  @override
  String get nvme => 'NVMe';

  @override
  String get wattage => 'Moc';

  @override
  String get efficiency => 'Wydajność';

  @override
  String get modularity => 'Modularność';

  @override
  String get fanless => 'Bezwentylatorowy';

  @override
  String get radiatorSize => 'Rozmiar Radiatora';

  @override
  String get fanSize => 'Rozmiar Wentylatora';

  @override
  String get fanQuantity => 'Liczba Wentylatorów';

  @override
  String get minFanSpeed => 'Minimalna Prędkość Wentylatora';

  @override
  String get maxFanSpeed => 'Maksymalna Prędkość Wentylatora';

  @override
  String get minNoise => 'Minimalny Hałas';

  @override
  String get maxNoise => 'Maksymalny Hałas';

  @override
  String get fanlessOperation => 'Praca Bezwentylatorowa';

  @override
  String get size => 'Rozmiar';

  @override
  String get quantity => 'Ilość';

  @override
  String get minAirflow => 'Minimalny Przepływ Powietrza';

  @override
  String get maxAirflow => 'Maksymalny Przepływ Powietrza';

  @override
  String get pwm => 'PWM';

  @override
  String get ledType => 'Typ LED';

  @override
  String get connector => 'Złącze';

  @override
  String get controller => 'Kontroler';

  @override
  String get staticPressure => 'Ciśnienie Statyczne';

  @override
  String get flowDirection => 'Kierunek Przepływu';

  @override
  String get powerSupplyShrouded => 'Zasilacz Osłonięty';

  @override
  String get includedPsu => 'Zasilacz Wbudowany';

  @override
  String get transparentSidePanel => 'Przezroczysta Boczna Płyta';

  @override
  String get sidePanelType => 'Typ Bocznej Płyty';

  @override
  String get maxGpuLength => 'Maksymalna Długość GPU';

  @override
  String get maxCpuCoolerHeight => 'Maksymalna Wysokość Chłodzenia CPU';

  @override
  String get screenSize => 'Rozmiar Ekranu';

  @override
  String get resolution => 'Rozdzielczość';

  @override
  String get refreshRate => 'Częstotliwość Odświeżania';

  @override
  String get panelType => 'Typ Panelu';

  @override
  String get responseTime => 'Czas Reakcji';

  @override
  String get viewingAngle => 'Kąt Widzenia';

  @override
  String get aspectRatio => 'Proporcje';

  @override
  String get maxBrightness => 'Maksymalna Jasność';

  @override
  String get hdr => 'HDR';

  @override
  String get adaptiveSync => 'Adaptacyjna Synchronizacja';

  @override
  String get sata6Gbs => 'SATA 6 Gb/s';

  @override
  String get sata3Gbs => 'SATA 3 Gb/s';

  @override
  String get u2Ports => 'Porty U.2';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get argb5vHeaders => 'Złącza ARGB 5V';

  @override
  String get rgb12vHeaders => 'Złącza RGB 12V';

  @override
  String get internal35BayAmount => 'Zasobniki 3.5\"';

  @override
  String get internal25BayAmount => 'Zasobniki 2.5\"';

  @override
  String get external525BayAmount => 'Zasobniki Zewnętrzne 5.25\"';

  @override
  String get external35BayAmount => 'Zasobniki Zewnętrzne 3.5\"';

  @override
  String get waterCooled => 'Chłodzenie Wodne';

  @override
  String get airCooled => 'Chłodzenie Powietrzne';

  @override
  String get heroTitle =>
      'Nie wiesz od czego zacząć?\npo prostu rozwiąż ten krótki quiz, aby rozpocząć';

  @override
  String get heroDescription =>
      'Oferujemy generacje buildów, kompatybilność, konwersję cen, buildy społeczności i dyskusje na forum';

  @override
  String get buildGenerations => 'generacje buildów';

  @override
  String get compatibility => 'kompatybilność';

  @override
  String get priceConversion => 'konwersję cen';

  @override
  String get communityBuilds => 'buildy społeczności';

  @override
  String get forumDiscussions => 'dyskusje na forum';

  @override
  String get appName => 'KAZABUILD';

  @override
  String get unread => 'Nieprzeczytane';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get messages => 'Wiadomości';

  @override
  String get messagesDescription =>
      'Połącz się i komunikuj z innymi użytkownikami.';

  @override
  String get searchNotifications => 'Szukaj powiadomień...';

  @override
  String get searchMessages => 'Szukaj wiadomości...';

  @override
  String get noFeaturedBuilds => 'Nie wybrano jeszcze wyróżnionych buildów';

  @override
  String get featuredBuilds => 'Wyróżnione Buildy';

  @override
  String get couldNotLoadFeaturedBuilds =>
      'Nie można załadować wyróżnionych buildów';

  @override
  String get pcBuilder => 'Konfigurator PC';

  @override
  String get configurePcBuild =>
      'Skonfiguruj swój niestandardowy build PC z sprawdzaniem kompatybilności.';

  @override
  String get buildSuccessfullySaved =>
      'Build został pomyślnie zapisany w Twoim profilu';

  @override
  String get replies => 'Odpowiedzi';

  @override
  String get noRepliesYet => 'Brak odpowiedzi. Bądź pierwszy!';

  @override
  String get signInToContinue => 'Zaloguj się, aby kontynuować swoją podróż';

  @override
  String get compatibleProducts => 'Kompatybilne Produkty';

  @override
  String compatibleProductsCount(Object count) {
    return 'Kompatybilne Produkty ($count)';
  }

  @override
  String compatibleProductsCountPage(Object count, Object page) {
    return 'Kompatybilne Produkty ($count) • Strona $page';
  }

  @override
  String get page => 'Strona';

  @override
  String get compare => 'Porównaj';

  @override
  String compareCount(Object max, Object selected) {
    return 'Porównaj ($selected/$max)';
  }

  @override
  String get clear => 'Wyczyść';

  @override
  String get clearFilters => 'Wyczyść Filtry';

  @override
  String get compatibilityFilter => 'Filtr Kompatybilności';

  @override
  String get componentComparison => 'Porównanie Komponentów';

  @override
  String get spec => 'Specyfikacja';

  @override
  String get previous => 'Poprzednia';

  @override
  String get next => 'Następna';

  @override
  String get searchProcessors => 'Szukaj procesorów...';

  @override
  String maxComparisonLimit(Object max) {
    return 'Możesz porównać maksymalnie $max komponentów jednocześnie.';
  }

  @override
  String get clearSelection => 'Wyczyść Wybór';

  @override
  String get homeQuizCardTitle => 'Dobierz Zestaw PC';

  @override
  String get homeQuizCardBadge => 'Polecane dla Początkujących';

  @override
  String get homeQuizCardDescription =>
      'Odpowiedz na 4 proste pytania, aby otrzymać 3 gotowe zestawy PC dopasowane do Twoich potrzeb i budżetu.';

  @override
  String get homeQuizCardAction => 'Rozpocznij Kreator';

  @override
  String get homeBuilderCardTitle => 'Złóż Komputer Samodzielnie';

  @override
  String get homeBuilderCardBadge => 'Pełna Kontrola Ręczna';

  @override
  String get homeBuilderCardDescription =>
      'Wybierz każdy podzespół ręcznie z automatycznym sprawdzaniem kompatybilności i szacowaniem cen.';

  @override
  String get homeBuilderCardAction => 'Otwórz Konfigurator PC';

  @override
  String get quizIntroTitle => 'Dobierzmy Odpowiedni Komputer dla Ciebie!';

  @override
  String get quizIntroSubtitle =>
      'Odpowiedz na 4 krótkie pytania w około minutę, aby otrzymać 3 dopasowane zestawy PC!';

  @override
  String get quizIntroStep1Title =>
      '1. Powiedz nam, do czego będzie służył komputer';

  @override
  String get quizIntroStep1Desc =>
      'Wybierz codzienne zadania, gry, pracę kreatywną lub specjalistyczne programy.';

  @override
  String get quizIntroStep2Title => '2. Wybierz priorytety i budżet';

  @override
  String get quizIntroStep2Desc =>
      'Wskaż, co jest dla Ciebie najważniejsze i wybierz przedział cenowy w PLN.';

  @override
  String get quizIntroStep3Title => '3. Porównaj 3 dopasowane zestawy';

  @override
  String get quizIntroStep3Desc =>
      'Sprawdź specjalnie przygotowane opisy dla każdego poziomu cenowego, aby zobaczyć, który najlepiej odpowiada Twoim potrzebom.';

  @override
  String get quizIntroForSomeoneElseTitle =>
      'Składasz komputer dla kogoś innego?';

  @override
  String get quizIntroForSomeoneElseDesc =>
      'Po prostu odpowiadaj na pytania tak, jakbyś był osobą, która będzie korzystać z tego komputera!';

  @override
  String get quizIntroSignInTitle =>
      'Wymagane logowanie, aby wygenerować zestawy';

  @override
  String get quizIntroSignInDesc =>
      'Zaloguj się najpierw, abyśmy mogli zapisać Twoje odpowiedzi i wygenerować 3 spersonalizowane zestawy PC.';

  @override
  String get quizIntroStartButton => 'Rozpocznij Ankietę';

  @override
  String get quizNoQuestions => 'Brak dostępnych pytań';

  @override
  String get quizErrorLoading => 'Błąd ładowania pytań';

  @override
  String quizStepOf(Object current, Object total) {
    return 'Krok $current z $total';
  }

  @override
  String get quizSelectOneHint => 'Wybierz jedną opcję';

  @override
  String get quizSelectMultipleHint => 'Możesz wybrać jedną lub więcej opcji';

  @override
  String get quizOptionalHint =>
      'Opcjonalne — wybierz ważne dla Ciebie cechy lub pomiń ten krok';

  @override
  String get quizBack => 'Wstecz';

  @override
  String get quizSkip => 'Pomiń';

  @override
  String get quizGenerateBuilds => 'Generuj Zestawy';

  @override
  String get quizSelectionRequiredTitle => 'Wymagany wybór';

  @override
  String get quizSelectionRequiredMessage =>
      'Wybierz co najmniej jedną odpowiedź, aby kontynuować.';

  @override
  String get quizOk => 'OK';

  @override
  String get quizGeneratingTitle => 'Generowanie 3 polecanych zestawów...';

  @override
  String get quizGeneratingSubtitle =>
      'Dopasowujemy kompatybilne podzespoły w PLN na podstawie Twoich odpowiedzi.';

  @override
  String get quizNoMatchingComponents =>
      'Nie znaleziono podzespołów pasujących do Twoich odpowiedzi. Rozwiąż quiz ponownie i zmień wybrane opcje.';

  @override
  String get quizGenerationFailed =>
      'Nie udało się wygenerować zestawów. Spróbuj ponownie.';

  @override
  String get quizTryAgain => 'Spróbuj Ponownie';

  @override
  String get quizRetake => 'Powtórz Quiz';

  @override
  String get quizQ01Usage => 'Do czego głównie będziesz używać tego komputera?';

  @override
  String get quizAUsageEverydayTitle => 'Codzienny Użytek i Nauka';

  @override
  String get quizAUsageEverydayDesc =>
      'Przeglądanie internetu, filmy, pakiet biurowy i zajęcia online.';

  @override
  String get quizAUsageGamingTitle => 'Gry Komputerowe';

  @override
  String get quizAUsageGamingDesc =>
      'Płynne granie w nowoczesne gry 3D z dobrą jakością grafiki.';

  @override
  String get quizAUsageCreativeTitle => 'Obróbka Zdjęć i Wideo';

  @override
  String get quizAUsageCreativeDesc =>
      'Montaż filmów, grafika komputerowa, rysowanie i tworzenie treści.';

  @override
  String get quizAUsage3dTitle => 'Projektowanie 3D i Inżynieria';

  @override
  String get quizAUsage3dDesc =>
      'Modelowanie 3D, programy CAD, architektura i renderowanie.';

  @override
  String get quizAUsageCodingAiTitle => 'Programowanie, Dane i AI';

  @override
  String get quizAUsageCodingAiDesc =>
      'Tworzenie oprogramowania, analiza danych i praca ze sztuczną inteligencją.';

  @override
  String get quizAUsageStreamingTitle => 'Streaming i Muzyka';

  @override
  String get quizAUsageStreamingDesc =>
      'Transmisje na żywo, nagrywanie wideo oraz produkcja muzyki.';

  @override
  String get quizQ02Workload => 'Jak wymagające są Twoje codzienne zadania?';

  @override
  String get quizAWorkloadLightTitle => 'Lekkie i Podstawowe';

  @override
  String get quizAWorkloadLightDesc =>
      'Podstawowe aplikacje, kilka kart przeglądarki lub okazjonalne lekkie gry.';

  @override
  String get quizAWorkloadModerateTitle => 'Regularna Wielozadaniowość';

  @override
  String get quizAWorkloadModerateDesc =>
      'Wiele otwartych programów, regularne granie lub projekty hobbystyczne.';

  @override
  String get quizAWorkloadHeavyTitle => 'Intensywna Codzienna Praca';

  @override
  String get quizAWorkloadHeavyDesc =>
      'Długie sesje w grach, duże pliki lub wymagające oprogramowanie.';

  @override
  String get quizAWorkloadProTitle => 'Profesjonalna Stacja Robocza';

  @override
  String get quizAWorkloadProDesc =>
      'Praca zawodowa z renderowaniem, trenowaniem AI lub ciężką produkcją.';

  @override
  String get quizQ03Priority =>
      'Co jest dla Ciebie najważniejsze w komputerze?';

  @override
  String get quizAPriorityGraphicsTitle => 'Mocna Grafika';

  @override
  String get quizAPriorityGraphicsDesc =>
      'Więcej detali graficznych i wyższa ostrość obrazu na monitorze.';

  @override
  String get quizAPriorityMultitaskingTitle => 'Szybka Wielozadaniowość';

  @override
  String get quizAPriorityMultitaskingDesc =>
      'Dodatkowe rdzenie procesora do płynnej pracy w wielu programach naraz.';

  @override
  String get quizAPriorityQuietTitle => 'Cicha Praca';

  @override
  String get quizAPriorityQuietDesc =>
      'Niski poziom hałasu wentylatorów do skupienia, nagrywania lub wspólnych pokoi.';

  @override
  String get quizAPriorityReliabilityTitle => 'Szybki i Niezawodny Dysk';

  @override
  String get quizAPriorityReliabilityDesc =>
      'Dysk SSD zapewniający szybkie uruchamianie systemu i programów.';

  @override
  String get quizAPriorityLooksTitle => 'Nowoczesny Wygląd i Podświetlenie';

  @override
  String get quizAPriorityLooksDesc =>
      'Estetyczna obudowa i konfigurowalne podświetlenie RGB.';

  @override
  String get quizQ04Budget => 'Jaki jest Twój budżet?';

  @override
  String get quizABudgetEntryTitle => '2 000 – 3 200 zł';

  @override
  String get quizABudgetEntryDesc =>
      'Poziom podstawowy do codziennego użytku i lekkich zadań.';

  @override
  String get quizABudgetBalancedTitle => '3 200 – 4 800 zł';

  @override
  String get quizABudgetBalancedDesc =>
      'Zrównoważona cena i wydajność dla większości użytkowników.';

  @override
  String get quizABudgetMidHighTitle => '4 800 – 7 000 zł';

  @override
  String get quizABudgetMidHighDesc =>
      'Wyższa średnia półka do płynnych gier i pracy twórczej.';

  @override
  String get quizABudgetPerformanceTitle => '7 000 – 10 500 zł';

  @override
  String get quizABudgetPerformanceDesc =>
      'Wysoka wydajność do wymagających gier i ciężkich programów.';

  @override
  String get quizABudgetEnthusiastTitle => '10 500 – 15 000 zł';

  @override
  String get quizABudgetEnthusiastDesc =>
      'Sprzęt najwyższej klasy zapewniający maksymalną moc i zapas na lata.';

  @override
  String get quizResultsSignInPrompt =>
      'Zaloguj się, aby zobaczyć swoje spersonalizowane rekomendacje.';

  @override
  String get quizResultsTitle => 'Twoje Polecane Zestawy';

  @override
  String get quizResultsSubtitle =>
      'Na podstawie Twoich odpowiedzi przygotowaliśmy 3 kompatybilne zestawy w różnych przedziałach cenowych.';

  @override
  String get quizResultsEmptyTitle =>
      'Nie wygenerowano zestawów dla Twoich odpowiedzi.';

  @override
  String get quizResultsEmptySubtitle =>
      'Spróbuj zmienić wybrane preferencje i uruchomić quiz ponownie.';

  @override
  String get quizResultsLoadError => 'Nie udało się załadować Twoich zestawów.';

  @override
  String get quizResultsBuildOwnButton => 'Złóż Własny Komputer';

  @override
  String get quizResultsEstimatedPrice => 'Szacowana cena';

  @override
  String get quizResultsPriceDisclaimer =>
      'Szacowana suma w PLN. Sprawdź aktualne ceny bezpośrednio u sprzedawców.';

  @override
  String get quizResultsWhyFitsTitle => 'Dlaczego ten zestaw do Ciebie pasuje';

  @override
  String quizResultsBestForLabel(Object usages) {
    return 'Dopasowany do: $usages';
  }

  @override
  String quizResultsShowAllComponents(Object count) {
    return 'Pokaż wszystkie podzespoły ($count)';
  }

  @override
  String get quizResultsLoadingComponents => 'Ładowanie podzespołów...';

  @override
  String get quizResultsComponentsUnavailable => 'Podzespoły niedostępne';

  @override
  String get quizResultsCustomizeButton => 'Dostosuj w Konfiguratorze';

  @override
  String get quizResultsDefaultSummary =>
      'Zrównoważony zestaw dopasowany do Twoich preferencji.';

  @override
  String get quizTierBudgetBadge => 'Oszczędny';

  @override
  String get quizTierBudgetTitle => 'Zestaw Ekonomiczny';

  @override
  String get quizTierBudgetSummary =>
      'Spełnia najważniejsze wymagania przy zachowaniu ceny w dolnej granicy Twojego budżetu.';

  @override
  String get quizTierBalancedBadge => 'Zrównoważony Wybór';

  @override
  String get quizTierBalancedTitle => 'Polecany Uniwersalny';

  @override
  String get quizTierBalancedSummary =>
      'Zapewnia najlepszy balans między codzienną szybkością, wydajnością graficzną a ceną.';

  @override
  String get quizTierPerformanceBadge => 'Maksymalna Moc';

  @override
  String get quizTierPerformanceTitle => 'Zestaw Wydajnościowy';

  @override
  String get quizTierPerformanceSummary =>
      'Wykorzystuje górny zakres budżetu dla mocniejszych podzespołów i dłuższego zapasu wydajności.';

  @override
  String get quizHighlightHighVramGpu =>
      'Karta graficzna z dużą pamięcią do wymagających gier 3D, renderowania i zaawansowanej grafiki.';

  @override
  String get quizHighlightCapableGpu =>
      'Dedykowana karta graficzna odpowiednia do płynnego grania i pracy w aplikacjach twórczych.';

  @override
  String get quizHighlightMultiCoreCpu =>
      'Wielordzeniowy procesor zapewniający płynną pracę przy wielu otwartych programach.';

  @override
  String get quizHighlightLargeRam =>
      'Duża ilość pamięci RAM do obszernych projektów, montażu i pracy wielozadaniowej.';

  @override
  String get quizHighlightSolidRam =>
      'Solidna ilość pamięci RAM do wygodnej codziennej pracy i gier.';

  @override
  String get quizHighlightFastSsd =>
      'Szybki dysk SSD gwarantujący sprawne uruchamianie systemu i krótkie czasy ładowania.';

  @override
  String get quizHighlightQuietCooling =>
      'Ciche chłodzenie dobrane z myślą o komfortowej, cichej pracy na co dzień.';

  @override
  String get quizHighlightHighResMonitor =>
      'Monitor o wysokiej rozdzielczości zapewniający ostry obraz i większą przestrzeń roboczą.';

  @override
  String get quizHighlightHighRefreshMonitor =>
      'Monitor o wysokim odświeżaniu gwarantujący płynny ruch i szybką reakcję w grach.';

  @override
  String get quizHighlightRgbAesthetics =>
      'Podzespoły gotowe do podświetlenia zapewniające nowoczesny, personalizowany wygląd.';

  @override
  String get adminQuizKeyNotice =>
      'Uwaga: Główne pytania i odpowiedzi używają stałych kluczy bazy danych powiązanych z logiką generowania zestawów i tłumaczeniami aplikacji. Nie zmieniaj nazw głównych kluczy bez jednoczesnej aktualizacji backendu i tłumaczeń.';

  @override
  String adminQuizKeyLabel(Object key) {
    return 'Klucz: $key';
  }

  @override
  String get quizHighlightLowestCostOption =>
      'Najbardziej opłacalny wybór w Twoim budżecie, zostawiający zapas na akcesoria lub oszczędności.';

  @override
  String get quizHighlightStrongestGraphics =>
      'Zawiera najmocniejszą kartę graficzną spośród 3 propozycji dla najlepszej jakości obrazu.';

  @override
  String get quizHighlightStrongestProcessor =>
      'Zawiera najwydajniejszy procesor spośród 3 propozycji do najbardziej wymagających zadań.';

  @override
  String get quizHighlightBestDisplayOption =>
      'Obejmuje najostrzejszy lub najbardziej płynny monitor spośród wszystkich 3 zestawów.';

  @override
  String get quizHighlightNvmeStorage =>
      'Ultraszybki dysk NVMe zapewniający błyskawiczny start systemu i wczytywanie plików.';

  @override
  String get quizHighlightLargeStorage =>
      'Duża przestrzeń dyskowa (2 TB+) na obszerne gry, filmy i projekty.';

  @override
  String get quizHighlightDdr5Platform =>
      'Nowoczesna platforma DDR5 gotowa na szybszą pamięć i łatwą rozbudowę w przyszłości.';

  @override
  String get quizHighlightWifiReady =>
      'Płyta główna z wbudowanym Wi-Fi pozwala od razu połączyć się bezprzewodowo.';

  @override
  String get quizHighlightUpgradeHeadroom =>
      'Dodatkowe gniazda RAM i zapas mocy zasilacza ułatwiają późniejszą rozbudowę.';

  @override
  String get quizHighlightLiquidCooling =>
      'Chłodzenie wodne procesora utrzymuje niskie temperatury podczas długiego obciążenia.';

  @override
  String get quizHighlightHighEfficiencyPsu =>
      'Zasilacz o wysokiej sprawności ogranicza straty energii i nagrzewanie się sprzętu.';

  @override
  String get quizHighlightWideIpsOledDisplay =>
      'Duży monitor 27\"+ z matrycą IPS lub OLED zapewniający świetne kolory i wygodę pracy.';
}
