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
  String get appTitle => 'Kaza Build';

  @override
  String get exploreBuilds => 'Przeglądaj buildy';

  @override
  String get discoverAmazingBuilds =>
      'Odkrywaj niesamowite buildy PC tworzone przez społeczność';

  @override
  String get searchBuilds => 'Szukaj buildów...';

  @override
  String get myBuilds => 'Moje buildy';

  @override
  String get takeQuiz => 'Rozwiąż quiz';

  @override
  String get startBuild => 'Rozpocznij build';

  @override
  String get close => 'Zamknij';

  @override
  String get addToBuild => 'Dodaj do builda';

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
  String get clearAllFilters => 'Wyczyść wszystkie filtry';

  @override
  String buildsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count builda',
      many: '$count buildów',
      few: '$count buildy',
      one: '$count build',
    );
    return '$_temp0';
  }

  @override
  String get home => 'Strona główna';

  @override
  String get explore => 'Przeglądaj';

  @override
  String get parts => 'Części';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Ustawienia';

  @override
  String get logout => 'Wyloguj się';

  @override
  String get login => 'Zaloguj się';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get welcomeBack => 'Witaj ponownie!';

  @override
  String get pcBuildingPlatform => 'Platforma do budowania PC';

  @override
  String get buildNow => 'Utwórz build';

  @override
  String get openInBuilder => 'Otwórz w konfiguratorze';

  @override
  String get guides => 'Przewodniki';

  @override
  String get forums => 'Forum';

  @override
  String get adminPanel => 'Panel administratora';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get welcome => 'Witaj';

  @override
  String get viewProfile => 'Zobacz profil';

  @override
  String get cpu => 'Procesor';

  @override
  String get gpu => 'Karta graficzna';

  @override
  String get motherboard => 'Płyta główna';

  @override
  String get memoryRam => 'Pamięć (RAM)';

  @override
  String get storage => 'Dysk';

  @override
  String get powerSupply => 'Zasilacz';

  @override
  String get cooler => 'Chłodzenie';

  @override
  String get caseFan => 'Wentylator obudowy';

  @override
  String get pcCase => 'Obudowa';

  @override
  String get monitor => 'Monitor';

  @override
  String get saveBuild => 'Zapisz build';

  @override
  String get buildName => 'Nazwa builda';

  @override
  String get description => 'Opis (opcjonalnie)';

  @override
  String get tags => 'Tagi (opcjonalnie)';

  @override
  String get noTagsAvailable => 'Brak dostępnych tagów';

  @override
  String get errorLoadingTags => 'Błąd ładowania tagów';

  @override
  String get buildSavedSuccessfully => 'Build zapisany pomyślnie!';

  @override
  String get failedToSaveBuild => 'Nie udało się zapisać builda';

  @override
  String get startNewBuild => 'Rozpocząć nowy build?';

  @override
  String get unsavedChanges =>
      'Masz niezapisane zmiany. Czy na pewno chcesz wyczyścić obecny build?';

  @override
  String get clearBuild => 'Wyczyść build';

  @override
  String get postBuild => 'Opublikuj build';

  @override
  String get enterBuildName => 'Wprowadź nazwę dla swojego builda';

  @override
  String get describeBuild => 'Opisz swój build...';

  @override
  String get pleaseEnterName => 'Wpisz nazwę';

  @override
  String get all => 'Wszystkie';

  @override
  String get any => 'Dowolne';

  @override
  String get noGuidesFound => 'Nie znaleziono przewodników w tej kategorii';

  @override
  String get guidesTitle => 'Przewodniki budowania PC';

  @override
  String get guidesDescription =>
      'Ucz się z przewodników i samouczków przygotowanych przez ekspertów';

  @override
  String get newest => 'Najnowsze';

  @override
  String get oldest => 'Najstarsze';

  @override
  String get troubleshooting => 'Rozwiązywanie problemów';

  @override
  String get buildAdvice => 'Porady dotyczące budowy';

  @override
  String get showOffBuild => 'Pochwal się swoim buildem';

  @override
  String get startDiscussion => 'Rozpocznij dyskusję';

  @override
  String get noPostsFound => 'Nie znaleziono postów';

  @override
  String get error => 'Błąd';

  @override
  String get searchPosts => 'Szukaj postów...';

  @override
  String get frequentlyAskedQuestions => 'Często zadawane pytania';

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
      'Tworzenie builda PC jest łatwe! Kliknij „Utwórz build” w menu nawigacyjnym, a nasz interaktywny kreator przeprowadzi Cię przez cały proces. Możesz wybierać komponenty z różnych kategorii, takich jak procesor, karta graficzna, RAM, dysk i wiele innych. Nasz system pomoże sprawdzić kompatybilność i zasugeruje optymalne konfiguracje na podstawie Twoich potrzeb i budżetu.';

  @override
  String get arePricesUpToDate => 'Czy ceny komponentów są aktualne?';

  @override
  String get arePricesUpToDateAnswer =>
      'Dążymy do tego, aby nasza baza danych komponentów i ceny były jak najbardziej aktualne. Jednak ceny mogą często się zmieniać na rynku. Zalecamy sprawdzenie najnowszych cen u oficjalnych sprzedawców przed zakupem. Nasza platforma zapewnia dobre oszacowanie, aby pomóc w planowaniu budżetu.';

  @override
  String get canIShareMyBuilds => 'Czy mogę udostępniać swoje buildy innym?';

  @override
  String get canIShareMyBuildsAnswer =>
      'Oczywiście! KAZABUILD został zaprojektowany jako platforma społecznościowa. Możesz udostępniać swoje buildy społeczności, zbierać opinie i inspirować innych. Możesz również przeglądać buildy utworzone przez innych użytkowników, zapisywać ulubione i uczyć się z różnych konfiguracji.';

  @override
  String get howDoICheckCompatibility =>
      'Jak sprawdzić kompatybilność komponentów?';

  @override
  String get howDoICheckCompatibilityAnswer =>
      'Nasz kreator buildów automatycznie sprawdza kompatybilność komponentów podczas ich wybierania. System weryfikuje między innymi zgodność gniazd, wymagania dotyczące zasilacza i rozmiar obudowy. Jeśli wystąpią problemy z kompatybilnością, otrzymasz powiadomienie z sugestiami kompatybilnych alternatyw.';

  @override
  String get isKazabuildFree => 'Czy KAZABUILD jest darmowy?';

  @override
  String get isKazabuildFreeAnswer =>
      'Tak! KAZABUILD jest całkowicie darmowy. Możesz tworzyć nieograniczoną liczbę buildów, przeglądać społeczność, uczestniczyć w dyskusjach na forum i korzystać ze wszystkich naszych przewodników i zasobów bez żadnych kosztów. Wystarczy utworzyć konto, aby rozpocząć i odblokować dodatkowe funkcje, takie jak zapisywanie buildów i udział w dyskusjach.';

  @override
  String get howCanIGetHelp => 'Jak mogę uzyskać pomoc z moim buildem?';

  @override
  String get howCanIGetHelpAnswer =>
      'W KAZABUILD pomoc można uzyskać na kilka sposobów. Możesz zadać pytanie na naszym forum, gdzie doświadczeni konstruktorzy i entuzjaści chętnie pomogą. Możesz też przejrzeć obszerną sekcję przewodników z samouczkami i poradami. Dodatkowo możesz komentować podobne buildy w społeczności, aby uzyskać konkretne wskazówki.';

  @override
  String get canISaveMultipleBuilds => 'Czy mogę zapisywać wiele buildów?';

  @override
  String get canISaveMultipleBuildsAnswer =>
      'Tak! Po utworzeniu konta możesz zapisywać wiele buildów i wracać do nich w dowolnym momencie. To idealne rozwiązanie do planowania buildów o różnym przeznaczeniu, takich jak komputery do gier, tworzenia treści czy stacje robocze. Możesz również edytować, duplikować i udostępniać zapisane buildy.';

  @override
  String get links => 'Linki';

  @override
  String get info => 'Informacje';

  @override
  String get aboutUs => 'O nas';

  @override
  String get contactFeedback => 'Kontakt i opinie';

  @override
  String get copyright => '© KAZA BUILD';

  @override
  String get builds => 'Buildy';

  @override
  String get pcPartsCategories => 'Kategorie części PC';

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
      other: '$count produktu',
      many: '$count produktów',
      few: '$count produkty',
      one: '$count produkt',
    );
    return '$_temp0';
  }

  @override
  String get priceNotAvailable => 'Cena niedostępna';

  @override
  String get manageAccountSettings =>
      'Zarządzaj ustawieniami konta i preferencjami';

  @override
  String get profilePicture => 'Zdjęcie profilowe';

  @override
  String get profileInformation => 'Informacje profilowe';

  @override
  String get displayName => 'Nazwa wyświetlana';

  @override
  String get username => 'Nazwa użytkownika';

  @override
  String get usernameCannotBeChanged =>
      'Nazwa użytkownika nie może zostać zmieniona';

  @override
  String get bio => 'Biografia';

  @override
  String get notSet => 'Nie ustawiono';

  @override
  String get phoneNumber => 'Numer telefonu';

  @override
  String get address => 'Adres';

  @override
  String get privacySecurity => 'Prywatność i bezpieczeństwo';

  @override
  String get profilePrivacy => 'Prywatność profilu';

  @override
  String get private => 'Prywatny';

  @override
  String get public => 'Publiczny';

  @override
  String get changePassword => 'Zmień hasło';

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
  String get chooseFromGallery => 'Wybierz z galerii';

  @override
  String get takePhoto => 'Zrób zdjęcie';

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
  String get editAddress => 'Edytuj adres';

  @override
  String get country => 'Kraj';

  @override
  String get provinceState => 'Województwo / stan';

  @override
  String get city => 'Miasto';

  @override
  String get street => 'Ulica';

  @override
  String get number => 'Numer';

  @override
  String get postalCode => 'Kod pocztowy';

  @override
  String get apartmentOptional => 'Mieszkanie (opcjonalnie)';

  @override
  String get displayNameMustBeAtLeast4 =>
      'Nazwa wyświetlana musi mieć co najmniej 4 znaki';

  @override
  String get enterDisplayName => 'Wprowadź nazwę wyświetlaną';

  @override
  String get enterBio => 'Wprowadź biografię';

  @override
  String get enterPhoneNumber => 'Wprowadź numer telefonu';

  @override
  String get manufacturer => 'Producent';

  @override
  String get type => 'Typ';

  @override
  String get releaseDate => 'Data wydania';

  @override
  String get email => 'E-mail';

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
  String get noImage => 'Brak obrazu';

  @override
  String get clickToViewComponents => 'Kliknij, aby zobaczyć komponenty';

  @override
  String get components => 'Komponenty';

  @override
  String get comments => 'Komentarze';

  @override
  String get noImageAvailable => 'Brak obrazu';

  @override
  String get postedOn => 'Opublikowano';

  @override
  String get wishlistBuild => 'Dodaj do listy życzeń';

  @override
  String get noComponentsListed => 'Brak wymienionych komponentów';

  @override
  String fromVendors(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sprzedawcy',
      many: '$count sprzedawców',
      few: '$count sprzedawców',
      one: '$count sprzedawcy',
    );
    return 'od $_temp0';
  }

  @override
  String get signInToComment => 'Zaloguj się, aby skomentować ten build';

  @override
  String get pleaseSignInToComment =>
      'Zaloguj się, aby komentować. Użyj nawigacji, aby przejść do logowania.';

  @override
  String get writeComment => 'Napisz komentarz...';

  @override
  String get post => 'Opublikuj';

  @override
  String get pleaseSignInToCommentShort => 'Zaloguj się, aby komentować';

  @override
  String get failedToLoadComments => 'Nie udało się załadować komentarzy';

  @override
  String get noCommentsYet => 'Brak komentarzy. Skomentuj jako pierwsza osoba!';

  @override
  String get pleaseSignInToRate => 'Zaloguj się, aby ocenić ten build.';

  @override
  String get pleaseSignInToRateBuilds => 'Zaloguj się, aby oceniać buildy';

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
  String get similarBuilds => 'Podobne buildy';

  @override
  String get series => 'Seria';

  @override
  String get socket => 'Gniazdo';

  @override
  String get chipset => 'Chipset';

  @override
  String get formFactor => 'Format';

  @override
  String get memoryType => 'Typ pamięci';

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
  String get baseClock => 'Taktowanie bazowe';

  @override
  String get boostClock => 'Taktowanie boost';

  @override
  String get coreCount => 'Liczba rdzeni';

  @override
  String get threads => 'Wątki';

  @override
  String get vram => 'VRAM';

  @override
  String get microarchitecture => 'Mikroarchitektura';

  @override
  String get coreFamily => 'Rodzina rdzeni';

  @override
  String get totalCores => 'Całkowita liczba rdzeni';

  @override
  String get pCores => 'Rdzenie P';

  @override
  String get eCores => 'Rdzenie E';

  @override
  String get l1Cache => 'Pamięć podręczna L1';

  @override
  String get l2Cache => 'Pamięć podręczna L2';

  @override
  String get l3Cache => 'Pamięć podręczna L3';

  @override
  String get l4Cache => 'Pamięć podręczna L4';

  @override
  String get lithography => 'Litografia';

  @override
  String get packaging => 'Opakowanie';

  @override
  String get includesCooler => 'Zawiera chłodzenie';

  @override
  String get smtSupport => 'Obsługa SMT';

  @override
  String get eccSupport => 'Obsługa ECC';

  @override
  String get integratedGraphics => 'Zintegrowana grafika';

  @override
  String get memoryClock => 'Taktowanie pamięci';

  @override
  String get memoryBusWidth => 'Szerokość szyny pamięci';

  @override
  String get slotWidth => 'Szerokość (sloty)';

  @override
  String get totalSlots => 'Liczba slotów';

  @override
  String get coolingType => 'Typ chłodzenia';

  @override
  String get frameSync => 'Synchronizacja klatek';

  @override
  String get ramSlots => 'Gniazda RAM';

  @override
  String get maxRam => 'Maks. pamięć RAM';

  @override
  String get cpuFanHeaders => 'Złącza wentylatorów CPU';

  @override
  String get caseFanHeaders => 'Złącza wentylatorów obudowy';

  @override
  String get pumpHeaders => 'Złącza pompy';

  @override
  String get audioChipset => 'Chipset audio';

  @override
  String get maxAudioChannels => 'Maksymalna liczba kanałów audio';

  @override
  String get raidSupport => 'Obsługa RAID';

  @override
  String get biosFlashback => 'BIOS Flashback';

  @override
  String get clearCmos => 'Czyszczenie CMOS';

  @override
  String get casLatency => 'Opóźnienie CAS';

  @override
  String get timings => 'Timingi';

  @override
  String get modules => 'Moduły';

  @override
  String get moduleCapacity => 'Pojemność modułu';

  @override
  String get ecc => 'ECC';

  @override
  String get registered => 'Pamięć rejestrowana';

  @override
  String get heatSpreader => 'Rozpraszacz ciepła';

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
  String get efficiency => 'Sprawność';

  @override
  String get modularity => 'Modularność';

  @override
  String get fanless => 'Bezwentylatorowy';

  @override
  String get radiatorSize => 'Rozmiar chłodnicy';

  @override
  String get fanSize => 'Rozmiar wentylatora';

  @override
  String get fanQuantity => 'Liczba wentylatorów';

  @override
  String get minFanSpeed => 'Minimalna prędkość wentylatora';

  @override
  String get maxFanSpeed => 'Maksymalna prędkość wentylatora';

  @override
  String get minNoise => 'Minimalny hałas';

  @override
  String get maxNoise => 'Maksymalny hałas';

  @override
  String get fanlessOperation => 'Praca bezwentylatorowa';

  @override
  String get size => 'Rozmiar';

  @override
  String get quantity => 'Ilość';

  @override
  String get minAirflow => 'Minimalny przepływ powietrza';

  @override
  String get maxAirflow => 'Maksymalny przepływ powietrza';

  @override
  String get pwm => 'PWM';

  @override
  String get ledType => 'Typ LED';

  @override
  String get connector => 'Złącze';

  @override
  String get controller => 'Kontroler';

  @override
  String get staticPressure => 'Ciśnienie statyczne';

  @override
  String get flowDirection => 'Kierunek przepływu';

  @override
  String get powerSupplyShrouded => 'Zasilacz osłonięty';

  @override
  String get includedPsu => 'Zasilacz w zestawie';

  @override
  String get transparentSidePanel => 'Przezroczysty panel boczny';

  @override
  String get sidePanelType => 'Typ panelu bocznego';

  @override
  String get maxGpuLength => 'Maksymalna długość GPU';

  @override
  String get maxCpuCoolerHeight => 'Maksymalna wysokość chłodzenia CPU';

  @override
  String get screenSize => 'Rozmiar ekranu';

  @override
  String get resolution => 'Rozdzielczość';

  @override
  String get refreshRate => 'Częstotliwość odświeżania';

  @override
  String get panelType => 'Typ panelu';

  @override
  String get responseTime => 'Czas reakcji';

  @override
  String get viewingAngle => 'Kąt widzenia';

  @override
  String get aspectRatio => 'Proporcje';

  @override
  String get maxBrightness => 'Maksymalna jasność';

  @override
  String get hdr => 'HDR';

  @override
  String get adaptiveSync => 'Synchronizacja adaptacyjna';

  @override
  String get sata6Gbs => 'SATA 6 gb/s';

  @override
  String get sata3Gbs => 'SATA 3 gb/s';

  @override
  String get u2Ports => 'Porty U.2';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get argb5vHeaders => 'Złącza ARGB 5V';

  @override
  String get rgb12vHeaders => 'Złącza RGB 12V';

  @override
  String get internal35BayAmount => 'Zatoki 3,5\"';

  @override
  String get internal25BayAmount => 'Zatoki 2,5\"';

  @override
  String get external525BayAmount => 'Zatoki zewnętrzne 5,25\"';

  @override
  String get external35BayAmount => 'Zatoki zewnętrzne 3,5\"';

  @override
  String get waterCooled => 'Chłodzenie wodne';

  @override
  String get airCooled => 'Chłodzenie powietrzne';

  @override
  String get heroTitle =>
      'Nie wiesz, od czego zacząć?\nRozwiąż krótki quiz i ruszaj z budową';

  @override
  String get heroDescription =>
      'Oferujemy generowanie buildów, kompatybilność, konwersję cen, buildy społeczności i dyskusje na forum';

  @override
  String get buildGenerations => 'generowanie buildów';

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
  String get messagesDescription => 'Kontaktuj się z innymi użytkownikami.';

  @override
  String get searchNotifications => 'Szukaj powiadomień...';

  @override
  String get searchMessages => 'Szukaj wiadomości...';

  @override
  String get noFeaturedBuilds => 'Nie wybrano jeszcze wyróżnionych buildów';

  @override
  String get featuredBuilds => 'Wyróżnione buildy';

  @override
  String get couldNotLoadFeaturedBuilds =>
      'Nie udało się załadować wyróżnionych buildów';

  @override
  String get pcBuilder => 'Konfigurator PC';

  @override
  String get configurePcBuild =>
      'Skonfiguruj własny build PC ze sprawdzaniem kompatybilności.';

  @override
  String get buildSuccessfullySaved =>
      'Build został pomyślnie zapisany w twoim profilu';

  @override
  String get replies => 'Odpowiedzi';

  @override
  String get noRepliesYet => 'Brak odpowiedzi. Odpowiedz jako pierwsza osoba!';

  @override
  String get signInToContinue => 'Zaloguj się, aby kontynuować';

  @override
  String get compatibleProducts => 'Kompatybilne produkty';

  @override
  String compatibleProductsCount(Object count) {
    return 'Kompatybilne produkty ($count)';
  }

  @override
  String compatibleProductsCountPage(Object count, Object page) {
    return 'Kompatybilne produkty ($count) • strona $page';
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
  String get clearFilters => 'Wyczyść filtry';

  @override
  String get compatibilityFilter => 'Filtr kompatybilności';

  @override
  String get componentComparison => 'Porównanie komponentów';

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
  String get clearSelection => 'Wyczyść wybór';

  @override
  String get unknown => 'Nieznany';

  @override
  String get user => 'Użytkownik';

  @override
  String get registrationSuccessfulPleaseCheckYourEmailToVerifyYour =>
      'Rejestracja przebiegła pomyślnie! Sprawdź swoją skrzynkę e-mail, aby zweryfikować konto.';

  @override
  String get passwordResetLinkSentPleaseCheckYourEmail =>
      'Link do resetowania hasła został wysłany! Sprawdź swoją skrzynkę e-mail.';

  @override
  String get passwordHasBeenResetSuccessfullyYouCanNowLog =>
      'Hasło zostało pomyślnie zresetowane! Możesz się teraz zalogować.';

  @override
  String get registrationConfirmedSuccessfullyYouCanNowLogIn =>
      'Rejestracja została potwierdzona! Możesz się teraz zalogować.';

  @override
  String get postCreatedSuccessfully => 'Post został utworzony!';

  @override
  String get postUpdatedSuccessfully => 'Post został zaktualizowany!';

  @override
  String get quickRead => 'Krótka lektura';

  @override
  String get underAMinute => 'Poniżej minuty';

  @override
  String minRead(Object round) {
    return '$round min czytania';
  }

  @override
  String get contentComingSoon => 'Treść pojawi się wkrótce.';

  @override
  String get messageSentSuccessfully => 'Wiadomość została wysłana!';

  @override
  String get messageUpdatedSuccessfully => 'Wiadomość została zaktualizowana!';

  @override
  String get messageDeletedSuccessfully => 'Wiadomość została usunięta!';

  @override
  String get invalidPostId => 'Nieprawidłowy identyfikator posta';

  @override
  String get backToForums => 'Wróć do forum';

  @override
  String get postNotFound => 'Nie znaleziono posta';

  @override
  String get errorLoadingPost => 'Błąd ładowania posta';

  @override
  String get userManagement => 'Zarządzanie użytkownikami';

  @override
  String get buildManagement => 'Zarządzanie buildami';

  @override
  String get forumModeration => 'Moderacja forum';

  @override
  String get partsManagement => 'Zarządzanie częściami';

  @override
  String get guidesManagement => 'Zarządzanie przewodnikami';

  @override
  String get quizManagement => 'Zarządzanie quizem';

  @override
  String get tagsManagement => 'Zarządzanie tagami';

  @override
  String get adminSettings => 'Ustawienia administratora';

  @override
  String get sendNotifications => 'Wysyłanie powiadomień';

  @override
  String get adminAccessDebug => 'Diagnostyka dostępu administratora';

  @override
  String get noUserLoggedIn => 'Brak zalogowanego użytkownika';

  @override
  String get pleaseLogInFirst => 'Najpierw się zaloguj';

  @override
  String get userInformation => 'Informacje o użytkowniku';

  @override
  String get userRole => 'Rola użytkownika';

  @override
  String get roleValue => 'Wartość roli';

  @override
  String get isAdministrator => 'Czy administrator';

  @override
  String get rawJsonRole => 'Rola z surowego JSON';

  @override
  String get checkConsoleLogs => 'Sprawdź logi konsoli';

  @override
  String get adminAccessGranted => 'Dostęp administratora: PRZYZNANY';

  @override
  String get adminAccessDenied => 'Dostęp administratora: ODMOWA';

  @override
  String get youHaveAdministratorPrivilegesAndCanAccessTheAdmin =>
      'Masz uprawnienia administratora i możesz korzystać z panelu administratora.';

  @override
  String youDoNotHaveAdministratorPrivilegesRequiredRolesAdministrator(
    Object name,
    Object valueText,
  ) {
    return 'Nie masz uprawnień administratora. Wymagane role: ADMINISTRATOR (6), OWNER (7) lub SYSTEM (8). Twoja rola: $name ($valueText).';
  }

  @override
  String get troubleshooting2 => 'Rozwiązywanie problemów:';

  @override
  String get step1CheckBrowserConsoleF12ForDetailedLogs =>
      '1. Sprawdź szczegółowe logi w konsoli przeglądarki (F12)';

  @override
  String get step2VerifyYourRoleInTheDatabaseIs =>
      '2. Upewnij się, że Twoja rola w bazie danych to ADMINISTRATOR, OWNER lub SYSTEM';

  @override
  String get step3TryLoggingOutAndLoggingBackIn =>
      '3. Spróbuj się wylogować i zalogować ponownie';

  @override
  String get step4CheckThatBackendIsReturningUserRoleCorrectly =>
      '4. Sprawdź, czy backend poprawnie zwraca UserRole';

  @override
  String get requiredRoles => 'Wymagane role';

  @override
  String get administratorValue6 => '• ADMINISTRATOR (wartość: 6)';

  @override
  String get ownerValue7 => '• OWNER (wartość: 7)';

  @override
  String get yourCurrentRole => 'Twoja obecna rola';

  @override
  String value(Object name, Object valueText) {
    return '• $name (wartość: $valueText)';
  }

  @override
  String get errorLoadingUserData => 'Błąd ładowania danych użytkownika';

  @override
  String get dashboard => 'Pulpit';

  @override
  String get users => 'Użytkownicy';

  @override
  String get quiz => 'Quiz';

  @override
  String get tags2 => 'Tagi';

  @override
  String get backToSite => 'Wróć do serwisu';

  @override
  String get admin => 'Administrator';

  @override
  String get createBuild => 'Utwórz build';

  @override
  String get exportText => 'Eksportuj';

  @override
  String get searchBuildsByNameAuthorOrId =>
      'Szukaj buildów po nazwie, autorze lub ID...';

  @override
  String errorLoadingBuilds2(Object error) {
    return 'Błąd ładowania buildów: $error';
  }

  @override
  String get totalBuilds => 'Wszystkie buildy';

  @override
  String get published => 'Opublikowane';

  @override
  String get drafts => 'Szkice';

  @override
  String get official => 'Oficjalne';

  @override
  String get userId => 'ID użytkownika';

  @override
  String get buildId => 'ID builda';

  @override
  String get lastEdited => 'Ostatnia edycja';

  @override
  String get actions => 'Akcje';

  @override
  String get unnamedBuild => 'Build bez nazwy';

  @override
  String user2(Object userId) {
    return 'Użytkownik: $userId';
  }

  @override
  String published2(Object publishedAt) {
    return 'Opublikowano: $publishedAt';
  }

  @override
  String lastEdited2(Object lastEditedAt) {
    return 'Ostatnia edycja: $lastEditedAt';
  }

  @override
  String created(Object databaseEntryAt) {
    return 'Utworzono: $databaseEntryAt';
  }

  @override
  String get view => 'Wyświetl';

  @override
  String get edit => 'Edytuj';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteBuild => 'Usuń build';

  @override
  String areYouSureYouWantToDeleteThisAction(Object name) {
    return 'Czy na pewno chcesz usunąć „$name”? Tej operacji nie można cofnąć.';
  }

  @override
  String areYouSureYouWantToDeleteThisAction2(Object title) {
    return 'Czy na pewno chcesz usunąć „$title”? Tej operacji nie można cofnąć.';
  }

  @override
  String get buildDeletedSuccessfully => 'Build został usunięty';

  @override
  String showingBuildsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Buildy $start–$end (strona $currentPage$hasMore)';
  }

  @override
  String get noBuilds => 'Brak buildów';

  @override
  String page2(Object currentPage) {
    return 'Strona $currentPage';
  }

  @override
  String get pleaseEnterBothComponentIDs =>
      'Podaj oba identyfikatory komponentów';

  @override
  String createdSuccessfullyId(Object id) {
    return '✅ Utworzono pomyślnie! ID: $id';
  }

  @override
  String error2(Object error) {
    return '❌ Błąd: $error';
  }

  @override
  String get pleaseEnterCompatibilityId => 'Podaj ID kompatybilności';

  @override
  String foundComponent(Object compatibleComponentId, Object componentId) {
    return '✅ Znaleziono: komponent $componentId ↔ $compatibleComponentId';
  }

  @override
  String foundCompatibilities(Object count) {
    return '✅ Znalezione kompatybilności: $count';
  }

  @override
  String get pleaseEnterComponentId => 'Podaj ID komponentu';

  @override
  String foundCompatibleComponents(Object count) {
    return '✅ Znalezione kompatybilne komponenty: $count';
  }

  @override
  String get componentsAreCompatible => '✅ Komponenty SĄ kompatybilne';

  @override
  String get componentsAreNotCompatible => '❌ Komponenty NIE SĄ kompatybilne';

  @override
  String get updatedSuccessfully => '✅ Zaktualizowano pomyślnie!';

  @override
  String get deletedSuccessfully => '✅ Usunięto pomyślnie!';

  @override
  String get componentCompatibilityApiTest =>
      'Test API kompatybilności komponentów';

  @override
  String get testAllComponentCompatibilityApiEndpoints =>
      'Przetestuj wszystkie endpointy API ComponentCompatibility';

  @override
  String get step1CreateCompatibilityAdminOnly =>
      '1. UTWÓRZ kompatybilność (tylko administrator)';

  @override
  String get componentId => 'ID komponentu';

  @override
  String get compatibleComponentId => 'ID kompatybilnego komponentu';

  @override
  String get createCompatibility => 'Utwórz kompatybilność';

  @override
  String get step2GetSingleCompatibility =>
      '2. POBIERZ pojedynczą kompatybilność';

  @override
  String get compatibilityId => 'ID kompatybilności';

  @override
  String get getCompatibility => 'Pobierz kompatybilność';

  @override
  String get step3GetAllCompatibilities =>
      '3. POBIERZ wszystkie kompatybilności';

  @override
  String get searchQueryOptional => 'Szukana fraza (opcjonalnie)';

  @override
  String get getAllCompatibilities => 'Pobierz wszystkie kompatybilności';

  @override
  String get step4GetCompatibleComponentsForComponent =>
      '4. POBIERZ komponenty kompatybilne z komponentem';

  @override
  String get getCompatibleComponents => 'Pobierz kompatybilne komponenty';

  @override
  String get step5CheckIfComponentsAreCompatible =>
      '5. SPRAWDŹ, czy komponenty są kompatybilne';

  @override
  String get componentId1 => 'ID komponentu 1';

  @override
  String get componentId2 => 'ID komponentu 2';

  @override
  String get checkCompatibility => 'Sprawdź kompatybilność';

  @override
  String get step6UpdateCompatibilityNoteAdminOnly =>
      '6. ZAKTUALIZUJ notatkę kompatybilności (tylko administrator)';

  @override
  String get noteOptional => 'Notatka (opcjonalnie)';

  @override
  String get updateCompatibility => 'Zaktualizuj kompatybilność';

  @override
  String get step7DeleteCompatibilityAdminOnly =>
      '7. USUŃ kompatybilność (tylko administrator)';

  @override
  String get deleteCompatibility => 'Usuń kompatybilność';

  @override
  String get adminDashboard => 'Panel administratora';

  @override
  String get dashboardOverview => 'Przegląd';

  @override
  String get errorLoadingDashboardData => 'Błąd ładowania danych pulpitu';

  @override
  String get unableToLoadDashboardDataPleaseTryAgain =>
      'Nie udało się załadować danych pulpitu. Spróbuj ponownie.';

  @override
  String get welcomeToAdminDashboard => 'Witaj w panelu administratora';

  @override
  String get manageYourPlatformReviewContentAndMonitorActivityFrom =>
      'Zarządzaj platformą, przeglądaj treści i monitoruj aktywność z jednego miejsca.';

  @override
  String newUserRegistered(Object login) {
    return 'Zarejestrowano nowego użytkownika: $login';
  }

  @override
  String buildCreated(Object name) {
    return 'Utworzono build: $name';
  }

  @override
  String forumPostPublished(Object title) {
    return 'Opublikowano post na forum: $title';
  }

  @override
  String get untitled => 'Bez tytułu';

  @override
  String get recentActivity => 'Ostatnia aktywność';

  @override
  String get noRecentActivity => 'Brak ostatniej aktywności';

  @override
  String get justNow => 'Przed chwilą';

  @override
  String get manageUsers => 'Zarządzaj użytkownikami';

  @override
  String get reviewBuilds => 'Przejrzyj buildy';

  @override
  String get moderateForums => 'Moderuj forum';

  @override
  String get updateParts => 'Zaktualizuj części';

  @override
  String get quickActions => 'Szybkie akcje';

  @override
  String get featuredBuildsNameContainsFeatured =>
      'Wyróżnione buildy (nazwa zawiera „featured”)';

  @override
  String get noDescription => 'Brak opisu';

  @override
  String failedToLoadFeaturedBuilds(Object error) {
    return 'Nie udało się załadować wyróżnionych buildów: $error';
  }

  @override
  String get noBuildsWithFeaturedInTheName =>
      'Brak buildów zawierających „featured” w nazwie';

  @override
  String get newPost => 'Nowy post';

  @override
  String get searchPostsByTitleAuthorOrTopic =>
      'Szukaj postów po tytule, autorze lub temacie...';

  @override
  String get noForumPostsFound => 'Nie znaleziono postów na forum';

  @override
  String unableToLoadForumPosts(Object error) {
    return 'Nie udało się załadować postów z forum: $error';
  }

  @override
  String get totalPosts => 'Wszystkie posty';

  @override
  String get topics => 'Tematy';

  @override
  String get todaysPosts => 'Dzisiejsze posty';

  @override
  String get filtered => 'Filtr';

  @override
  String get postTitle => 'Tytuł posta';

  @override
  String get creatorId => 'ID autora';

  @override
  String get topic => 'Temat';

  @override
  String get posted => 'Dodano';

  @override
  String get postId => 'ID posta';

  @override
  String get untitledPost => 'Post bez tytułu';

  @override
  String get general => 'Ogólne';

  @override
  String get gaming => 'Gry';

  @override
  String get hardware => 'Sprzęt';

  @override
  String get software => 'Oprogramowanie';

  @override
  String creator(Object creatorId) {
    return 'Autor: $creatorId';
  }

  @override
  String posted2(Object postedAt) {
    return 'Dodano: $postedAt';
  }

  @override
  String get deletePost => 'Usuń post';

  @override
  String get postDeletedSuccessfully => 'Post został usunięty';

  @override
  String showingPostsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Posty $start–$end (strona $currentPage$hasMore)';
  }

  @override
  String get noPosts => 'Brak postów';

  @override
  String get createGuide => 'Utwórz przewodnik';

  @override
  String get searchGuides => 'Szukaj przewodników...';

  @override
  String get searchGuidesByTitleAuthorOrCategory =>
      'Szukaj przewodników po tytule, autorze lub kategorii...';

  @override
  String get noGuidesFound2 => 'Nie znaleziono przewodników';

  @override
  String get failedToLoadGuides => 'Nie udało się załadować przewodników';

  @override
  String get totalGuides => 'Wszystkie przewodniki';

  @override
  String get categories => 'Kategorie';

  @override
  String get showing => 'Wyświetlane';

  @override
  String byAuthor(Object author) {
    return 'Autor: $author';
  }

  @override
  String get imageDeletedSuccessfully => 'Zdjęcie zostało usunięte!';

  @override
  String failedToDeleteImage(Object error) {
    return 'Nie udało się usunąć zdjęcia: $error';
  }

  @override
  String get imageUploadedSuccessfully => 'Zdjęcie zostało przesłane!';

  @override
  String failedToUploadImage(Object error) {
    return 'Nie udało się przesłać zdjęcia: $error';
  }

  @override
  String failedToPickImage(Object error) {
    return 'Nie udało się wybrać zdjęcia: $error';
  }

  @override
  String get editGuide => 'Edytuj przewodnik';

  @override
  String get title => 'Tytuł';

  @override
  String get titleIsRequired => 'Tytuł jest wymagany';

  @override
  String get titleMustBeAtLeast5Characters =>
      'Tytuł musi mieć co najmniej 5 znaków';

  @override
  String get titleCannotBeLongerThan100Characters =>
      'Tytuł nie może być dłuższy niż 100 znaków';

  @override
  String get author => 'Autor';

  @override
  String get authorIsRequired => 'Autor jest wymagany';

  @override
  String get authorMustBeAtLeast5Characters =>
      'Autor musi mieć co najmniej 5 znaków';

  @override
  String get authorCannotBeLongerThan50Characters =>
      'Autor nie może być dłuższy niż 50 znaków';

  @override
  String get category => 'Kategoria';

  @override
  String get categoryIsRequired => 'Kategoria jest wymagana';

  @override
  String get categoryMustBeAtLeast5Characters =>
      'Kategoria musi mieć co najmniej 5 znaków';

  @override
  String get categoryCannotBeLongerThan50Characters =>
      'Kategoria nie może być dłuższa niż 50 znaków';

  @override
  String get timeToReadMinutes => 'Czas czytania (minuty)';

  @override
  String get timeToReadIsRequired => 'Czas czytania jest wymagany';

  @override
  String get enterAValidNumber => 'Podaj prawidłową liczbę';

  @override
  String get timeToReadMustBeBetween0And1000 =>
      'Czas czytania musi wynosić od 0 do 1000 minut';

  @override
  String publishedDate(Object selectedDate) {
    return 'Data publikacji: $selectedDate';
  }

  @override
  String get changeDate => 'Zmień datę';

  @override
  String get guideContent => 'Treść przewodnika';

  @override
  String get contentIsRequired => 'Treść jest wymagana';

  @override
  String get contentMustBeAtLeast50Characters =>
      'Treść musi mieć co najmniej 50 znaków';

  @override
  String get noteOptional2 => 'Notatka (opcjonalnie)';

  @override
  String get guideImage => 'Zdjęcie przewodnika';

  @override
  String get uploading => 'Przesyłanie...';

  @override
  String get changeImage => 'Zmień zdjęcie';

  @override
  String get uploadImage => 'Prześlij zdjęcie';

  @override
  String get saveTheGuideFirstToUploadAnImage =>
      'Najpierw zapisz przewodnik, aby przesłać zdjęcie';

  @override
  String get skip => 'Pomiń';

  @override
  String get guideCreatedAndImageUploadedSuccessfully =>
      'Przewodnik został utworzony, a zdjęcie przesłane!';

  @override
  String get guideCreatedSuccessfully => 'Przewodnik został utworzony!';

  @override
  String get timeToReadMustBeANumber => 'Czas czytania musi być liczbą';

  @override
  String get guideCreatedYouCanNowUploadAnImage =>
      'Przewodnik utworzony! Możesz teraz przesłać zdjęcie.';

  @override
  String get guideUpdatedSuccessfully => 'Przewodnik został zaktualizowany';

  @override
  String get guideCreatedSuccessfully2 => 'Przewodnik został utworzony';

  @override
  String get done => 'Gotowe';

  @override
  String get create => 'Utwórz';

  @override
  String get deleteGuide => 'Usuń przewodnik';

  @override
  String areYouSureYouWantToDelete(Object title) {
    return 'Czy na pewno chcesz usunąć „$title”?';
  }

  @override
  String guideDeleted(Object title) {
    return 'Przewodnik „$title” został usunięty';
  }

  @override
  String get sendNotification => 'Wyślij powiadomienie';

  @override
  String get createAndScheduleNotificationsForUsers =>
      'Twórz i planuj powiadomienia dla użytkowników';

  @override
  String get notificationType => 'Typ powiadomienia';

  @override
  String get body => 'Treść';

  @override
  String get linkUrlOptional => 'Adres URL linku (opcjonalnie)';

  @override
  String get targetUsers => 'Odbiorcy';

  @override
  String get selectWhichUserRolesWillReceiveThisNotification =>
      'Wybierz role użytkowników, które otrzymają to powiadomienie';

  @override
  String get scheduling => 'Planowanie';

  @override
  String get selectNotificationType => 'Wybierz typ powiadomienia';

  @override
  String get reminder => 'Przypomnienie';

  @override
  String get offerPromotional => 'Oferta / promocja';

  @override
  String get adminNotification => 'Powiadomienie administracyjne';

  @override
  String get none => 'Brak';

  @override
  String get notificationTitle => 'Tytuł powiadomienia';

  @override
  String get enterNotificationTitle => 'Wpisz tytuł powiadomienia';

  @override
  String get titleCannotExceed50Characters =>
      'Tytuł nie może przekraczać 50 znaków';

  @override
  String get notificationBody => 'Treść powiadomienia';

  @override
  String get enterNotificationMessageHtmlSupported =>
      'Wpisz treść powiadomienia (obsługiwany HTML)';

  @override
  String get bodyIsRequired => 'Treść jest wymagana';

  @override
  String get bodyCannotExceed1000Characters =>
      'Treść nie może przekraczać 1000 znaków';

  @override
  String get pleaseEnterAValidUrl => 'Podaj prawidłowy adres URL';

  @override
  String get guests => 'Goście';

  @override
  String get unverified => 'Niezweryfikowany';

  @override
  String get vip => 'VIP';

  @override
  String get moderators => 'Moderatorzy';

  @override
  String get administrators => 'Administratorzy';

  @override
  String get owners => 'Właściciele';

  @override
  String get banned => 'Zbanowany';

  @override
  String get active => 'Aktywny';

  @override
  String get inactive => 'Nieaktywny';

  @override
  String get scheduleForFuture => 'Zaplanuj na później';

  @override
  String scheduledFor(Object formatScheduledDateTime) {
    return 'Zaplanowano na: $formatScheduledDateTime';
  }

  @override
  String get notificationWillBeSentImmediately =>
      'Powiadomienie zostanie wysłane natychmiast';

  @override
  String get selectDate => 'Wybierz datę';

  @override
  String get selectTime => 'Wybierz godzinę';

  @override
  String get reset => 'Resetuj';

  @override
  String get scheduleNotification => 'Zaplanuj powiadomienie';

  @override
  String get pleaseSelectAtLeastOneUserRole =>
      'Wybierz co najmniej jedną rolę użytkownika';

  @override
  String get pleaseSelectBothDateAndTimeForScheduledNotification =>
      'Wybierz datę i godzinę zaplanowanego powiadomienia';

  @override
  String get scheduledDateAndTimeMustBeInTheFuture =>
      'Zaplanowana data i godzina muszą być w przyszłości';

  @override
  String get noUsersFoundWithTheSelectedRoles =>
      'Nie znaleziono użytkowników z wybranymi rolami';

  @override
  String user3(Object error, Object userData) {
    return 'Użytkownik $userData: $error';
  }

  @override
  String notificationScheduledSuccessfullyForUserS(Object successCount) {
    return 'Powiadomienie zostało zaplanowane. Liczba odbiorców: $successCount';
  }

  @override
  String notificationSentSuccessfullyToUserS(Object successCount) {
    return 'Powiadomienie zostało wysłane. Liczba odbiorców: $successCount';
  }

  @override
  String notificationSentToUserSButFailedForUser(
    Object failureCount,
    Object successCount,
  ) {
    return 'Powiadomienie wysłane do odbiorców: $successCount, nieudane wysyłki: $failureCount';
  }

  @override
  String failedToSendNotificationsErrors(Object errors) {
    return 'Nie udało się wysłać powiadomień. Błędy: $errors';
  }

  @override
  String errorSendingNotifications(Object error) {
    return 'Błąd wysyłania powiadomień: $error';
  }

  @override
  String get addPart => 'Dodaj część';

  @override
  String get searchParts => 'Szukaj części...';

  @override
  String get searchPartsByNameBrandOrModel =>
      'Szukaj części po nazwie, marce lub modelu...';

  @override
  String get noComponentsFound => 'Nie znaleziono komponentów';

  @override
  String get unableToLoadComponentsPleaseTryAgain =>
      'Nie udało się załadować komponentów. Spróbuj ponownie.';

  @override
  String get totalComponents => 'Wszystkie komponenty';

  @override
  String get types => 'Typy';

  @override
  String get withReleaseDate => 'Z datą wydania';

  @override
  String page3(Object currentPage, Object totalPages) {
    return 'Strona $currentPage / $totalPages';
  }

  @override
  String get partName => 'Nazwa części';

  @override
  String get release => 'Wydanie';

  @override
  String get memory => 'Pamięć';

  @override
  String get psu => 'Zasilacz';

  @override
  String get unnamedComponent => 'Komponent bez nazwy';

  @override
  String manufacturer2(Object manufacturer) {
    return 'Producent: $manufacturer';
  }

  @override
  String release2(Object release) {
    return 'Wydanie: $release';
  }

  @override
  String parts2(Object numberOfParts) {
    return 'Części: $numberOfParts';
  }

  @override
  String showingComponentsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Komponenty $start–$end (strona $currentPage$hasMore)';
  }

  @override
  String get noComponents => 'Brak komponentów';

  @override
  String get deleteComponent => 'Usuń komponent';

  @override
  String get componentDeletedSuccessfully => 'Komponent został usunięty';

  @override
  String get editComponent => 'Edytuj komponent';

  @override
  String componentId3(Object id) {
    return 'ID komponentu: $id...';
  }

  @override
  String type2(Object componentType) {
    return 'Typ: $componentType';
  }

  @override
  String get componentUpdatedSuccessfully => 'Komponent został zaktualizowany';

  @override
  String get name => 'Nazwa';

  @override
  String failedToLoadQuizData(Object error) {
    return 'Nie udało się załadować danych quizu\n$error';
  }

  @override
  String get addQuestion => 'Dodaj pytanie';

  @override
  String get noQuizQuestionsFound => 'Nie znaleziono pytań quizu.';

  @override
  String get followUpQuestion => 'Pytanie uzupełniające';

  @override
  String get editQuestion => 'Edytuj pytanie';

  @override
  String get deleteQuestion => 'Usuń pytanie';

  @override
  String get editQuestion2 => 'Edytuj pytanie';

  @override
  String get question => 'Pytanie';

  @override
  String get followUpAnswerOptional => 'Odpowiedź nadrzędna (opcjonalnie)';

  @override
  String get noParentPrimaryQuestion => 'Brak (pytanie główne)';

  @override
  String get questionTextIsRequired => 'Treść pytania jest wymagana';

  @override
  String get questionCreated => 'Pytanie zostało utworzone';

  @override
  String get questionUpdated => 'Pytanie zostało zaktualizowane';

  @override
  String operationFailed(Object error) {
    return 'Operacja nie powiodła się: $error';
  }

  @override
  String get addAnswer => 'Dodaj odpowiedź';

  @override
  String get editAnswer => 'Edytuj odpowiedź';

  @override
  String get answer => 'Odpowiedź';

  @override
  String get answerCannotBeEmpty => 'Odpowiedź nie może być pusta';

  @override
  String get answerCreated => 'Odpowiedź została utworzona';

  @override
  String get couldNotEditAnswerPleaseRefreshAndTryAgain =>
      'Nie udało się edytować odpowiedzi. Odśwież stronę i spróbuj ponownie.';

  @override
  String get answerUpdated => 'Odpowiedź została zaktualizowana';

  @override
  String get deletingThisQuestionWillAlsoRemoveItsAnswersContinue =>
      'Usunięcie tego pytania spowoduje też usunięcie jego odpowiedzi. Kontynuować?';

  @override
  String get questionDeleted => 'Pytanie zostało usunięte';

  @override
  String failedToDeleteQuestion(Object error) {
    return 'Nie udało się usunąć pytania: $error';
  }

  @override
  String get deleteAnswer => 'Usuń odpowiedź';

  @override
  String get areYouSureYouWantToDeleteThisAnswer =>
      'Czy na pewno chcesz usunąć tę odpowiedź?';

  @override
  String get couldNotFindThisAnswerPleaseRefreshAndTry =>
      'Nie znaleziono tej odpowiedzi. Odśwież stronę i spróbuj ponownie.';

  @override
  String get answerDeleted => 'Odpowiedź została usunięta';

  @override
  String failedToDeleteAnswer(Object error) {
    return 'Nie udało się usunąć odpowiedzi: $error';
  }

  @override
  String failedToRefreshQuizData(Object error) {
    return 'Nie udało się odświeżyć danych quizu: $error';
  }

  @override
  String get noAnswersDefinedForThisQuestionYet =>
      'To pytanie nie ma jeszcze odpowiedzi.';

  @override
  String created2(Object createdAt) {
    return 'Utworzono $createdAt';
  }

  @override
  String get editAnswer2 => 'Edytuj odpowiedź';

  @override
  String get quickAddAnswers => 'Szybkie dodawanie odpowiedzi';

  @override
  String get enterAnswer => 'Wpisz odpowiedź';

  @override
  String get add => 'Dodaj';

  @override
  String get bulkAddAnswers => 'Dodaj wiele odpowiedzi';

  @override
  String get answerCannotBeEmpty2 => 'Odpowiedź nie może być pusta.';

  @override
  String get answerAdded => 'Odpowiedź została dodana';

  @override
  String failedToAddAnswer(Object error) {
    return 'Nie udało się dodać odpowiedzi: $error';
  }

  @override
  String get enterOneAnswerPerLine =>
      'Wpisz po jednej odpowiedzi w każdym wierszu.';

  @override
  String get exampleGamingOnUltraStreamingSetupVideoEditingWorkhorse =>
      'Przykład:\nGranie na ustawieniach ultra\nZestaw do streamowania\nMaszyna do montażu wideo';

  @override
  String get pleaseEnterAtLeastOneAnswer =>
      'Wpisz co najmniej jedną odpowiedź.';

  @override
  String get addAll => 'Dodaj wszystkie';

  @override
  String answersAdded(Object count) {
    return 'Dodane odpowiedzi: $count';
  }

  @override
  String failedToAddAnswers(Object error) {
    return 'Nie udało się dodać odpowiedzi: $error';
  }

  @override
  String get unknownServerError => 'Nieznany błąd serwera';

  @override
  String get settingsSavedSuccessfully => 'Ustawienia zostały zapisane!';

  @override
  String failedToSaveSettings(Object error) {
    return 'Nie udało się zapisać ustawień: $error';
  }

  @override
  String get systemThemeIsHandledByTheApplicationBackendTheme =>
      'Motyw systemowy jest obsługiwany przez aplikację. Motyw zapisany na koncie nie został zmieniony.';

  @override
  String get themeUpdatedSuccessfully => 'Motyw został zaktualizowany!';

  @override
  String failedToUpdateTheme(Object error) {
    return 'Nie udało się zaktualizować motywu: $error';
  }

  @override
  String get cacheClearedSuccessfully =>
      'Pamięć podręczna została wyczyszczona!';

  @override
  String failedToClearCache(Object error) {
    return 'Nie udało się wyczyścić pamięci podręcznej: $error';
  }

  @override
  String get resetSettings => 'Resetuj ustawienia';

  @override
  String get areYouSureYouWantToResetAllSettings =>
      'Czy na pewno chcesz przywrócić domyślne wartości wszystkich ustawień?';

  @override
  String get settingsResetToDefaultValues => 'Przywrócono ustawienia domyślne';

  @override
  String errorLoadingSettings(Object error) {
    return 'Błąd ładowania ustawień: $error';
  }

  @override
  String get saving => 'Zapisywanie...';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get pleaseLogInToAccessSettings =>
      'Zaloguj się, aby uzyskać dostęp do ustawień';

  @override
  String get generalSettings => 'Ustawienia ogólne';

  @override
  String get enableDesktopNotifications => 'Włącz powiadomienia na pulpicie';

  @override
  String get emailAlerts => 'Powiadomienia e-mail';

  @override
  String get receiveEmailNotificationsForImportantEvents =>
      'Otrzymuj powiadomienia e-mail o ważnych wydarzeniach';

  @override
  String get accountInformation => 'Informacje o koncie';

  @override
  String get role => 'Rola';

  @override
  String get systemSettings => 'Ustawienia systemowe';

  @override
  String get clearCache => 'Wyczyść pamięć podręczną';

  @override
  String get clearApplicationCacheAndTemporaryFiles =>
      'Wyczyść pamięć podręczną i pliki tymczasowe aplikacji';

  @override
  String get systemInformation => 'Informacje o systemie';

  @override
  String get viewSystemInformationAndVersion =>
      'Wyświetl informacje o systemie i wersji';

  @override
  String get dangerZone => 'Strefa zagrożenia';

  @override
  String get resetAllSettings => 'Resetuj wszystkie ustawienia';

  @override
  String get restoreAllSettingsToDefaultValues =>
      'Przywróć domyślne wartości wszystkich ustawień';

  @override
  String get selectApplicationTheme => 'Wybierz motyw aplikacji';

  @override
  String get appVersion => 'Wersja aplikacji';

  @override
  String get flutterVersion => 'Wersja Fluttera';

  @override
  String get platform => 'Platforma';

  @override
  String get web => 'Przeglądarka';

  @override
  String get buildDate => 'Data kompilacji';

  @override
  String get addTag => 'Dodaj tag';

  @override
  String get searchTags => 'Szukaj tagów...';

  @override
  String get searchTagsByNameOrDescription =>
      'Szukaj tagów po nazwie lub opisie...';

  @override
  String get noTagsFound => 'Nie znaleziono tagów';

  @override
  String get unableToLoadTagsPleaseTryAgain =>
      'Nie udało się załadować tagów. Spróbuj ponownie.';

  @override
  String get totalTags => 'Wszystkie tagi';

  @override
  String get tagName => 'Nazwa tagu';

  @override
  String get description2 => 'Opis';

  @override
  String get created3 => 'Utworzono';

  @override
  String showingTagsPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Tagi $start–$end (strona $currentPage$hasMore)';
  }

  @override
  String get noTags => 'Brak tagów';

  @override
  String get addNewTag => 'Dodaj nowy tag';

  @override
  String get tagNameCannotBeEmpty => 'Nazwa tagu nie może być pusta';

  @override
  String get tagAddedSuccessfully => 'Tag został dodany';

  @override
  String get editTag => 'Edytuj tag';

  @override
  String get tagUpdatedSuccessfully => 'Tag został zaktualizowany';

  @override
  String get deleteTag => 'Usuń tag';

  @override
  String get tagDeletedSuccessfully => 'Tag został usunięty';

  @override
  String get searchUsers => 'Szukaj użytkowników...';

  @override
  String get searchUsersByNameEmailOrId =>
      'Szukaj użytkowników po nazwie, e-mailu lub ID...';

  @override
  String get noUsersFound => 'Nie znaleziono użytkowników';

  @override
  String get unableToLoadUsersPleaseTryAgain =>
      'Nie udało się załadować użytkowników. Spróbuj ponownie.';

  @override
  String get totalUsers => 'Wszyscy użytkownicy';

  @override
  String get activeUsers => 'Aktywni użytkownicy';

  @override
  String get bannedUsers => 'Zbanowani użytkownicy';

  @override
  String get newThisMonth => 'Nowi w tym miesiącu';

  @override
  String get joined => 'Dołączono';

  @override
  String get posts => 'Posty';

  @override
  String get unban => 'Odbanuj';

  @override
  String get ban => 'Zbanuj';

  @override
  String get banUser => 'Zbanuj użytkownika';

  @override
  String banLogin(Object login) {
    return 'Zbanować użytkownika $login?';
  }

  @override
  String get permanentBan => 'Ban permanentny';

  @override
  String get selectBanExpiryDate => 'Wybierz datę wygaśnięcia bana';

  @override
  String expires(Object selectedDate) {
    return 'Wygasa: $selectedDate';
  }

  @override
  String get userBannedSuccessfully => 'Użytkownik został zbanowany';

  @override
  String get unbanUser => 'Odbanuj użytkownika';

  @override
  String areYouSureYouWantToUnban(Object login) {
    return 'Czy na pewno chcesz odbanować użytkownika $login?';
  }

  @override
  String get userUnbannedSuccessfully => 'Użytkownik został odbanowany';

  @override
  String get deleteUser => 'Usuń użytkownika';

  @override
  String areYouSureYouWantToDeleteThisAction3(Object login) {
    return 'Czy na pewno chcesz usunąć użytkownika $login? Tej operacji nie można cofnąć.';
  }

  @override
  String get userDeletedSuccessfully => 'Użytkownik został usunięty';

  @override
  String joined2(Object registeredAt) {
    return 'Dołączono: $registeredAt';
  }

  @override
  String builds2(Object buildsCount) {
    return 'Buildy: $buildsCount';
  }

  @override
  String posts2(Object postsCount) {
    return 'Posty: $postsCount';
  }

  @override
  String showingUsersPage(
    Object currentPage,
    Object end,
    Object hasMore,
    Object start,
  ) {
    return 'Użytkownicy $start–$end (strona $currentPage$hasMore)';
  }

  @override
  String get noUsers => 'Brak użytkowników';

  @override
  String get orContinueWith => 'lub kontynuuj przez';

  @override
  String get passwordChangedSuccessfully => 'Hasło zostało zmienione!';

  @override
  String get pleaseSignInToChangeYourPassword =>
      'Zaloguj się, aby zmienić hasło';

  @override
  String get changeYourPassword => 'Zmień swoje hasło';

  @override
  String get enterYourCurrentPasswordAndChooseANewOne =>
      'Wpisz obecne hasło i wybierz nowe';

  @override
  String get currentPassword => 'Obecne hasło';

  @override
  String get enterYourCurrentPassword => 'Wpisz obecne hasło';

  @override
  String get pleaseEnterYourCurrentPassword => 'Wpisz swoje obecne hasło';

  @override
  String get passwordMustBeAtLeast8Characters =>
      'Hasło musi mieć co najmniej 8 znaków';

  @override
  String get newPassword => 'Nowe hasło';

  @override
  String get enterYourNewPassword => 'Wpisz nowe hasło';

  @override
  String get pleaseEnterANewPassword => 'Wpisz nowe hasło';

  @override
  String get newPasswordMustBeDifferentFromCurrentPassword =>
      'Nowe hasło musi różnić się od obecnego';

  @override
  String get confirmNewPassword => 'Potwierdź nowe hasło';

  @override
  String get confirmYourNewPassword => 'Potwierdź nowe hasło';

  @override
  String get pleaseConfirmYourNewPassword => 'Potwierdź swoje nowe hasło';

  @override
  String get passwordsDoNotMatch => 'Hasła nie są zgodne';

  @override
  String get passwordRequirements => 'Wymagania dotyczące hasła:';

  @override
  String get atLeast8CharactersLongMustBeDifferentFrom =>
      '• Co najmniej 8 znaków\n• Musi różnić się od obecnego hasła\n• Dla większego bezpieczeństwa użyj liter, cyfr i symboli';

  @override
  String get unableToLoadUserDataPleaseTryAgain =>
      'Nie udało się załadować danych użytkownika. Spróbuj ponownie.';

  @override
  String get confirmingYourRegistration => 'Potwierdzanie rejestracji...';

  @override
  String get registrationConfirmed => 'Rejestracja potwierdzona!';

  @override
  String get yourAccountHasBeenSuccessfullyConfirmedRedirectingToLogin =>
      'Twoje konto zostało potwierdzone! Przekierowywanie do logowania...';

  @override
  String get registrationFailed => 'Rejestracja nie powiodła się';

  @override
  String get anErrorOccurredWhileConfirmingYourRegistrationPleaseTry =>
      'Wystąpił błąd podczas potwierdzania rejestracji. Spróbuj ponownie lub skontaktuj się z pomocą techniczną.';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get setNewPassword => 'Ustaw nowe hasło';

  @override
  String get pleaseEnterYourNewPasswordBelowMakeSureIts =>
      'Wpisz poniżej nowe hasło. Upewnij się, że jest bezpieczne.';

  @override
  String get resetInformation => 'Informacje o resetowaniu:';

  @override
  String userId2(Object savedUserId) {
    return 'ID użytkownika: $savedUserId';
  }

  @override
  String token(Object savedToken) {
    return 'Token: $savedToken...';
  }

  @override
  String get passwordMustBeAtLeast6Characters =>
      'Hasło musi mieć co najmniej 6 znaków';

  @override
  String get resetting => 'Resetowanie...';

  @override
  String get resetPassword => 'Zresetuj hasło';

  @override
  String get invalidOrMissingResetTokenTheResetLinkMay =>
      'Nieprawidłowy lub brakujący token resetowania. Link mógł wygasnąć lub jest nieprawidłowy. Poproś o nowy link do resetowania hasła.';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get noWorriesEnterYourEmailAddressAndWellSend =>
      'Nie martw się! Podaj swój adres e-mail, a wyślemy Ci link do zresetowania hasła.';

  @override
  String get secureReset => 'Bezpieczne resetowanie';

  @override
  String get wellSendYouASecureLinkToResetYour =>
      'Wyślemy Ci bezpieczny link do zresetowania hasła';

  @override
  String get emailVerification => 'Weryfikacja e-mail';

  @override
  String get checkYourInboxForThePasswordResetLink =>
      'Link do resetowania hasła znajdziesz w swojej skrzynce odbiorczej';

  @override
  String get safeSecure => 'Bezpiecznie i pewnie';

  @override
  String get yourAccountSecurityIsOurTopPriority =>
      'Bezpieczeństwo Twojego konta jest naszym priorytetem';

  @override
  String get enterYourEmailToReceiveAResetLink =>
      'Podaj adres e-mail, aby otrzymać link do resetowania';

  @override
  String get emailAddress => 'Adres e-mail';

  @override
  String get pleaseEnterYourEmailAddress => 'Podaj swój adres e-mail';

  @override
  String get pleaseEnterAValidEmailAddress => 'Podaj prawidłowy adres e-mail';

  @override
  String get backToLogin => 'Wróć do logowania';

  @override
  String get sendResetLink => 'Wyślij link do resetowania';

  @override
  String get buildYourDreamPcWithOurComprehensivePlatformJoin =>
      'Zbuduj wymarzony komputer na naszej kompleksowej platformie.\nDołącz do tysięcy entuzjastów PC i dziel się swoimi buildami.';

  @override
  String get lightningFast => 'Błyskawicznie';

  @override
  String get quickAccessToAllYourBuilds =>
      'Szybki dostęp do wszystkich Twoich buildów';

  @override
  String get communityDriven => 'Tworzone przez społeczność';

  @override
  String get connectWithPcBuildingEnthusiasts =>
      'Poznaj innych entuzjastów budowania PC';

  @override
  String get securePrivate => 'Bezpieczeństwo i prywatność';

  @override
  String get yourDataIsSafeWithUs => 'Twoje dane są u nas bezpieczne';

  @override
  String get welcomeBack2 => 'Witaj ponownie';

  @override
  String get usernameOrEmail => 'Nazwa użytkownika lub e-mail';

  @override
  String get usernameOrEmailIsRequired => 'Podaj nazwę użytkownika lub e-mail';

  @override
  String get password => 'Hasło';

  @override
  String get passwordIsRequired => 'Hasło jest wymagane';

  @override
  String get rememberMe => 'Zapamiętaj mnie';

  @override
  String get forgotPassword2 => 'Nie pamiętasz hasła?';

  @override
  String get privacyAndTerms => 'Prywatność i warunki';

  @override
  String get toProvideYouWithTheBestExperienceWeUse =>
      'Wykorzystujemy Twoje dane w następujących celach:';

  @override
  String get saveYourPcBuildsAndPersonalPreferences =>
      '• Zapisywanie Twoich buildów PC i osobistych preferencji.';

  @override
  String get personalizeContentAndSuggestions =>
      '• Personalizacja treści i sugestii.';

  @override
  String get ensureTheSecurityOfOurPlatform =>
      '• Zapewnienie bezpieczeństwa naszej platformy.';

  @override
  String get weAlsoUseCookiesAndSimilarTechnologiesToHelp =>
      'Używamy także plików cookie i podobnych technologii, które pomagają nam zrozumieć, jak korzystasz z naszego serwisu. Klikając „Akceptuję”, zgadzasz się na wykorzystanie tych danych zgodnie z naszą pełną Polityką prywatności.';

  @override
  String get reject => 'Odrzucam';

  @override
  String get accept => 'Akceptuję';

  @override
  String get female => 'Kobieta';

  @override
  String get male => 'Mężczyzna';

  @override
  String get other => 'Inne';

  @override
  String get preferNotToSay => 'Wolę nie podawać';

  @override
  String get joinOurCommunity => 'Dołącz do naszej społeczności!';

  @override
  String get createYourAccountAndStartBuildingAmazingPCsShare =>
      'Załóż konto i zacznij budować niesamowite komputery.\nDziel się buildami, poznawaj entuzjastów i korzystaj z porad ekspertów.';

  @override
  String get createBuilds => 'Twórz buildy';

  @override
  String get saveAndShareYourPcConfigurations =>
      'Zapisuj i udostępniaj swoje konfiguracje PC';

  @override
  String get joinCommunity => 'Dołącz do społeczności';

  @override
  String get getExpertAdvice => 'Uzyskaj porady ekspertów';

  @override
  String get learnFromExperiencedBuilders =>
      'Ucz się od doświadczonych konstruktorów';

  @override
  String get createAccount => 'Utwórz konto';

  @override
  String get joinKazabuildAndStartBuilding =>
      'Dołącz do KAZABUILD i zacznij budować';

  @override
  String get confirmPassword => 'Potwierdź hasło';

  @override
  String get phoneNumberOptional => 'Numer telefonu (opcjonalnie)';

  @override
  String get birthDate => 'Data urodzenia';

  @override
  String get gender => 'Płeć';

  @override
  String get addressOptional => 'Adres (opcjonalnie)';

  @override
  String get countryOptional => 'Kraj (opcjonalnie)';

  @override
  String get cityOptional => 'Miasto (opcjonalnie)';

  @override
  String get streetOptional => 'Ulica (opcjonalnie)';

  @override
  String get streetNo => 'Nr domu';

  @override
  String get alreadyHaveAnAccount => 'Masz już konto?';

  @override
  String get logIn => 'Zaloguj się';

  @override
  String get youMustAcceptTheTermsAndPrivacyPolicyTo =>
      'Aby kontynuować, musisz zaakceptować warunki i politykę prywatności.';

  @override
  String pleaseCheckYourEmailToConfirmYourRegistration(Object successMessage) {
    return '$successMessage Sprawdź swoją skrzynkę e-mail, aby potwierdzić rejestrację.';
  }

  @override
  String get byContinuingYouAgreeToOur => 'Kontynuując, akceptujesz nasze';

  @override
  String get termsAndPrivacyPolicy => 'Warunki i Politykę prywatności';

  @override
  String get buildImageOptional => 'Zdjęcie builda (opcjonalnie)';

  @override
  String get selectImage => 'Wybierz zdjęcie';

  @override
  String get removeImage => 'Usuń zdjęcie';

  @override
  String get clearAllComponents => 'Wyczyść wszystkie komponenty';

  @override
  String get areYouSureYouWantToRemoveAllSelected =>
      'Czy na pewno chcesz usunąć wszystkie wybrane komponenty ze swojego builda?';

  @override
  String get clearAll => 'Wyczyść wszystko';

  @override
  String get allComponentsCleared => 'Wszystkie komponenty zostały usunięte';

  @override
  String get selectedComponentHasNoIdTryAnother =>
      'Wybrany komponent nie ma identyfikatora. Spróbuj wybrać inny.';

  @override
  String failedToPublishBuild(Object error) {
    return 'Nie udało się opublikować builda: $error';
  }

  @override
  String get pleaseLogInToPublishYourBuild =>
      'Zaloguj się, aby opublikować swój build.';

  @override
  String get pleaseAddAtLeastOneComponentToYourBuild =>
      'Przed publikacją dodaj do builda co najmniej jeden komponent.';

  @override
  String get buildSuccessfullyPublished => 'Build został opublikowany';

  @override
  String get componentProductPrice => '**Komponent** | **Produkt** | **Cena**';

  @override
  String get invalidBuildLink => 'Nieprawidłowy link do builda';

  @override
  String get saveBuildToGenerateLink => 'Zapisz build, aby wygenerować link';

  @override
  String get buildLinkCopied => 'Link do builda został skopiowany!';

  @override
  String get markup => 'Formatowanie:';

  @override
  String get redditMarkup => 'Formatowanie Reddit';

  @override
  String get redditMarkupCopied => 'Skopiowano formatowanie Reddit!';

  @override
  String get textMarkup => 'Formatowanie tekstowe';

  @override
  String get textFormatCopied => 'Skopiowano format tekstowy!';

  @override
  String get newBuild => 'Nowy build';

  @override
  String estW(Object estimatedWattage) {
    return 'Szac.: $estimatedWattage W';
  }

  @override
  String get totalPrice => 'CENA ŁĄCZNA';

  @override
  String get saveList => 'Zapisz listę';

  @override
  String get share => 'Udostępnij';

  @override
  String get shareToExplore => 'Opublikuj build';

  @override
  String get change => 'Zmień';

  @override
  String get remove => 'Usuń';

  @override
  String addName(Object name) {
    return 'Dodaj: $name';
  }

  @override
  String get component => 'KOMPONENT';

  @override
  String get selection => 'WYBÓR';

  @override
  String get price2 => 'CENA';

  @override
  String cores(Object coreTotal, Object socketType) {
    return 'Rdzenie: $coreTotal • $socketType';
  }

  @override
  String get unknownUser => 'Nieznany użytkownik';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get imageLinkCopiedToClipboard =>
      'Link do zdjęcia skopiowano do schowka';

  @override
  String get maximum5ImagesAllowedOnlyFirst5WillBe =>
      'Można dodać maksymalnie 5 zdjęć. Przesłanych zostanie tylko pierwszych 5.';

  @override
  String failedToPickImages(Object error) {
    return 'Nie udało się wybrać zdjęć: $error';
  }

  @override
  String commentPostedButImagesFailed(Object error) {
    return 'Komentarz został dodany, ale nie udało się przesłać zdjęć: $error';
  }

  @override
  String failedToPostComment(Object error) {
    return 'Nie udało się dodać komentarza: $error';
  }

  @override
  String get shareYourThoughtsAboutThisBuildYouCanAlso =>
      'Podziel się opinią o tym buildzie. Możesz też dołączyć do 5 zdjęć. Naciśnij Enter, aby wysłać.';

  @override
  String get addImages => 'Dodaj zdjęcia';

  @override
  String get copy => 'Kopiuj';

  @override
  String get reply => 'Odpowiedz';

  @override
  String get copyImageLink => 'Kopiuj link do zdjęcia';

  @override
  String get unauthorized => 'Brak uprawnień';

  @override
  String get unableToLoadBuildInformation =>
      'Nie udało się załadować informacji o buildzie.';

  @override
  String get youCanOnlyEditYourOwnBuilds =>
      'Możesz edytować tylko własne buildy.';

  @override
  String get goBack => 'Wróć';

  @override
  String get editBuild => 'Edytuj build';

  @override
  String get enterBuildName2 => 'Wpisz nazwę builda';

  @override
  String get enterDescription => 'Wpisz opis';

  @override
  String get draft => 'Szkic';

  @override
  String get errorLoadingBuild => 'Błąd ładowania builda';

  @override
  String get buildNameIsRequired => 'Nazwa builda jest wymagana';

  @override
  String get buildNameMustBeAtLeast3Characters =>
      'Nazwa builda musi mieć co najmniej 3 znaki';

  @override
  String get successfullySaved => 'Zapisano pomyślnie';

  @override
  String failedToUpdateBuild(Object error) {
    return 'Nie udało się zaktualizować builda: $error';
  }

  @override
  String get addComponent => 'Dodaj komponent';

  @override
  String get noComponentsAddedYetClickAddComponentToAdd =>
      'Nie dodano jeszcze komponentów. Kliknij „Dodaj komponent”, aby dodać komponenty do builda.';

  @override
  String get removeComponent => 'Usuń komponent';

  @override
  String get selectComponentType => 'Wybierz typ komponentu';

  @override
  String get componentAddedSuccessfully => 'Komponent został dodany';

  @override
  String failedToAddComponent(Object error) {
    return 'Nie udało się dodać komponentu: $error';
  }

  @override
  String get removeComponent2 => 'Usuń komponent';

  @override
  String get areYouSureYouWantToRemoveThisComponent =>
      'Czy na pewno chcesz usunąć ten komponent z builda?';

  @override
  String get componentRemovedSuccessfully =>
      'Komponent został usunięty z builda';

  @override
  String failedToRemoveComponent(Object error) {
    return 'Nie udało się usunąć komponentu: $error';
  }

  @override
  String get dateRange => 'Zakres dat';

  @override
  String get last7Days => 'Ostatnie 7 dni';

  @override
  String get last30Days => 'Ostatnie 30 dni';

  @override
  String get last3Months => 'Ostatnie 3 miesiące';

  @override
  String get today => 'Dzisiaj';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get mb => 'Płyta gł.';

  @override
  String get ram => 'RAM';

  @override
  String get ssd => 'Dysk';

  @override
  String get fan => 'Wentylator';

  @override
  String get loadingComponents => 'Ładowanie komponentów...';

  @override
  String get showLess => 'Pokaż mniej';

  @override
  String get errorLoadingPosts => 'Błąd ładowania postów';

  @override
  String mAgo(Object inMinutes) {
    return '$inMinutes min temu';
  }

  @override
  String hAgo(Object inHours) {
    return '$inHours godz. temu';
  }

  @override
  String dAgo(num inDays) {
    String _temp0 = intl.Intl.pluralLogic(
      inDays,
      locale: localeName,
      other: '$inDays dnia temu',
      many: '$inDays dni temu',
      few: '$inDays dni temu',
      one: '$inDays dzień temu',
    );
    return '$_temp0';
  }

  @override
  String moAgo(Object months) {
    return '$months mies. temu';
  }

  @override
  String yAgo(num years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years roku temu',
      many: '$years lat temu',
      few: '$years lata temu',
      one: '$years rok temu',
    );
    return '$_temp0';
  }

  @override
  String get communityForum => 'FORUM SPOŁECZNOŚCI';

  @override
  String get communityHub => 'Centrum społeczności';

  @override
  String get connectShareAndLearnFromFellowPcBuildingEnthusiasts =>
      'Poznawaj innych entuzjastów budowania PC, dziel się wiedzą i ucz się od nich';

  @override
  String get searchForTopics => 'Szukaj tematów...';

  @override
  String get tryAdjustingYourFilters => 'Spróbuj zmienić filtry';

  @override
  String get generalDiscussion => 'Dyskusja ogólna';

  @override
  String errorLoadingPost2(Object error) {
    return 'Błąd ładowania posta: $error';
  }

  @override
  String checkOutMyNewBuild(Object name) {
    return 'Zobaczcie mój nowy build: $name';
  }

  @override
  String iJustFinishedPlanningMyNewPcBuildAnd(Object description, Object name) {
    return 'Mój nowy build PC jest już zaplanowany i chcę podzielić się nim ze społecznością!\n\n**Nazwa builda:** $name\n**Opis:** $description\n\nDajcie znać, co o nim myślicie!';
  }

  @override
  String get youMustBeLoggedInToPost => 'Musisz się zalogować, aby publikować.';

  @override
  String get success => 'Sukces!';

  @override
  String get yourPostHasBeenUpdatedSuccessfully =>
      'Twój post został zaktualizowany!';

  @override
  String get ok => 'OK';

  @override
  String get yourPostHasBeenCreatedSuccessfully =>
      'Twój post został utworzony!';

  @override
  String failedToCreatePost(Object error) {
    return 'Nie udało się utworzyć posta: $error';
  }

  @override
  String get editPost => 'Edytuj post';

  @override
  String get updateYourPostContent => 'Zaktualizuj treść swojego posta';

  @override
  String get shareYourThoughtsWithTheCommunity =>
      'Podziel się przemyśleniami ze społecznością';

  @override
  String get enterACatchyTitleForYourPost => 'Wpisz chwytliwy tytuł posta...';

  @override
  String get chooseAClearAndDescriptiveTitleThatSummarizesYour =>
      'Wybierz jasny i opisowy tytuł, który podsumowuje Twój post';

  @override
  String get titleCannotBeEmpty => 'Tytuł nie może być pusty';

  @override
  String get content => 'Treść';

  @override
  String get writeYourPostContentHere => 'Tutaj wpisz treść posta...';

  @override
  String get shareYourThoughtsQuestionsOrExperiencesYouCanAlso =>
      'Podziel się przemyśleniami, pytaniami lub doświadczeniami. Poniżej możesz też dołączyć zdjęcia.';

  @override
  String get contentCannotBeEmpty => 'Treść nie może być pusta';

  @override
  String get attachImages => 'Dołącz zdjęcia';

  @override
  String get addImages2 => 'Dodaj zdjęcia';

  @override
  String get updatePost => 'Zaktualizuj post';

  @override
  String get submitPost => 'Opublikuj post';

  @override
  String get postIdIsRequired => 'Identyfikator posta jest wymagany';

  @override
  String get discussion => 'Dyskusja';

  @override
  String get unableToLoadPostPleaseTryAgain =>
      'Nie udało się załadować posta. Spróbuj ponownie.';

  @override
  String get loadMore => 'Załaduj więcej';

  @override
  String get linkedBuild => 'Powiązany build';

  @override
  String get loginRequired => 'Wymagane logowanie';

  @override
  String error3(Object error) {
    return 'Błąd: $error';
  }

  @override
  String get logInToReply => 'Zaloguj się, aby odpowiedzieć';

  @override
  String get writeAReply => 'Napisz odpowiedź...';

  @override
  String get shareYourThoughtsOrReplyToOtherCommentsYou =>
      'Podziel się przemyśleniami lub odpowiedz na inne komentarze. Możesz dołączyć zdjęcia. Naciśnij Enter, aby wysłać.';

  @override
  String get specification => 'Specyfikacja:';

  @override
  String pricePin(Object totalPrice) {
    return 'Cena: $totalPrice zł';
  }

  @override
  String get priceNA => 'Cena: brak danych';

  @override
  String get showMore => 'Pokaż więcej';

  @override
  String get ourMission => 'Nasza misja';

  @override
  String get atKazaBuildOurMissionIsToDemystifyThe =>
      'Misją Kaza Build jest uproszczenie procesu budowania komputera osobistego. Wierzymy, że każdy, od doświadczonych entuzjastów po zupełnie początkujących, powinien móc stworzyć komputer idealnie dopasowany do swoich potrzeb bez zbędnych komplikacji. Nasza platforma oferuje intuicyjne narzędzia, kompleksowe sprawdzanie kompatybilności oraz aktywną społeczność, która pomoże Ci na każdym kroku.';

  @override
  String get meetTheTeam => 'Poznaj zespół';

  @override
  String get founder => 'Założyciel';

  @override
  String get ourStory => 'Nasza historia';

  @override
  String get kazaBuildStartedAsAPassionProjectAmongA =>
      'Kaza Build powstało z pasji grupy przyjaciół zmęczonych zawiłym i często frustrującym wybieraniem części do komputera. Wyobraziliśmy sobie inteligentniejszą, bardziej przyjazną platformę, która zapobiega błędom kompatybilności i pomaga znaleźć najlepsze komponenty w ramach budżetu. Od prostego arkusza kalkulacyjnego po pełnoprawną aplikację nasz cel pozostał ten sam: wspierać konstruktorów i rozwijać społeczność twórców.';

  @override
  String get buildingYourDreamPcSimplified =>
      'Budowa wymarzonego komputera stała się prosta.';

  @override
  String get stillHaveQuestions => 'Masz jeszcze pytania?';

  @override
  String get ifYouCouldntFindTheAnswerYoureLookingFor =>
      'Jeśli nie udało Ci się znaleźć odpowiedzi, skontaktuj się z naszym zespołem pomocy lub odwiedź stronę opinii.';

  @override
  String get whatIsKazaBuild => 'Czym jest KazaBuild?';

  @override
  String get kazabuildIsAComprehensivePcBuildingPlatformThatHelps =>
      'KazaBuild to kompleksowa platforma do budowania komputerów, która pomaga planować, tworzyć i udostępniać własne konfiguracje PC. Możesz przeglądać komponenty, sprawdzać kompatybilność, tworzyć buildy i otrzymywać rekomendacje dopasowane do Twoich potrzeb.';

  @override
  String get toCreateABuildNavigateToTheBuildNow =>
      'Aby utworzyć build, przejdź z menu głównego do strony „Utwórz build”. Możesz dodawać komponenty według kategorii (procesor, karta graficzna, RAM itd.), a nasz system automatycznie sprawdzi ich kompatybilność. Gdy build będzie gotowy, możesz go zapisać i udostępnić społeczności.';

  @override
  String get howDoesComponentCompatibilityCheckingWork =>
      'Jak działa sprawdzanie kompatybilności komponentów?';

  @override
  String
  get kazabuildAutomaticallyChecksCompatibilityBetweenComponentsAsYouAdd =>
      'KazaBuild automatycznie sprawdza kompatybilność komponentów w trakcie dodawania ich do builda. System weryfikuje zgodność gniazda procesora i płyty głównej, zgodność pamięci RAM, wymagania dotyczące zasilacza, ograniczenia rozmiaru obudowy i inne parametry techniczne, aby wszystkie części ze sobą współpracowały.';

  @override
  String get weStriveToKeepOurComponentDatabaseAsCurrent =>
      'Staramy się, aby nasza baza komponentów była jak najbardziej aktualna. Ceny są regularnie aktualizowane, ale przed zakupem zalecamy sprawdzenie ich bezpośrednio u sprzedawców. Ceny mogą się różnić w zależności od regionu i dostępności.';

  @override
  String get yesOnceYouCreateABuildYouCanPublish =>
      'Tak! Po utworzeniu builda możesz opublikować go w społeczności. Inni użytkownicy mogą przeglądać Twoje buildy, oceniać je i czerpać z nich inspirację. Jeśli wolisz, możesz też zachować buildy jako prywatne.';

  @override
  String get isKazaBuildFreeToUse =>
      'Czy korzystanie z KazaBuild jest darmowe?';

  @override
  String get yesKazaBuildIsCompletelyFreeToUseYouCan =>
      'Tak, korzystanie z KazaBuild jest całkowicie darmowe. Możesz tworzyć dowolną liczbę buildów, przeglądać komponenty, uczestniczyć w dyskusjach na forum i korzystać ze wszystkich funkcji bez żadnych opłat.';

  @override
  String get howDoIFindSimilarBuildsToMine =>
      'Jak znaleźć buildy podobne do mojego?';

  @override
  String get youCanBrowseTheExploreBuildsSectionToSee =>
      'W sekcji „Przeglądaj buildy” znajdziesz buildy udostępnione przez społeczność. Użyj filtrów, aby znaleźć buildy o podobnych komponentach, przedziale cenowym lub zastosowaniu. Możesz też wyszukiwać według tagów lub typów komponentów.';

  @override
  String get absolutelyYouCanCreateAndSaveAsManyBuilds =>
      'Oczywiście! Możesz tworzyć i zapisywać dowolną liczbę buildów. Każdy z nich jest zapisywany w Twoim profilu, skąd w każdej chwili możesz go otworzyć, edytować lub usunąć.';

  @override
  String get whatIfINeedHelpChoosingComponents =>
      'Co, jeśli potrzebuję pomocy w wyborze komponentów?';

  @override
  String get kazabuildOffersSeveralResourcesToHelpYouUseOur =>
      'KazaBuild oferuje kilka form pomocy: rozwiąż quiz, aby otrzymać spersonalizowane rekomendacje, przejrzyj sekcję Przewodniki, aby znaleźć szczegółowe informacje, lub zadaj pytanie na forum i skorzystaj z porad społeczności.';

  @override
  String get howDoIUpdateOrDeleteABuild =>
      'Jak zaktualizować lub usunąć build?';

  @override
  String get youCanManageYourBuildsFromYourProfilePage =>
      'Buildami możesz zarządzać na stronie swojego profilu. Kliknij dowolny zapisany build, aby zobaczyć szczegóły, wprowadzić zmiany lub go usunąć. Opublikowane buildy można w każdej chwili edytować lub wycofać z publikacji.';

  @override
  String get suggestion => 'Sugestia';

  @override
  String get bugReport => 'Zgłoszenie błędu';

  @override
  String get weValueYourFeedback => 'Cenimy Twoją opinię';

  @override
  String get helpUsImproveKazaBuildBySharingYourThoughts =>
      'Pomóż nam ulepszać Kaza Build, dzieląc się swoją opinią.';

  @override
  String get whatKindOfFeedbackIsThis => 'Jakiego rodzaju jest to opinia?';

  @override
  String get enterYourFullNameOrUsername =>
      'Wpisz imię i nazwisko lub nazwę użytkownika';

  @override
  String get invalidEmail => 'Nieprawidłowy adres e-mail';

  @override
  String get wellUseThisToRespondToYourFeedback =>
      'Użyjemy go, aby odpowiedzieć na Twoją opinię';

  @override
  String get subject => 'Temat';

  @override
  String get briefSummaryOfYourFeedbackEGBugReport =>
      'Krótkie podsumowanie opinii (np. „Zgłoszenie błędu”, „Propozycja funkcji”)';

  @override
  String get message => 'Wiadomość';

  @override
  String get provideDetailedInformationAboutYourFeedbackSuggestionsOrIssues =>
      'Opisz szczegółowo swoją opinię, sugestie lub problemy';

  @override
  String get rateYourExperience => 'Oceń swoje wrażenia';

  @override
  String get requiredText => 'Wymagane';

  @override
  String get pleaseGiveARating => 'Wystaw ocenę!';

  @override
  String get pleaseLoginFirst => 'Najpierw się zaloguj.';

  @override
  String get successfullySent => 'Wysłano';

  @override
  String get yourFeedbackHasBeenSuccessfullySentThankYou =>
      'Twoja opinia została wysłana.\nDziękujemy!';

  @override
  String get submitFeedback => 'WYŚLIJ OPINIĘ';

  @override
  String get failedToLoad => 'Nie udało się załadować';

  @override
  String get failedToLoadImage => 'Nie udało się załadować zdjęcia';

  @override
  String failedToUploadImages(Object error) {
    return 'Nie udało się przesłać zdjęć: $error';
  }

  @override
  String get image => '📷 Zdjęcie';

  @override
  String get deleteMessage => 'Usuń wiadomość';

  @override
  String get areYouSureYouWantToDeleteThisMessage =>
      'Czy na pewno chcesz usunąć tę wiadomość? Tej operacji nie można cofnąć.';

  @override
  String get messageDeletedSuccessfully2 => 'Wiadomość została usunięta';

  @override
  String get editMessage => 'Edytuj wiadomość';

  @override
  String get enterMessage => 'Wpisz wiadomość...';

  @override
  String get messageUpdatedSuccessfully2 => 'Wiadomość została zaktualizowana';

  @override
  String get pleaseLogInToViewMessages =>
      'Zaloguj się, aby zobaczyć wiadomości';

  @override
  String get noMessagesYet => 'Brak wiadomości';

  @override
  String get areYouSureYouWantToDeleteThisMessage2 =>
      'Czy na pewno chcesz usunąć tę wiadomość?';

  @override
  String get typeAMessage => 'Napisz wiadomość...';

  @override
  String get goToLogin => 'Przejdź do logowania';

  @override
  String get newMessage => 'Nowa wiadomość';

  @override
  String get startAConversationByMessagingAnotherUser =>
      'Rozpocznij rozmowę, pisząc do innego użytkownika';

  @override
  String get noMessages => 'Brak wiadomości';

  @override
  String get loadingUser => 'Ładowanie użytkownika...';

  @override
  String get errorLoadingReceivedMessages =>
      'Błąd ładowania odebranych wiadomości';

  @override
  String get errorLoadingSentMessages => 'Błąd ładowania wysłanych wiadomości';

  @override
  String get errorLoadingUsers => 'Błąd ładowania użytkowników';

  @override
  String get noUsersMatchYourSearch =>
      'Brak użytkowników pasujących do wyszukiwania';

  @override
  String get previousPage => 'Poprzednia strona';

  @override
  String get nextPage => 'Następna strona';

  @override
  String get pleaseLogInToViewYourNotifications =>
      'Zaloguj się, aby zobaczyć powiadomienia.';

  @override
  String errorLoadingNotifications(Object error) {
    return 'Błąd ładowania powiadomień: $error';
  }

  @override
  String get noNotificationsYet => 'Brak powiadomień';

  @override
  String get noNotificationsMatchYourSearch =>
      'Brak powiadomień pasujących do wyszukiwania';

  @override
  String get markAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get markAsRead => 'Oznacz jako przeczytane';

  @override
  String get deleteNotification => 'Usuń powiadomienie';

  @override
  String get areYouSureYouWantToDeleteThisNotification =>
      'Czy na pewno chcesz usunąć to powiadomienie?';

  @override
  String get notificationDeleted => 'Powiadomienie zostało usunięte';

  @override
  String get offer => 'Oferta';

  @override
  String get errorLoadingFilters => 'Błąd ładowania filtrów';

  @override
  String enter(Object label) {
    return 'Wpisz: $label...';
  }

  @override
  String get noOptionsAvailable => 'Brak dostępnych opcji';

  @override
  String selected(Object count) {
    return 'Wybrano: $count';
  }

  @override
  String search(Object label) {
    return 'Szukaj: $label...';
  }

  @override
  String get cpuSpecifications => 'Specyfikacja procesora';

  @override
  String get gpuSpecifications => 'Specyfikacja karty graficznej';

  @override
  String get motherboardSpecifications => 'Specyfikacja płyty głównej';

  @override
  String get ramSpecifications => 'Specyfikacja pamięci RAM';

  @override
  String get memorySpecifications => 'Specyfikacja pamięci';

  @override
  String get storageSpecifications => 'Specyfikacja dysku';

  @override
  String get powerSupplySpecifications => 'Specyfikacja zasilacza';

  @override
  String get coolerSpecifications => 'Specyfikacja chłodzenia';

  @override
  String get caseFanSpecifications => 'Specyfikacja wentylatora obudowy';

  @override
  String get caseSpecifications => 'Specyfikacja obudowy';

  @override
  String get monitorSpecifications => 'Specyfikacja monitora';

  @override
  String get water => 'Wodne';

  @override
  String get air => 'Powietrzne';

  @override
  String get componentNotFound => 'Nie znaleziono komponentu';

  @override
  String get failedToLoadComponents => 'Nie udało się załadować komponentów';

  @override
  String get parts4 => 'Części:';

  @override
  String get totalPrice2 => 'Cena łączna:';

  @override
  String get estWattage => 'Szac. pobór mocy:';

  @override
  String get noProductsMatchYourCriteria =>
      'Brak produktów spełniających kryteria.';

  @override
  String get desktopProcessor => 'Procesor';

  @override
  String get graphicsCard => 'Karta graficzna';

  @override
  String get cpuCooler => 'Chłodzenie procesora';

  @override
  String get rating => 'Ocena';

  @override
  String get notLoggedIn => 'Nie zalogowano.';

  @override
  String errorLoadingProfile(Object error) {
    return 'Błąd ładowania profilu: $error';
  }

  @override
  String get userNotFound => 'Nie znaleziono użytkownika.';

  @override
  String get about => 'O mnie';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get editUser => 'Edytuj użytkownika';

  @override
  String get couldNotLoadBuilds => 'Nie udało się załadować buildów';

  @override
  String get myForumPosts => 'Moje posty na forum';

  @override
  String get forumPosts => 'Posty na forum';

  @override
  String get couldNotLoadForumPosts => 'Nie udało się załadować postów z forum';

  @override
  String get noForumPostsYet => 'Brak postów na forum';

  @override
  String get startADiscussionInTheForum => 'Rozpocznij dyskusję na forum!';

  @override
  String get thisUserHasntPostedInTheForumYet =>
      'Ten użytkownik nie opublikował jeszcze nic na forum.';

  @override
  String get goToForum => 'Przejdź do forum';

  @override
  String get noBuildsYet => 'Brak buildów';

  @override
  String get createYourFirstPcBuildToGetStarted =>
      'Utwórz swój pierwszy build PC, aby rozpocząć!';

  @override
  String get createYourFirstBuild => 'Utwórz swój pierwszy build';

  @override
  String get unfollowedSuccessfully => 'Przestano obserwować';

  @override
  String get errorFollowRelationshipNotFound =>
      'Błąd: nie znaleziono relacji obserwowania';

  @override
  String get followedSuccessfully => 'Zaobserwowano';

  @override
  String get unfollow => 'Przestań obserwować';

  @override
  String get follow => 'Obserwuj';

  @override
  String get areYouSureYouWantToDeleteThisBuild =>
      'Czy na pewno chcesz usunąć ten build? Tej operacji nie można cofnąć.';

  @override
  String errorDeletingBuild(Object error) {
    return 'Błąd usuwania builda: $error';
  }

  @override
  String get editForumPost => 'Edytuj post na forum';

  @override
  String get deleteForumPost => 'Usuń post z forum';

  @override
  String get areYouSureYouWantToDeleteThisForum =>
      'Czy na pewno chcesz usunąć ten post z forum? Tej operacji nie można cofnąć.';

  @override
  String get forumPostDeletedSuccessfully => 'Post z forum został usunięty';

  @override
  String errorDeletingForumPost(Object error) {
    return 'Błąd usuwania posta z forum: $error';
  }

  @override
  String errorLoadingCurrentUser(Object error) {
    return 'Błąd ładowania bieżącego użytkownika: $error';
  }

  @override
  String get youDoNotHavePermissionToEditThisUser =>
      'Nie masz uprawnień do edycji tego użytkownika';

  @override
  String errorLoadingUser(Object error) {
    return 'Błąd ładowania użytkownika: $error';
  }

  @override
  String get userNotFound2 => 'Nie znaleziono użytkownika';

  @override
  String get editUserProfile => 'Edytuj profil użytkownika';

  @override
  String get accountSettings => 'Ustawienia konta';

  @override
  String editing(Object displayName, Object username) {
    return 'Edytujesz: $displayName (@$username)';
  }

  @override
  String get roleManagement => 'Zarządzanie rolami';

  @override
  String get guest => 'Gość';

  @override
  String get moderator => 'Moderator';

  @override
  String get administrator => 'Administrator';

  @override
  String get owner => 'Właściciel';

  @override
  String get assignUserRole => 'Przypisz rolę użytkownika';

  @override
  String assigningRoleTo(Object displayName, Object username) {
    return 'Przypisywanie roli: $displayName (@$username)';
  }

  @override
  String get banExpirationDateOptional => 'Data wygaśnięcia bana (opcjonalnie)';

  @override
  String get leaveEmptyForPermanentBan =>
      'Pozostaw puste, aby nałożyć ban permanentny';

  @override
  String get selectExpirationDate => 'Wybierz datę wygaśnięcia';

  @override
  String get clearExpirationPermanentBan =>
      'Usuń datę wygaśnięcia (ban permanentny)';

  @override
  String get followersOnly => 'Tylko obserwowani';

  @override
  String get whoCanViewYourProfile => 'Kto może zobaczyć Twój profil?';

  @override
  String get everyoneCanViewYourProfile => 'Każdy może zobaczyć Twój profil';

  @override
  String get onlyStaffCanViewYourProfile =>
      'Tylko obsługa serwisu może zobaczyć Twój profil';

  @override
  String get onlyUsersYouFollowCanViewYourProfile =>
      'Tylko użytkownicy, których obserwujesz, mogą zobaczyć Twój profil';

  @override
  String enter2(Object title) {
    return 'Wpisz: $title';
  }

  @override
  String errorPickingImage(Object error) {
    return 'Błąd wybierania zdjęcia: $error';
  }

  @override
  String get back => 'Wstecz';

  @override
  String get unableToLoadComponentsForThisBuild =>
      'Nie udało się załadować komponentów tego builda.';

  @override
  String failedToOpenBuild(Object error) {
    return 'Nie udało się otworzyć builda: $error';
  }

  @override
  String get allComponents => 'Wszystkie komponenty';

  @override
  String get backendServerIsNotRespondingPleaseCheckIfThe =>
      'Serwer nie odpowiada. Sprawdź, czy działa na localhost.';

  @override
  String get backendServerIsTakingTooLongToRespondPlease =>
      'Serwer zbyt długo nie odpowiada. Sprawdź, czy działa i jest dostępny.';

  @override
  String get verifyTheBackendServerIsRunning =>
      'Sprawdź, czy serwer jest uruchomiony';

  @override
  String get checkIfTheServerPortIsCorrect =>
      'Sprawdź, czy port serwera jest prawidłowy';

  @override
  String get tryRestartingTheBackendServer =>
      'Spróbuj ponownie uruchomić serwer';

  @override
  String get requestWasCancelled => 'Żądanie zostało anulowane.';

  @override
  String get ensureTheBackendServerIsRunning =>
      'Upewnij się, że serwer jest uruchomiony';

  @override
  String get checkTheApiUrlConfiguration =>
      'Sprawdź konfigurację adresu URL API';

  @override
  String get verifyTheServerIsAccessible => 'Sprawdź, czy serwer jest dostępny';

  @override
  String get securityCertificateErrorPleaseContactSupport =>
      'Błąd certyfikatu bezpieczeństwa. Skontaktuj się z pomocą techniczną.';

  @override
  String get anUnexpectedErrorOccurredPleaseTryAgainLater =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie później.';

  @override
  String get yourAccountIsNotVerifiedPleaseCheckYourEmail =>
      'Twoje konto nie jest zweryfikowane. Link weryfikacyjny znajdziesz w swojej skrzynce e-mail.';

  @override
  String get checkYourEmailInbox => 'Sprawdź skrzynkę odbiorczą';

  @override
  String get checkSpamFolder => 'Sprawdź folder ze spamem';

  @override
  String get requestANewVerificationEmail =>
      'Poproś o nową wiadomość weryfikacyjną';

  @override
  String get thisEmailIsAlreadyRegisteredPleaseUseADifferent =>
      'Ten adres e-mail jest już zarejestrowany. Użyj innego adresu lub spróbuj się zalogować.';

  @override
  String get thisUsernameIsAlreadyTakenPleaseChooseADifferent =>
      'Ta nazwa użytkownika jest już zajęta. Wybierz inną.';

  @override
  String get yourSessionHasExpiredPleaseLogInAgain =>
      'Twoja sesja wygasła. Zaloguj się ponownie.';

  @override
  String tooManyRequestsPleaseWaitSecondsBeforeTryingAgain(Object retryAfter) {
    return 'Zbyt wiele żądań. Spróbuj ponownie za $retryAfter s.';
  }

  @override
  String get tooManyRequestsPleaseWaitAMomentAndTry =>
      'Zbyt wiele żądań. Odczekaj chwilę i spróbuj ponownie.';

  @override
  String get validationErrorPleaseCheckYourInput =>
      'Błąd walidacji. Sprawdź wprowadzone dane.';

  @override
  String get checkAllRequiredFields => 'Sprawdź wszystkie wymagane pola';

  @override
  String get verifyInputFormat => 'Sprawdź format danych';

  @override
  String get invalidRequestPleaseCheckYourInputAndTryAgain =>
      'Nieprawidłowe żądanie. Sprawdź wprowadzone dane i spróbuj ponownie.';

  @override
  String get invalidCredentialsPleaseCheckYourEmailUsernameAndPassword =>
      'Nieprawidłowe dane logowania. Sprawdź e-mail lub nazwę użytkownika i hasło.';

  @override
  String get checkYourEmailUsername => 'Sprawdź e-mail lub nazwę użytkownika';

  @override
  String get verifyYourPassword => 'Sprawdź hasło';

  @override
  String get tryResettingYourPassword => 'Spróbuj zresetować hasło';

  @override
  String get youDoNotHavePermissionToPerformThisAction =>
      'Nie masz uprawnień do wykonania tej operacji.';

  @override
  String get theRequestedResourceWasNotFound =>
      'Nie znaleziono żądanego zasobu.';

  @override
  String get thisInformationIsAlreadyInUsePleaseTryDifferent =>
      'Te dane są już używane. Spróbuj podać inne wartości.';

  @override
  String get backendServerErrorPleaseCheckTheServerLogsAnd =>
      'Błąd serwera. Sprawdź logi serwera i upewnij się, że wszystkie usługi działają poprawnie.';

  @override
  String get checkBackendServerLogs => 'Sprawdź logi serwera';

  @override
  String get verifyDatabaseConnection => 'Sprawdź połączenie z bazą danych';

  @override
  String get restartTheBackendServer => 'Uruchom ponownie serwer';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Wystąpił błąd. Spróbuj ponownie.';

  @override
  String get anUnexpectedErrorOccurredPleaseTryAgain =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie.';

  @override
  String get suggestions => 'Sugestie:';

  @override
  String get technicalDetails => 'Szczegóły techniczne';

  @override
  String get information => 'Informacja';

  @override
  String get warning => 'Ostrzeżenie';

  @override
  String get criticalError => 'Błąd krytyczny';

  @override
  String get errorDetails => 'Szczegóły błędu';

  @override
  String get details => 'Szczegóły';

  @override
  String get theInternalServersAreExperiencingIssuesPleaseTryTo =>
      'Serwery mają obecnie problemy. Spróbuj połączyć się ponownie później.';

  @override
  String get theRequestedItemCouldNotBeFound =>
      'Nie znaleziono żądanego elementu.';

  @override
  String get theServerEncounteredAnErrorPleaseTryAgainLater =>
      'Wystąpił błąd serwera. Spróbuj ponownie później.';

  @override
  String get theRequestWasCancelled => 'Żądanie zostało anulowane.';

  @override
  String get pleaseCheckYourInputAndTryAgain =>
      'Sprawdź wprowadzone dane i spróbuj ponownie.';

  @override
  String get emailIsRequired => 'Adres e-mail jest wymagany';

  @override
  String get usernameIsRequired => 'Nazwa użytkownika jest wymagana';

  @override
  String get usernameMustBeAtLeast8CharactersLong =>
      'Nazwa użytkownika musi mieć co najmniej 8 znaków';

  @override
  String get usernameCannotBeLongerThan50Characters =>
      'Nazwa użytkownika nie może być dłuższa niż 50 znaków';

  @override
  String get displayNameIsRequired => 'Nazwa wyświetlana jest wymagana';

  @override
  String get displayNameMustBeAtLeast8CharactersLong =>
      'Nazwa wyświetlana musi mieć co najmniej 8 znaków';

  @override
  String get displayNameCannotBeLongerThan50Characters =>
      'Nazwa wyświetlana nie może być dłuższa niż 50 znaków';

  @override
  String get passwordMustBeAtLeast8CharactersLong =>
      'Hasło musi mieć co najmniej 8 znaków';

  @override
  String get pleaseEnterAValidPhoneNumber => 'Podaj prawidłowy numer telefonu';

  @override
  String get descriptionCannotBeLongerThan1000Characters =>
      'Opis nie może być dłuższy niż 1000 znaków';

  @override
  String isRequired(Object fieldName) {
    return 'Pole „$fieldName” jest wymagane';
  }

  @override
  String mustBeAtLeastCharactersLong(Object fieldName, Object min) {
    return 'Minimalna liczba znaków w polu „$fieldName”: $min';
  }

  @override
  String cannotBeLongerThanCharacters(Object fieldName, Object max) {
    return 'Maksymalna liczba znaków w polu „$fieldName”: $max';
  }

  @override
  String get pleaseConfirmYourPassword => 'Potwierdź swoje hasło';

  @override
  String get reloading => 'Odświeżanie...';

  @override
  String uploadFailed(Object error) {
    return 'Przesyłanie nie powiodło się: $error';
  }

  @override
  String get clickToRetry => 'Kliknij, aby spróbować ponownie';

  @override
  String get noBuildsToDisplay => 'Brak buildów do wyświetlenia.';

  @override
  String get featured => 'WYRÓŻNIONE';

  @override
  String get popular2 => 'POPULARNE';

  @override
  String get viewBuild => 'Zobacz build';

  @override
  String get nA => 'brak danych';

  @override
  String get statusPublished => 'Opublikowany';

  @override
  String get statusOfficial => 'Oficjalny';

  @override
  String get statusGenerated => 'Wygenerowany';

  @override
  String get roleSystem => 'System';

  @override
  String imagesSelected(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $count zdjęcia',
      many: 'Wybrano $count zdjęć',
      few: 'Wybrano $count zdjęcia',
      one: 'Wybrano $count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String showingBuilds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyświetlono $count builda',
      many: 'Wyświetlono $count buildów',
      few: 'Wyświetlono $count buildy',
      one: 'Wyświetlono $count build',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia temu',
      many: '$count dni temu',
      few: '$count dni temu',
      one: '$count dzień temu',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godziny temu',
      many: '$count godzin temu',
      few: '$count godziny temu',
      one: '$count godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty temu',
      many: '$count minut temu',
      few: '$count minuty temu',
      one: '$count minutę temu',
    );
    return '$_temp0';
  }

  @override
  String weeksAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodnia temu',
      many: '$count tygodni temu',
      few: '$count tygodnie temu',
      one: '$count tydzień temu',
    );
    return '$_temp0';
  }

  @override
  String monthsAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca temu',
      many: '$count miesięcy temu',
      few: '$count miesiące temu',
      one: '$count miesiąc temu',
    );
    return '$_temp0';
  }

  @override
  String moreCount(Object count) {
    return '+ $count więcej';
  }

  @override
  String pageOf(Object page, Object total) {
    return 'Strona $page z $total';
  }

  @override
  String componentDataSource(Object url) {
    return 'Dane komponentów pochodzą z buildcores open db (np. schemat komponentów pod adresem $url).';
  }

  @override
  String get searchGraphicsCards => 'Szukaj kart graficznych...';

  @override
  String get searchMotherboards => 'Szukaj płyt głównych...';

  @override
  String get searchMemory => 'Szukaj pamięci RAM...';

  @override
  String get searchStorage => 'Szukaj dysków...';

  @override
  String get searchPowerSupplies => 'Szukaj zasilaczy...';

  @override
  String get searchCoolers => 'Szukaj chłodzenia...';

  @override
  String get searchCaseFans => 'Szukaj wentylatorów obudowy...';

  @override
  String get searchCases => 'Szukaj obudów...';

  @override
  String get searchMonitors => 'Szukaj monitorów...';

  @override
  String get resetTokenInvalid =>
      'Nieprawidłowy lub wygasły token resetowania. Poproś o nowy link do resetowania hasła.';

  @override
  String get resetLinkExpired =>
      'Link do resetowania wygasł. Poproś o nowy link do resetowania hasła.';

  @override
  String get resetPasswordError =>
      'Wystąpił błąd podczas resetowania hasła. Spróbuj ponownie.';

  @override
  String get confirmationTokenInvalid =>
      'Nieprawidłowy lub wygasły token potwierdzający. Poproś o nową wiadomość potwierdzającą.';

  @override
  String get confirmationLinkExpired =>
      'Link potwierdzający wygasł. Poproś o nową wiadomość potwierdzającą.';

  @override
  String get mustBeLoggedInToSaveBuild =>
      'Musisz się zalogować, aby zapisać build.';

  @override
  String get mustBeLoggedInToComment =>
      'Musisz się zalogować, aby dodać komentarz';

  @override
  String get commentCannotBeEmpty => 'Treść komentarza nie może być pusta';

  @override
  String get userNotLoggedIn => 'Użytkownik nie jest zalogowany';

  @override
  String get accountNotVerified => 'Konto nie zostało zweryfikowane';

  @override
  String get accountBanned => 'Konto zostało zbanowane.';

  @override
  String get loginAlreadyInUse => 'Ta nazwa użytkownika jest już zajęta';

  @override
  String get emailAlreadyInUse => 'Ten adres e-mail jest już używany';

  @override
  String get oldPasswordIncorrect => 'Obecne hasło jest nieprawidłowe!';

  @override
  String get userRegisteredConfirmEmail =>
      'Konto zostało utworzone! Potwierdź je przez e-mail.';

  @override
  String get passwordResetInstructionsSent =>
      'Instrukcje resetowania hasła zostały wysłane!';

  @override
  String get forumEntryPosted => 'Nowy post na forum został opublikowany!';

  @override
  String get forumPostUpdated => 'Post na forum został zaktualizowany!';

  @override
  String get commentPosted => 'Komentarz został dodany!';

  @override
  String get commentUpdated => 'Komentarz został zaktualizowany!';

  @override
  String get imageLimitReached =>
      'Osiągnięto limit zdjęć! Możesz dodać maksymalnie 5 zdjęć.';

  @override
  String get cores2 => 'Rdzenie';

  @override
  String get coresThreads => 'Rdzenie/wątki';

  @override
  String get baseBoost => 'Bazowe/boost';

  @override
  String get microarch => 'Mikroarch.';

  @override
  String get arch => 'Architektura';

  @override
  String get graphics => 'Grafika';

  @override
  String get product => 'Produkt';

  @override
  String get maxGpu => 'Maks. GPU';

  @override
  String get maxCooler => 'Maks. chłodzenie';

  @override
  String get radiator => 'Chłodnica';

  @override
  String get fanQty => 'Liczba went.';

  @override
  String get airflow => 'Przepływ powietrza';

  @override
  String get noise => 'Hałas';

  @override
  String get led => 'LED';

  @override
  String get refresh => 'Odświeżanie';

  @override
  String get panel => 'Panel';

  @override
  String get sync => 'Synchronizacja';

  @override
  String get generalInformation => 'Informacje ogólne';

  @override
  String get performance => 'Wydajność';

  @override
  String get connectivity => 'Łączność';

  @override
  String get headersConnectors => 'Złącza';

  @override
  String get features => 'Funkcje';

  @override
  String get dimensions => 'Wymiary';

  @override
  String get display => 'Ekran';

  @override
  String get compatibilitySection => 'Kompatybilność';

  @override
  String get socketType => 'Typ gniazda';

  @override
  String get performanceCores => 'Rdzenie wydajnościowe';

  @override
  String get efficiencyCores => 'Rdzenie energooszczędne';

  @override
  String get totalThreads => 'Całkowita liczba wątków';

  @override
  String get baseClockPCores => 'Taktowanie bazowe (rdzenie P)';

  @override
  String get boostClockPCores => 'Taktowanie boost (rdzenie P)';

  @override
  String get baseClockECores => 'Taktowanie bazowe (rdzenie E)';

  @override
  String get boostClockECores => 'Taktowanie boost (rdzenie E)';

  @override
  String get sata6GbSPorts => 'Porty SATA 6 Gb/s';

  @override
  String get sata3GbSPorts => 'Porty SATA 3 Gb/s';

  @override
  String get wirelessStandard => 'Standard łączności bezprzewodowej';

  @override
  String get mainPowerConnector => 'Główne złącze zasilania';

  @override
  String get optionalCpuFanHeaders => 'Opcjonalne złącza wentylatorów CPU';

  @override
  String get temperatureSensorHeaders => 'Złącza czujników temperatury';

  @override
  String get thunderboltHeaders => 'Złącza Thunderbolt';

  @override
  String get comPortHeaders => 'Złącza portów COM';

  @override
  String get powerButtonHeader => 'Złącze przycisku zasilania';

  @override
  String get resetButtonHeader => 'Złącze przycisku resetowania';

  @override
  String get powerLedHeader => 'Złącze diody zasilania';

  @override
  String get hddLedHeader => 'Złącze diody HDD';

  @override
  String get totalCapacity => 'Całkowita pojemność';

  @override
  String get moduleQuantity => 'Liczba modułów';

  @override
  String get registeredType => 'Typ rejestrowania';

  @override
  String get powerOutput => 'Moc wyjściowa';

  @override
  String get efficiencyRating => 'Certyfikat sprawności';

  @override
  String get fanlessMode => 'Tryb bezwentylatorowy';

  @override
  String get rearConnectingMbSupport => 'Obsługa płyt ze złączami z tyłu';

  @override
  String get internal35Bays => 'Zatoki wewnętrzne 3,5\"';

  @override
  String get internal25Bays => 'Zatoki wewnętrzne 2,5\"';

  @override
  String get external35Bays => 'Zatoki zewnętrzne 3,5\"';

  @override
  String get external525Bays => 'Zatoki zewnętrzne 5,25\"';

  @override
  String get expansionSlots => 'Sloty rozszerzeń';

  @override
  String get width => 'Szerokość';

  @override
  String get depth => 'Głębokość';

  @override
  String get volume => 'Objętość';

  @override
  String get weight => 'Waga';

  @override
  String get maxCoolerHeight => 'Maks. wysokość chłodzenia';

  @override
  String get connectorType => 'Typ złącza';

  @override
  String get controllerType => 'Typ kontrolera';

  @override
  String get psuShrouded => 'Zasilacz osłonięty';

  @override
  String get psuIncluded => 'Zasilacz w zestawie';

  @override
  String get driveType => 'Typ dysku';

  @override
  String get horizontalResolution => 'Rozdzielczość pozioma';

  @override
  String get verticalResolution => 'Rozdzielczość pionowa';

  @override
  String get waterCooling => 'Chłodzenie wodne';

  @override
  String guideCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count przewodnika',
      many: '$count przewodników',
      few: '$count przewodniki',
      one: '$count przewodnik',
    );
    return '$_temp0';
  }

  @override
  String answerCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odpowiedzi',
      many: '$count odpowiedzi',
      few: '$count odpowiedzi',
      one: '$count odpowiedź',
    );
    return '$_temp0';
  }

  @override
  String slotCount(Object count) {
    return 'Sloty: $count';
  }

  @override
  String bitWidth(Object bits) {
    return '$bits-bit';
  }

  @override
  String nitsValue(Object value) {
    return '$value nitów';
  }

  @override
  String get unitInch => 'cali';

  @override
  String get unitYear => 'rok';

  @override
  String get missingConfirmationToken =>
      'Nieprawidłowy link potwierdzający – brakuje tokenu. Użyj pełnego linku z wiadomości e-mail, który zawiera token.';

  @override
  String get you => 'Ty';

  @override
  String selectedCount(Object count) {
    return 'Wybrano: $count';
  }

  @override
  String get pageNotFound => 'Nie znaleziono strony';

  @override
  String get homeQuizCardTitle => 'Dobierz zestaw PC';

  @override
  String get homeQuizCardBadge => 'Polecane dla początkujących';

  @override
  String get homeQuizCardDescription =>
      'Odpowiedz na 4 proste pytania, aby otrzymać 3 gotowe zestawy PC dopasowane do Twoich potrzeb i budżetu.';

  @override
  String get homeQuizCardAction => 'Rozpocznij kreator';

  @override
  String get homeBuilderCardTitle => 'Złóż komputer samodzielnie';

  @override
  String get homeBuilderCardBadge => 'Pełna kontrola ręczna';

  @override
  String get homeBuilderCardDescription =>
      'Wybierz każdy podzespół ręcznie z automatycznym sprawdzaniem kompatybilności i szacowaniem cen.';

  @override
  String get homeBuilderCardAction => 'Otwórz konfigurator PC';

  @override
  String get quizIntroTitle => 'Dobierzmy odpowiedni komputer dla Ciebie!';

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
  String get quizIntroStartButton => 'Rozpocznij ankietę';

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
  String get quizGenerateBuilds => 'Generuj zestawy';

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
  String get quizTryAgain => 'Spróbuj ponownie';

  @override
  String get quizRetake => 'Powtórz quiz';

  @override
  String get quizQ01Usage => 'Do czego głównie będziesz używać tego komputera?';

  @override
  String get quizAUsageEverydayTitle => 'Codzienny użytek i nauka';

  @override
  String get quizAUsageEverydayDesc =>
      'Przeglądanie internetu, filmy, pakiet biurowy i zajęcia online.';

  @override
  String get quizAUsageGamingTitle => 'Gry komputerowe';

  @override
  String get quizAUsageGamingDesc =>
      'Płynne granie w nowoczesne gry 3D z dobrą jakością grafiki.';

  @override
  String get quizAUsageCreativeTitle => 'Obróbka zdjęć i wideo';

  @override
  String get quizAUsageCreativeDesc =>
      'Montaż filmów, grafika komputerowa, rysowanie i tworzenie treści.';

  @override
  String get quizAUsage3dTitle => 'Projektowanie 3D i inżynieria';

  @override
  String get quizAUsage3dDesc =>
      'Modelowanie 3D, programy CAD, architektura i renderowanie.';

  @override
  String get quizAUsageCodingAiTitle => 'Programowanie, dane i AI';

  @override
  String get quizAUsageCodingAiDesc =>
      'Tworzenie oprogramowania, analiza danych i praca ze sztuczną inteligencją.';

  @override
  String get quizAUsageStreamingTitle => 'Streaming i muzyka';

  @override
  String get quizAUsageStreamingDesc =>
      'Transmisje na żywo, nagrywanie wideo oraz produkcja muzyki.';

  @override
  String get quizQ02Workload => 'Jak wymagające są Twoje codzienne zadania?';

  @override
  String get quizAWorkloadLightTitle => 'Lekkie i podstawowe';

  @override
  String get quizAWorkloadLightDesc =>
      'Podstawowe aplikacje, kilka kart przeglądarki lub okazjonalne lekkie gry.';

  @override
  String get quizAWorkloadModerateTitle => 'Regularna wielozadaniowość';

  @override
  String get quizAWorkloadModerateDesc =>
      'Wiele otwartych programów, regularne granie lub projekty hobbystyczne.';

  @override
  String get quizAWorkloadHeavyTitle => 'Intensywna codzienna praca';

  @override
  String get quizAWorkloadHeavyDesc =>
      'Długie sesje w grach, duże pliki lub wymagające oprogramowanie.';

  @override
  String get quizAWorkloadProTitle => 'Profesjonalna stacja robocza';

  @override
  String get quizAWorkloadProDesc =>
      'Praca zawodowa z renderowaniem, trenowaniem AI lub ciężką produkcją.';

  @override
  String get quizQ03Priority =>
      'Co jest dla Ciebie najważniejsze w komputerze?';

  @override
  String get quizAPriorityGraphicsTitle => 'Mocna grafika';

  @override
  String get quizAPriorityGraphicsDesc =>
      'Więcej detali graficznych i wyższa ostrość obrazu na monitorze.';

  @override
  String get quizAPriorityMultitaskingTitle => 'Szybka wielozadaniowość';

  @override
  String get quizAPriorityMultitaskingDesc =>
      'Dodatkowe rdzenie procesora do płynnej pracy w wielu programach naraz.';

  @override
  String get quizAPriorityQuietTitle => 'Cicha praca';

  @override
  String get quizAPriorityQuietDesc =>
      'Niski poziom hałasu wentylatorów do skupienia, nagrywania lub wspólnych pokoi.';

  @override
  String get quizAPriorityReliabilityTitle => 'Szybki i niezawodny dysk';

  @override
  String get quizAPriorityReliabilityDesc =>
      'Dysk SSD zapewniający szybkie uruchamianie systemu i programów.';

  @override
  String get quizAPriorityLooksTitle => 'Nowoczesny wygląd i podświetlenie';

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
  String get quizResultsTitle => 'Twoje polecane zestawy';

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
  String get quizResultsBuildOwnButton => 'Złóż własny komputer';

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
  String get quizResultsCustomizeButton => 'Dostosuj w konfiguratorze';

  @override
  String get quizResultsDefaultSummary =>
      'Zrównoważony zestaw dopasowany do Twoich preferencji.';

  @override
  String get quizTierBudgetBadge => 'Oszczędny';

  @override
  String get quizTierBudgetTitle => 'Zestaw ekonomiczny';

  @override
  String get quizTierBudgetSummary =>
      'Spełnia najważniejsze wymagania przy zachowaniu ceny w dolnej granicy Twojego budżetu.';

  @override
  String get quizTierBalancedBadge => 'Zrównoważony wybór';

  @override
  String get quizTierBalancedTitle => 'Polecany uniwersalny';

  @override
  String get quizTierBalancedSummary =>
      'Zapewnia najlepszy balans między codzienną szybkością, wydajnością graficzną a ceną.';

  @override
  String get quizTierPerformanceBadge => 'Maksymalna moc';

  @override
  String get quizTierPerformanceTitle => 'Zestaw wydajnościowy';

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

  @override
  String get help => 'Pomoc';

  @override
  String get userManual => 'Instrukcja';

  @override
  String get learnMore => 'Dowiedz się Więcej';
}
