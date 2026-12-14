// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get language => 'Türkçe';

  @override
  String get appTitle => 'KazaBuild';

  @override
  String get exploreBuilds => 'Build\'leri Keşfet';

  @override
  String get discoverAmazingBuilds =>
      'Topluluktan harika PC build\'lerini keşfedin';

  @override
  String get searchBuilds => 'Build ara...';

  @override
  String get myBuilds => 'Build\'lerim';

  @override
  String get takeQuiz => 'Quiz\'e Başla';

  @override
  String get startBuild => 'Build Başlat';

  @override
  String get close => 'Kapat';

  @override
  String get addToBuild => 'Build\'e Ekle';

  @override
  String get save => 'Kaydet';

  @override
  String get cancel => 'İptal';

  @override
  String get newText => 'Yeni';

  @override
  String get filters => 'Filtreler';

  @override
  String get sortBy => 'Sırala';

  @override
  String get latest => 'En Yeni';

  @override
  String get popular => 'Popüler';

  @override
  String get price => 'Fiyat';

  @override
  String get clearAllFilters => 'Tüm Filtreleri Temizle';

  @override
  String buildsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'build',
      one: 'build',
    );
    return '$count $_temp0';
  }

  @override
  String get home => 'Ana Sayfa';

  @override
  String get explore => 'Keşfet';

  @override
  String get parts => 'Parçalar';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Ayarlar';

  @override
  String get logout => 'Çıkış Yap';

  @override
  String get login => 'Giriş Yap';

  @override
  String get signUp => 'Kayıt Ol';

  @override
  String get welcomeBack => 'Tekrar Hoş Geldiniz!';

  @override
  String get pcBuildingPlatform => 'PC Build Platformu';

  @override
  String get buildNow => 'Build Oluştur';

  @override
  String get openInBuilder => 'Builder`da Aç';

  @override
  String get guides => 'Kılavuzlar';

  @override
  String get forums => 'Forumlar';

  @override
  String get adminPanel => 'Yönetici Paneli';

  @override
  String get signIn => 'Giriş Yap';

  @override
  String get welcome => 'Hoş Geldiniz';

  @override
  String get viewProfile => 'Profili Görüntüle';

  @override
  String get cpu => 'İşlemci';

  @override
  String get gpu => 'Ekran Kartı';

  @override
  String get motherboard => 'Anakart';

  @override
  String get memoryRam => 'Bellek (RAM)';

  @override
  String get storage => 'Depolama';

  @override
  String get powerSupply => 'Güç Kaynağı';

  @override
  String get cooler => 'Soğutucu';

  @override
  String get caseFan => 'Kasa Fanı';

  @override
  String get pcCase => 'Kasa';

  @override
  String get monitor => 'Monitör';

  @override
  String get saveBuild => 'Build\'i Kaydet';

  @override
  String get buildName => 'Build Adı';

  @override
  String get description => 'Açıklama (Opsiyonel)';

  @override
  String get tags => 'Etiketler (Opsiyonel)';

  @override
  String get noTagsAvailable => 'Etiket mevcut değil';

  @override
  String get errorLoadingTags => 'Etiketler yüklenirken hata oluştu';

  @override
  String get buildSavedSuccessfully => 'Build başarıyla kaydedildi!';

  @override
  String get failedToSaveBuild => 'Build kaydedilemedi';

  @override
  String get startNewBuild => 'Yeni Build Başlat?';

  @override
  String get unsavedChanges =>
      'Kaydedilmemiş değişiklikleriniz var. Mevcut build\'i temizlemek istediğinize emin misiniz?';

  @override
  String get clearBuild => 'Build\'i Temizle';

  @override
  String get postBuild => 'Build\'i Yayınla';

  @override
  String get enterBuildName => 'Build\'iniz için bir ad girin';

  @override
  String get describeBuild => 'Build\'inizi için açıklama...';

  @override
  String get pleaseEnterName => 'Lütfen bir ad girin';

  @override
  String get all => 'Tümü';

  @override
  String get any => 'Herhangi';

  @override
  String get noGuidesFound => 'Bu kategoride kılavuz bulunamadı';

  @override
  String get guidesTitle => 'PC Build Kılavuzları';

  @override
  String get guidesDescription => 'Uzman kılavuzlardan ve eğitimlerden öğrenin';

  @override
  String get newest => 'En Yeni';

  @override
  String get oldest => 'En Eski';

  @override
  String get troubleshooting => 'Sorun Giderme';

  @override
  String get buildAdvice => 'Build Tavsiyesi';

  @override
  String get showOffBuild => 'Build\'ini Göster';

  @override
  String get startDiscussion => 'Tartışma Başlat';

  @override
  String get noPostsFound => 'Gönderi bulunamadı';

  @override
  String get error => 'Hata';

  @override
  String get searchPosts => 'Gönderi ara...';

  @override
  String get frequentlyAskedQuestions => 'Sık Sorulan Sorular';

  @override
  String get findAnswersToCommonQuestions =>
      'KAZABUILD hakkında sık sorulan sorulara cevaplar bulun';

  @override
  String get whatIsKazabuild => 'KAZABUILD nedir?';

  @override
  String get whatIsKazabuildAnswer =>
      'KAZABUILD, meraklıların özel PC build\'leri oluşturabileceği, paylaşabileceği ve keşfedebileceği kapsamlı bir PC build platformudur. İster yeni başlayan ister uzman olun, KAZABUILD mükemmel PC konfigürasyonunu tasarlamanıza, uzman tavsiyeleri almanıza ve PC build topluluğuyla bağlantı kurmanıza yardımcı olur.';

  @override
  String get howDoICreateABuild => 'PC build\'i nasıl oluştururum?';

  @override
  String get howDoICreateABuildAnswer =>
      'PC build\'i oluşturmak çok kolay! Navigasyon menüsünden \"Build Oluştur\"a tıklayın ve interaktif build sihirbazımızla yönlendirileceksiniz. CPU, GPU, RAM, depolama ve daha fazlası gibi çeşitli kategorilerden bileşenler seçebilirsiniz. Sistemimiz uyumluluğu kontrol etmenize ve ihtiyaçlarınıza ve bütçenize göre optimal konfigürasyonlar önermenize yardımcı olur.';

  @override
  String get arePricesUpToDate => 'Bileşen fiyatları güncel mi?';

  @override
  String get arePricesUpToDateAnswer =>
      'Bileşen veritabanımızı ve fiyatlandırmamızı mümkün olduğunca güncel tutmaya çalışıyoruz. Ancak, fiyatlar pazarda sık sık dalgalanabilir. Satın almadan önce resmi perakendecilerden en son fiyatları kontrol etmenizi öneririz. Platformumuz bütçenizi planlamanıza yardımcı olmak için iyi bir tahmin sağlar.';

  @override
  String get canIShareMyBuilds =>
      'Build\'lerimi başkalarıyla paylaşabilir miyim?';

  @override
  String get canIShareMyBuildsAnswer =>
      'Kesinlikle! KAZABUILD sosyal bir platform olarak tasarlanmıştır. Build\'lerinizi toplulukla paylaşabilir, geri bildirim alabilir ve başkalarına ilham verebilirsiniz. Ayrıca diğer kullanıcılar tarafından oluşturulan build\'leri keşfedebilir, favorilerinizi kaydedebilir ve farklı konfigürasyonlardan öğrenebilirsiniz.';

  @override
  String get howDoICheckCompatibility =>
      'Bileşen uyumluluğunu nasıl kontrol ederim?';

  @override
  String get howDoICheckCompatibilityAnswer =>
      'Build sihirbazımız, parça seçerken bileşen uyumluluğunu otomatik olarak kontrol eder. Sistem, soket uyumluluğu, güç kaynağı gereksinimleri, kasa boyutu ve daha fazlası gibi faktörleri doğrular. Herhangi bir uyumluluk sorunu varsa, uyumlu alternatifler için önerilerle bilgilendirilirsiniz.';

  @override
  String get isKazabuildFree => 'KAZABUILD ücretsiz mi?';

  @override
  String get isKazabuildFreeAnswer =>
      'Evet! KAZABUILD tamamen ücretsizdir. Sınırsız build oluşturabilir, topluluğu gezinebilir, forumlara katılabilir ve tüm kılavuzlarımıza ve kaynaklarımıza hiçbir ücret ödemeden erişebilirsiniz. Başlamak için sadece bir hesap oluşturun ve build\'lerinizi kaydetme ve tartışmalara katılma gibi ek özelliklerin kilidini açın.';

  @override
  String get howCanIGetHelp => 'Build\'im için nasıl yardım alabilirim?';

  @override
  String get howCanIGetHelpAnswer =>
      'KAZABUILD\'de yardım almanın birkaç yolu vardır. Deneyimli build\'cilerin ve meraklıların yardımcı olmaktan mutluluk duyacağı forumlarımızda sorular sorabilirsiniz. Ayrıca öğreticiler ve ipuçları için kapsamlı kılavuzlar bölümümüze göz atabilirsiniz. Ek olarak, toplulukta benzer build\'lerde yorum yaparak spesifik tavsiyeler alabilirsiniz.';

  @override
  String get canISaveMultipleBuilds => 'Birden fazla build kaydedebilir miyim?';

  @override
  String get canISaveMultipleBuildsAnswer =>
      'Evet! Bir hesap oluşturduktan sonra, birden fazla build kaydedebilir ve istediğiniz zaman erişebilirsiniz. Bu, oyun, içerik oluşturma veya workstation kurulumları gibi çeşitli amaçlar için farklı build\'ler planlamak için mükemmeldir. Ayrıca kaydedilmiş build\'lerinizi düzenleyebilir, çoğaltabilir ve paylaşabilirsiniz.';

  @override
  String get links => 'Bağlantılar';

  @override
  String get info => 'Bilgi';

  @override
  String get aboutUs => 'Hakkımızda';

  @override
  String get contactFeedback => 'İletişim & Geri Bildirim';

  @override
  String get copyright => '© KAZA BUILD';

  @override
  String get builds => 'Build\'ler';

  @override
  String get pcPartsCategories => 'PC Parçaları Kategorileri';

  @override
  String get chooseCategoryToBrowse =>
      'Mevcut PC bileşenlerini görmek için bir kategori seçin';

  @override
  String get errorLoadingParts => 'Parçalar yüklenirken hata oluştu';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ürün',
      one: 'ürün',
    );
    return '$count $_temp0';
  }

  @override
  String get priceNotAvailable => 'Fiyat Mevcut Değil';

  @override
  String get manageAccountSettings =>
      'Hesap ayarlarınızı ve tercihlerinizi yönetin';

  @override
  String get profilePicture => 'Profil Resmi';

  @override
  String get profileInformation => 'Profil Bilgileri';

  @override
  String get displayName => 'Görünen Adınız';

  @override
  String get username => 'Kullanıcı Adınız';

  @override
  String get usernameCannotBeChanged => 'Kullanıcı adı değiştirilemez';

  @override
  String get bio => 'Biyografi';

  @override
  String get notSet => 'Ayarlanmadı';

  @override
  String get phoneNumber => 'Telefon Numarası';

  @override
  String get address => 'Adres';

  @override
  String get privacySecurity => 'Gizlilik & Güvenlik';

  @override
  String get profilePrivacy => 'Profil Gizliliği';

  @override
  String get private => 'Özel';

  @override
  String get public => 'Herkese Açık';

  @override
  String get changePassword => 'Şifre Değiştir';

  @override
  String get updateAccountPassword => 'Hesap şifrenizi güncelleyin';

  @override
  String get preferences => 'Tercihler';

  @override
  String get theme => 'Tema';

  @override
  String get light => 'Açık';

  @override
  String get dark => 'Koyu';

  @override
  String get system => 'Sistem';

  @override
  String get chooseFromGallery => 'Galeriden Seç';

  @override
  String get takePhoto => 'Fotoğraf Çek';

  @override
  String get supportedFormats =>
      'Desteklenen formatlar: JPG, JPEG, PNG, GIF, WEBP, AVIF, BMP, TIFF, HEIC, ICO. Maksimum boyut: 25MB.';

  @override
  String get profilePictureUpdated => 'Profil resmi başarıyla güncellendi!';

  @override
  String get profileUpdated => 'Profil başarıyla güncellendi!';

  @override
  String get updateFailed => 'Güncelleme başarısız';

  @override
  String get failedToUpload => 'Yükleme başarısız';

  @override
  String get editAddress => 'Adresi Düzenle';

  @override
  String get country => 'Ülke';

  @override
  String get provinceState => 'İl / Eyalet';

  @override
  String get city => 'Şehir';

  @override
  String get street => 'Sokak';

  @override
  String get number => 'Numara';

  @override
  String get postalCode => 'Posta Kodu';

  @override
  String get apartmentOptional => 'Daire (Opsiyonel)';

  @override
  String get displayNameMustBeAtLeast4 =>
      'Görünen ad en az 4 karakter olmalıdır';

  @override
  String get enterDisplayName => 'Görünen Ad Girin';

  @override
  String get enterBio => 'Biyografi Girin';

  @override
  String get enterPhoneNumber => 'Telefon Numarası Girin';

  @override
  String get manufacturer => 'Üretici';

  @override
  String get type => 'Tür';

  @override
  String get releaseDate => 'Çıkış Tarihi';

  @override
  String get email => 'E-posta';

  @override
  String get noBuildsFound => 'Build bulunamadı';

  @override
  String get tryAdjustingFilters =>
      'Filtrelerinizi ayarlamayı deneyin veya daha sonra tekrar kontrol edin';

  @override
  String get errorLoadingBuilds => 'Build\'ler yüklenirken hata';

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get status => 'Durum';

  @override
  String get noImage => 'Resim Yok';

  @override
  String get clickToViewComponents => 'Bileşenleri görmek için tıklayın';

  @override
  String get components => 'Bileşenler';

  @override
  String get comments => 'Yorumlar';

  @override
  String get noImageAvailable => 'Resim Mevcut Değil';

  @override
  String get postedOn => 'Yayınlandı';

  @override
  String get wishlistBuild => 'Build\'i İstek Listesine Ekle';

  @override
  String get noComponentsListed => 'Listelenen bileşen yok';

  @override
  String fromVendors(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'satıcıdan',
      one: 'satıcıdan',
    );
    return '$count $_temp0';
  }

  @override
  String get signInToComment => 'Bu build\'e yorum yapmak için giriş yapın';

  @override
  String get pleaseSignInToComment =>
      'Lütfen yorum yapmak için giriş yapın. Giriş yapmak için navigasyon barını kullanın.';

  @override
  String get writeComment => 'Yorum yazın...';

  @override
  String get post => 'Gönder';

  @override
  String get pleaseSignInToCommentShort =>
      'Lütfen yorum yapmak için giriş yapın';

  @override
  String get failedToLoadComments => 'Yorumlar yüklenemedi';

  @override
  String get noCommentsYet => 'Henüz yorum yok. İlk yorumu siz yapın!';

  @override
  String get pleaseSignInToRate =>
      'Lütfen bu build\'i değerlendirmek için giriş yapın.';

  @override
  String get pleaseSignInToRateBuilds =>
      'Lütfen build\'leri değerlendirmek için giriş yapın';

  @override
  String get failedToSubmitRating => 'Değerlendirme gönderilemedi';

  @override
  String get removeRating => 'Değerlendirmeyi kaldır';

  @override
  String get rate => 'Değerlendir';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get vendors => 'Satıcılar';

  @override
  String get similarBuilds => 'Benzer Build\'ler';

  @override
  String get series => 'Seri';

  @override
  String get socket => 'Soket';

  @override
  String get chipset => 'Yonga Seti';

  @override
  String get formFactor => 'Form Faktörü';

  @override
  String get memoryType => 'Bellek Türü';

  @override
  String get ramType => 'RAM Türü';

  @override
  String get capacity => 'Kapasite';

  @override
  String get speed => 'Hız';

  @override
  String get tdp => 'TDP';

  @override
  String get length => 'Uzunluk';

  @override
  String get height => 'Yükseklik';

  @override
  String get baseClock => 'Temel Saat Hızı';

  @override
  String get boostClock => 'Boost Saat Hızı';

  @override
  String get coreCount => 'Çekirdek Sayısı';

  @override
  String get threads => 'İş Parçacığı';

  @override
  String get vram => 'VRAM';

  @override
  String get microarchitecture => 'Mikromimari';

  @override
  String get coreFamily => 'Çekirdek Ailesi';

  @override
  String get totalCores => 'Toplam Çekirdek';

  @override
  String get pCores => 'P-Çekirdek';

  @override
  String get eCores => 'E-Çekirdek';

  @override
  String get l1Cache => 'L1 Önbellek';

  @override
  String get l2Cache => 'L2 Önbellek';

  @override
  String get l3Cache => 'L3 Önbellek';

  @override
  String get l4Cache => 'L4 Önbellek';

  @override
  String get lithography => 'Litografi';

  @override
  String get packaging => 'Paketleme';

  @override
  String get includesCooler => 'Soğutucu Dahil';

  @override
  String get smtSupport => 'SMT Desteği';

  @override
  String get eccSupport => 'ECC Desteği';

  @override
  String get integratedGraphics => 'Entegre Grafik';

  @override
  String get memoryClock => 'Bellek Saat Hızı';

  @override
  String get memoryBusWidth => 'Bellek Veri Yolu Genişliği';

  @override
  String get slotWidth => 'Yuva Genişliği';

  @override
  String get totalSlots => 'Toplam Yuva';

  @override
  String get coolingType => 'Soğutma Türü';

  @override
  String get frameSync => 'Kare Senkronizasyonu';

  @override
  String get ramSlots => 'RAM Yuvaları';

  @override
  String get maxRam => 'Maksimum RAM';

  @override
  String get cpuFanHeaders => 'CPU Fan Başlıkları';

  @override
  String get caseFanHeaders => 'Kasa Fan Başlıkları';

  @override
  String get pumpHeaders => 'Pompa Başlıkları';

  @override
  String get audioChipset => 'Ses Yonga Seti';

  @override
  String get maxAudioChannels => 'Maksimum Ses Kanalları';

  @override
  String get raidSupport => 'RAID Desteği';

  @override
  String get biosFlashback => 'BIOS Flashback';

  @override
  String get clearCmos => 'CMOS Temizle';

  @override
  String get casLatency => 'CAS Gecikmesi';

  @override
  String get timings => 'Zamanlamalar';

  @override
  String get modules => 'Modüller';

  @override
  String get moduleCapacity => 'Modül Kapasitesi';

  @override
  String get ecc => 'ECC';

  @override
  String get registered => 'Kayıtlı';

  @override
  String get heatSpreader => 'Isı Yayıcı';

  @override
  String get rgb => 'RGB';

  @override
  String get voltage => 'Voltaj';

  @override
  String get interface => 'Arayüz';

  @override
  String get nvme => 'NVMe';

  @override
  String get wattage => 'Güç';

  @override
  String get efficiency => 'Verimlilik';

  @override
  String get modularity => 'Modülerlik';

  @override
  String get fanless => 'Fansız';

  @override
  String get radiatorSize => 'Radyatör Boyutu';

  @override
  String get fanSize => 'Fan Boyutu';

  @override
  String get fanQuantity => 'Fan Miktarı';

  @override
  String get minFanSpeed => 'Min Fan Hızı';

  @override
  String get maxFanSpeed => 'Max Fan Hızı';

  @override
  String get minNoise => 'Min Gürültü';

  @override
  String get maxNoise => 'Max Gürültü';

  @override
  String get fanlessOperation => 'Fansız Çalışma';

  @override
  String get size => 'Boyut';

  @override
  String get quantity => 'Miktar';

  @override
  String get minAirflow => 'Min Hava Akışı';

  @override
  String get maxAirflow => 'Max Hava Akışı';

  @override
  String get pwm => 'PWM';

  @override
  String get ledType => 'LED Türü';

  @override
  String get connector => 'Konnektör';

  @override
  String get controller => 'Kontrolcü';

  @override
  String get staticPressure => 'Statik Basınç';

  @override
  String get flowDirection => 'Akış Yönü';

  @override
  String get powerSupplyShrouded => 'Güç Kaynağı Korumalı';

  @override
  String get includedPsu => 'Dahil PSU';

  @override
  String get transparentSidePanel => 'Şeffaf Yan Panel';

  @override
  String get sidePanelType => 'Yan Panel Türü';

  @override
  String get maxGpuLength => 'Maksimum GPU Uzunluğu';

  @override
  String get maxCpuCoolerHeight => 'Maksimum CPU Soğutucu Yüksekliği';

  @override
  String get screenSize => 'Ekran Boyutu';

  @override
  String get resolution => 'Çözünürlük';

  @override
  String get refreshRate => 'Yenileme Hızı';

  @override
  String get panelType => 'Panel Türü';

  @override
  String get responseTime => 'Yanıt Süresi';

  @override
  String get viewingAngle => 'Görüş Açısı';

  @override
  String get aspectRatio => 'En-Boy Oranı';

  @override
  String get maxBrightness => 'Maksimum Parlaklık';

  @override
  String get hdr => 'HDR';

  @override
  String get adaptiveSync => 'Adaptif Senkronizasyon';

  @override
  String get sata6Gbs => 'SATA 6 Gb/s';

  @override
  String get sata3Gbs => 'SATA 3 Gb/s';

  @override
  String get u2Ports => 'U.2 Portları';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get argb5vHeaders => 'ARGB 5V Başlıkları';

  @override
  String get rgb12vHeaders => 'RGB 12V Başlıkları';

  @override
  String get internal35BayAmount => '3.5\" Bölmeler';

  @override
  String get internal25BayAmount => '2.5\" Bölmeler';

  @override
  String get external525BayAmount => '5.25\" Harici Bölmeler';

  @override
  String get external35BayAmount => '3.5\" Harici Bölmeler';

  @override
  String get waterCooled => 'Su Soğutmalı';

  @override
  String get airCooled => 'Hava Soğutmalı';

  @override
  String get heroTitle =>
      'Nereden başlayacağınızdan emin değil misiniz?\nbaşlamak için bu kısa quizi yapın';

  @override
  String get heroDescription =>
      'Build nesilleri, uyumluluk, fiyat dönüşümü, topluluk build\'leri ve forum tartışmaları özelliklerini sunuyoruz';

  @override
  String get buildGenerations => 'build nesilleri';

  @override
  String get compatibility => 'uyumluluk';

  @override
  String get priceConversion => 'fiyat dönüşümü';

  @override
  String get communityBuilds => 'topluluk build\'leri';

  @override
  String get forumDiscussions => 'forum tartışmaları';

  @override
  String get appName => 'KAZABUILD';

  @override
  String get unread => 'Okunmamış';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get messages => 'Mesajlar';

  @override
  String get messagesDescription =>
      'Diğer kullanıcılarla bağlantı kurun ve iletişime geçin.';

  @override
  String get searchNotifications => 'Bildirimleri ara...';

  @override
  String get searchMessages => 'Mesajları ara...';

  @override
  String get noFeaturedBuilds => 'Henüz öne çıkan build seçilmedi';

  @override
  String get featuredBuilds => 'Öne Çıkan Build\'ler';

  @override
  String get couldNotLoadFeaturedBuilds => 'Öne çıkan build\'ler yüklenemedi';

  @override
  String get pcBuilder => 'PC Oluşturucu';

  @override
  String get configurePcBuild =>
      'Uyumluluk kontrolü ile özel PC build\'inizi yapılandırın.';

  @override
  String get buildSuccessfullySaved => 'Build profilinize başarıyla kaydedildi';

  @override
  String get replies => 'Yanıtlar';

  @override
  String get noRepliesYet => 'Henüz yanıt yok. İlk siz olun!';

  @override
  String get signInToContinue => 'Yolculuğunuza devam etmek için giriş yapın';

  @override
  String get compatibleProducts => 'Uyumlu Ürünler';

  @override
  String compatibleProductsCount(Object count) {
    return 'Uyumlu Ürünler ($count)';
  }

  @override
  String compatibleProductsCountPage(Object count, Object page) {
    return 'Uyumlu Ürünler ($count) • Sayfa $page';
  }

  @override
  String get page => 'Sayfa';

  @override
  String get compare => 'Karşılaştır';

  @override
  String compareCount(Object max, Object selected) {
    return 'Karşılaştır ($selected/$max)';
  }

  @override
  String get clear => 'Temizle';

  @override
  String get clearFilters => 'Filtreleri Temizle';

  @override
  String get compatibilityFilter => 'Uyumluluk Filtresi';

  @override
  String get componentComparison => 'Bileşen Karşılaştırması';

  @override
  String get spec => 'Özellik';

  @override
  String get previous => 'Önceki';

  @override
  String get next => 'Sonraki';

  @override
  String get searchProcessors => 'İşlemci ara...';

  @override
  String maxComparisonLimit(Object max) {
    return 'Aynı anda en fazla $max bileşeni karşılaştırabilirsiniz.';
  }

  @override
  String get clearSelection => 'Seçimi Temizle';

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
  String get homeQuizCardTitle => 'Bana Uygun PC\'yi Bul';

  @override
  String get homeQuizCardBadge => 'Yeni Başlayanlar İçin Önerilen';

  @override
  String get homeQuizCardDescription =>
      'İhtiyaçlarınıza ve bütçenize uygun 3 hazır PC önerisi almak için 4 basit soruyu yanıtlayın.';

  @override
  String get homeQuizCardAction => 'Rehberli Quize Başla';

  @override
  String get homeBuilderCardTitle => 'Sıfırdan PC Oluştur';

  @override
  String get homeBuilderCardBadge => 'Tam Manuel Kontrol';

  @override
  String get homeBuilderCardDescription =>
      'Otomatik uyumluluk kontrolü ve canlı fiyat tahminleriyle her bileşeni kendiniz seçin.';

  @override
  String get homeBuilderCardAction => 'PC Oluşturucuyu Aç';

  @override
  String get quizIntroTitle => 'Size En Uygun PC\'yi Bulalım!';

  @override
  String get quizIntroSubtitle =>
      'Size özel 3 PC önerisi almak için yaklaşık 1 dakikada 4 kısa soruyu yanıtlayın!';

  @override
  String get quizIntroStep1Title =>
      '1. Bilgisayarın ne için kullanılacağını seçin';

  @override
  String get quizIntroStep1Desc =>
      'Günlük kullanım, oyun, yaratıcı işler veya özel uygulamalar arasından seçim yapın.';

  @override
  String get quizIntroStep2Title => '2. Öncelikleri ve bütçeyi belirleyin';

  @override
  String get quizIntroStep2Desc =>
      'Sizin için en önemli özellikleri ve PLN cinsinden bütçe aralığını seçin.';

  @override
  String get quizIntroStep3Title => '3. 3 özel öneriyi karşılaştırın';

  @override
  String get quizIntroStep3Desc =>
      'İhtiyaçlarınıza hangisinin uyduğunu görmek için her seviye için özel olarak hazırlanmış açıklamaları inceleyin.';

  @override
  String get quizIntroForSomeoneElseTitle =>
      'Başkası için mi PC topluyorsunuz?';

  @override
  String get quizIntroForSomeoneElseDesc =>
      'Soruları bilgisayarı kullanacak kişiymiş gibi yanıtlamanız yeterli!';

  @override
  String get quizIntroSignInTitle =>
      'Sistem oluşturmak için giriş yapmanız gerekir';

  @override
  String get quizIntroSignInDesc =>
      'Cevaplarınızı kaydedebilmemiz ve size özel 3 PC önerisi oluşturabilmemiz için lütfen önce giriş yapın.';

  @override
  String get quizIntroStartButton => 'Ankete Başla';

  @override
  String get quizNoQuestions => 'Mevcut soru bulunamadı';

  @override
  String get quizErrorLoading => 'Sorular yüklenirken hata oluştu';

  @override
  String quizStepOf(Object current, Object total) {
    return 'Adım $current / $total';
  }

  @override
  String get quizSelectOneHint => 'Bir seçenek belirleyin';

  @override
  String get quizSelectMultipleHint =>
      'Bir veya daha fazla seçenek belirleyebilirsiniz';

  @override
  String get quizOptionalHint =>
      'İsteğe bağlı — önemli özellikleri seçin veya devam etmek için atlayın';

  @override
  String get quizBack => 'Geri';

  @override
  String get quizSkip => 'Atla';

  @override
  String get quizGenerateBuilds => 'Sistemleri Oluştur';

  @override
  String get quizSelectionRequiredTitle => 'Seçim gerekli';

  @override
  String get quizSelectionRequiredMessage =>
      'Devam etmek için lütfen en az bir cevap seçin.';

  @override
  String get quizOk => 'Tamam';

  @override
  String get quizGeneratingTitle => 'Önerilen 3 sisteminiz oluşturuluyor...';

  @override
  String get quizGeneratingSubtitle =>
      'Cevaplarınıza göre PLN cinsinden uyumlu bileşenleri eşleştiriyoruz.';

  @override
  String get quizNoMatchingComponents =>
      'Cevaplarınıza uyan bileşenler bulunamadı. Lütfen seçimlerinizi değiştirip quizi tekrar deneyin.';

  @override
  String get quizGenerationFailed =>
      'Sistemler oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get quizTryAgain => 'Tekrar Dene';

  @override
  String get quizRetake => 'Quizi Tekrarla';

  @override
  String get quizQ01Usage =>
      'Bu bilgisayarı ağırlıklı olarak ne için kullanacaksınız?';

  @override
  String get quizAUsageEverydayTitle => 'Günlük Kullanım ve Eğitim';

  @override
  String get quizAUsageEverydayDesc =>
      'İnternette gezinme, filmler, ofis uygulamaları ve çevrimiçi dersler.';

  @override
  String get quizAUsageGamingTitle => 'Oyun';

  @override
  String get quizAUsageGamingDesc =>
      'Modern 3D oyunları yüksek görsel kalitede akıcı şekilde oynama.';

  @override
  String get quizAUsageCreativeTitle => 'Fotoğraf ve Video Düzenleme';

  @override
  String get quizAUsageCreativeDesc =>
      'Video kurgu, grafik tasarım, çizim ve içerik üretimi.';

  @override
  String get quizAUsage3dTitle => '3D Tasarım ve Mühendislik';

  @override
  String get quizAUsage3dDesc =>
      '3D modelleme, CAD yazılımları, mimari ve render işlemleri.';

  @override
  String get quizAUsageCodingAiTitle => 'Programlama, Veri ve Yapay Zeka';

  @override
  String get quizAUsageCodingAiDesc =>
      'Yazılım geliştirme, veri analizi ve yapay zeka iş yükleri.';

  @override
  String get quizAUsageStreamingTitle => 'Yayın ve Müzik';

  @override
  String get quizAUsageStreamingDesc =>
      'Canlı yayın, video kaydı ve müzik prodüksiyonu.';

  @override
  String get quizQ02Workload => 'Günlük işleriniz ne kadar yoğun?';

  @override
  String get quizAWorkloadLightTitle => 'Hafif ve Günlük';

  @override
  String get quizAWorkloadLightDesc =>
      'Temel uygulamalar, birkaç tarayıcı sekmesi veya ara sıra hafif oyunlar.';

  @override
  String get quizAWorkloadModerateTitle => 'Düzenli Çoklu Görev';

  @override
  String get quizAWorkloadModerateDesc =>
      'Birçok açık program, düzenli oyun veya hobi projeleri.';

  @override
  String get quizAWorkloadHeavyTitle => 'Yoğun Günlük Kullanım';

  @override
  String get quizAWorkloadHeavyDesc =>
      'Uzun oyun seansları, büyük dosyalar veya yüksek gereksinimli yazılımlar.';

  @override
  String get quizAWorkloadProTitle => 'Profesyonel İş İstasyonu';

  @override
  String get quizAWorkloadProDesc =>
      'Tam zamanlı render, yapay zeka eğitimi veya ağır prodüksiyon işleri.';

  @override
  String get quizQ03Priority =>
      'Bilgisayarınızda sizin için en önemli olan nedir?';

  @override
  String get quizAPriorityGraphicsTitle => 'Güçlü Grafik Performansı';

  @override
  String get quizAPriorityGraphicsDesc =>
      'Daha yüksek görsel detaylar ve daha keskin ekran çözünürlüğü.';

  @override
  String get quizAPriorityMultitaskingTitle => 'Hızlı Çoklu Görev';

  @override
  String get quizAPriorityMultitaskingDesc =>
      'Aynı anda birçok uygulamayı akıcı çalıştırmak için ek işlemci çekirdekleri.';

  @override
  String get quizAPriorityQuietTitle => 'Sessiz Çalışma';

  @override
  String get quizAPriorityQuietDesc =>
      'Odaklanma, kayıt alma veya ortak odalar için düşük fan gürültüsü.';

  @override
  String get quizAPriorityReliabilityTitle => 'Hızlı ve Güvenilir Depolama';

  @override
  String get quizAPriorityReliabilityDesc =>
      'Hızlı sistem açılışı ve kısa yükleme süreleri için SSD depolama.';

  @override
  String get quizAPriorityLooksTitle => 'Modern Görünüm ve Aydınlatma';

  @override
  String get quizAPriorityLooksDesc =>
      'Şık kasa ve özelleştirilebilir RGB aydınlatma.';

  @override
  String get quizQ04Budget => 'Bütçeniz ne kadar?';

  @override
  String get quizABudgetEntryTitle => '2 000 – 3 200 zł';

  @override
  String get quizABudgetEntryDesc =>
      'Günlük kullanım ve hafif görevler için giriş seviyesi.';

  @override
  String get quizABudgetBalancedTitle => '3 200 – 4 800 zł';

  @override
  String get quizABudgetBalancedDesc =>
      'Çoğu kullanıcı için dengeli fiyat ve performans.';

  @override
  String get quizABudgetMidHighTitle => '4 800 – 7 000 zł';

  @override
  String get quizABudgetMidHighDesc =>
      'Akıcı oyun ve yaratıcı çalışmalar için üst orta seviye.';

  @override
  String get quizABudgetPerformanceTitle => '7 000 – 10 500 zł';

  @override
  String get quizABudgetPerformanceDesc =>
      'Zorlu oyunlar ve ağır uygulamalar için yüksek performans.';

  @override
  String get quizABudgetEnthusiastTitle => '10 500 – 15 000 zł';

  @override
  String get quizABudgetEnthusiastDesc =>
      'Maksimum güç ve uzun ömür için üst düzey donanım.';

  @override
  String get quizResultsSignInPrompt =>
      'Kişiselleştirilmiş önerilerinizi görmek için giriş yapın.';

  @override
  String get quizResultsTitle => 'Önerilen Sistemleriniz';

  @override
  String get quizResultsSubtitle =>
      'Cevaplarınıza göre farklı fiyat seviyelerinde 3 uyumlu sistem hazırladık.';

  @override
  String get quizResultsEmptyTitle =>
      'Cevaplarınız için sistem oluşturulamadı.';

  @override
  String get quizResultsEmptySubtitle =>
      'Tercihlerinizi değiştirip quizi yeniden çalıştırmayı deneyin.';

  @override
  String get quizResultsLoadError => 'Sistemleriniz yüklenemedi.';

  @override
  String get quizResultsBuildOwnButton => 'Kendi PC\'ni Oluştur';

  @override
  String get quizResultsEstimatedPrice => 'Tahmini fiyat';

  @override
  String get quizResultsPriceDisclaimer =>
      'PLN cinsinden tahmini toplam. Güncel fiyatları satıcılardan doğrulayın.';

  @override
  String get quizResultsWhyFitsTitle => 'Bu sistem neden size uygun';

  @override
  String quizResultsBestForLabel(Object usages) {
    return 'Uygun kullanım: $usages';
  }

  @override
  String quizResultsShowAllComponents(Object count) {
    return 'Tüm bileşenleri göster ($count)';
  }

  @override
  String get quizResultsLoadingComponents => 'Bileşenler yükleniyor...';

  @override
  String get quizResultsComponentsUnavailable => 'Bileşenler mevcut değil';

  @override
  String get quizResultsCustomizeButton => 'Oluşturucuda Özelleştir';

  @override
  String get quizResultsDefaultSummary =>
      'Tercihlerinize göre hazırlanmış dengeli bir sistem.';

  @override
  String get quizTierBudgetBadge => 'Ekonomik';

  @override
  String get quizTierBudgetTitle => 'Fiyat Odaklı Başlangıç';

  @override
  String get quizTierBudgetSummary =>
      'Toplam maliyeti bütçenizin alt sınırında tutarak temel ihtiyaçlarınızı karşılar.';

  @override
  String get quizTierBalancedBadge => 'Dengeli Seçim';

  @override
  String get quizTierBalancedTitle => 'Önerilen Çok Yönlü Sistem';

  @override
  String get quizTierBalancedSummary =>
      'Günlük hız, grafik gücü ve fiyat arasında en iyi dengeyi sunar.';

  @override
  String get quizTierPerformanceBadge => 'Maksimum Performans';

  @override
  String get quizTierPerformanceTitle => 'Yüksek Güçlü Sistem';

  @override
  String get quizTierPerformanceSummary =>
      'Daha güçlü donanım ve uzun süreli kullanım için bütçenizin üst sınırını değerlendirir.';

  @override
  String get quizHighlightHighVramGpu =>
      'Zorlu 3D oyunlar, render ve yoğun grafik işleri için yüksek bellekli ekran kartı.';

  @override
  String get quizHighlightCapableGpu =>
      'Akıcı modern oyunlar ve yaratıcı uygulamalar için uygun harici ekran kartı.';

  @override
  String get quizHighlightMultiCoreCpu =>
      'Yoğun çoklu görevleri sorunsuz yürütmek için çok çekirdekli işlemci.';

  @override
  String get quizHighlightLargeRam =>
      'Büyük projeler, kurgu ve aynı anda birçok program için yüksek bellek kapasitesi.';

  @override
  String get quizHighlightSolidRam =>
      'Rahat günlük çoklu görev ve oyun performansı için ideal bellek kapasitesi.';

  @override
  String get quizHighlightFastSsd =>
      'Hızlı sistem açılışı ve kısa yükleme süreleri için SSD depolama.';

  @override
  String get quizHighlightQuietCooling =>
      'Günlük kullanımda daha sessiz çalışma için düşük gürültülü soğutma.';

  @override
  String get quizHighlightHighResMonitor =>
      'Keskin metinler, yüksek detay ve geniş çalışma alanı için yüksek çözünürlüklü monitör.';

  @override
  String get quizHighlightHighRefreshMonitor =>
      'Akıcı hareket ve tepkisel oyun deneyimi için yüksek yenileme hızlı monitör.';

  @override
  String get quizHighlightRgbAesthetics =>
      'Modern ve özelleştirilebilir görünüm için aydınlatma destekli bileşenler.';

  @override
  String get adminQuizKeyNotice =>
      'Not: Temel quiz soruları ve cevapları, sistem oluşturma mantığına ve uygulama çevirilerine bağlı sabit veritabanı anahtarları kullanır. Backend ve çeviri dosyaları birlikte güncellenmedikçe temel anahtarları yeniden adlandırmayın.';

  @override
  String adminQuizKeyLabel(Object key) {
    return 'Anahtar: $key';
  }

  @override
  String get quizHighlightLowestCostOption =>
      'Bütçenizdeki en ekonomik seçenek; aksesuar veya tasarruf için ekstra pay bırakır.';

  @override
  String get quizHighlightStrongestGraphics =>
      'Daha yüksek görsel kalite için 3 seçenek arasındaki en güçlü ekran kartını içerir.';

  @override
  String get quizHighlightStrongestProcessor =>
      'Zorlu görevler için 3 seçenek arasındaki en güçlü işlemciyi içerir.';

  @override
  String get quizHighlightBestDisplayOption =>
      'Önerilen 3 sistem arasında en keskin veya en akıcı monitöre sahiptir.';

  @override
  String get quizHighlightNvmeStorage =>
      'Neredeyse anında sistem açılışı ve hızlı dosya yükleme için ultra hızlı NVMe depolama.';

  @override
  String get quizHighlightLargeStorage =>
      'Büyük oyunlar, videolar ve proje dosyaları için geniş depolama alanı (2 TB+).';

  @override
  String get quizHighlightDdr5Platform =>
      'Daha hızlı bellek ve kolay yükseltme için modern DDR5 platformu.';

  @override
  String get quizHighlightWifiReady =>
      'Dahili Wi-Fi destekli anakart sayesinde kablosuz ağa hemen bağlanabilirsiniz.';

  @override
  String get quizHighlightUpgradeHeadroom =>
      'Ek bellek yuvaları ve güç kaynağı kapasitesi gelecekteki yükseltmeleri kolaylaştırır.';

  @override
  String get quizHighlightLiquidCooling =>
      'Uzun ve yoğun kullanımlarda sıcaklıkları dengede tutan sıvı işlemci soğutucu.';

  @override
  String get quizHighlightHighEfficiencyPsu =>
      'Daha az ısı ve daha düşük enerji kaybı için yüksek verimli güç kaynağı.';

  @override
  String get quizHighlightWideIpsOledDisplay =>
      'Doğru renkler ve rahat izleme deneyimi için geniş 27\"+ IPS veya OLED monitör.';

  @override
  String get help => 'Yardım';

  @override
  String get userManual => 'Kullanım kılavuzu';

  @override
  String get learnMore => 'Daha Fazla Bilgi';
}
