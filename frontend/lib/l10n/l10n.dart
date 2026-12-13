/// Localization helpers shared by the whole application.
///
/// The translations themselves live in `intl_*.arb` (texts missing in Turkish
/// fall back to English); this file
/// only offers convenient access to them:
/// - `context.l10n` for widgets (rebuilds when the language changes),
/// - [currentL10n] for code without a [BuildContext] (providers, validators),
/// - [LocalizedValues.label] to display identifiers used by the backend.
library;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Intl;

import 'app_localization.dart';

AppLocalizations _current = lookupAppLocalizations(const Locale('en'));

/// Translations for the active language, for code without a [BuildContext].
AppLocalizations get currentL10n => _current;

/// Keeps [currentL10n] and date formatting in sync with the selected language.
void setCurrentLocale(Locale locale) {
  _current = lookupAppLocalizations(locale);
  Intl.defaultLocale = locale.languageCode;
}

extension LocalizedContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

/// Translates a message produced by the backend or by a provider.
/// Unknown messages are returned unchanged.
String localizeMessage(Object message) =>
    currentL10n.knownMessage(message.toString()) ?? message.toString();

extension LocalizedValues on AppLocalizations {
  /// Returns the display text for an identifier that has to stay in English
  /// internally: component types, statuses, forum topics, specification names
  /// and filter fields. Case, spaces and punctuation are ignored, so `CASE_FAN`
  /// and `Case Fan` are equivalent. Unknown values are returned unchanged.
  String label(String value) {
    switch (value.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '')) {
      case 'inch':
        return unitInch;
      case 'year':
        return unitYear;
      case 'series':
        return series;
      case 'socket':
        return socket;
      case 'chipset':
      case 'chipsettype':
        return chipset;
      case 'formfactor':
        return formFactor;
      case 'memorytype':
      case 'videomemorytype':
        return memoryType;
      case 'ramtype':
        return ramType;
      case 'capacity':
        return capacity;
      case 'speed':
        return speed;
      case 'tdp':
      case 'thermaldesignpower':
        return tdp;
      case 'length':
        return length;
      case 'dimensionsheight':
      case 'height':
        return height;
      case 'baseclock':
      case 'corebaseclockspeed':
        return baseClock;
      case 'boostclock':
      case 'coreboostclockspeed':
        return boostClock;
      case 'corecount':
        return coreCount;
      case 'threads':
      case 'threadsamount':
        return threads;
      case 'videomemoryamount':
      case 'vram':
        return vram;
      case 'microarchitecture':
        return microarchitecture;
      case 'corefamily':
        return coreFamily;
      case 'coretotal':
      case 'totalcores':
        return totalCores;
      case 'pcores':
        return pCores;
      case 'ecores':
        return eCores;
      case 'l1':
      case 'l1cache':
        return l1Cache;
      case 'l2':
      case 'l2cache':
        return l2Cache;
      case 'l3':
      case 'l3cache':
        return l3Cache;
      case 'l4':
      case 'l4cache':
        return l4Cache;
      case 'lithography':
        return lithography;
      case 'packaging':
      case 'packagingtype':
        return packaging;
      case 'includescooler':
        return includesCooler;
      case 'smtsupport':
      case 'supportssimultaneousmultithreading':
        return smtSupport;
      case 'eccsupport':
      case 'haseccsupport':
      case 'supportsecc':
        return eccSupport;
      case 'integratedgraphics':
        return integratedGraphics;
      case 'effectivememoryclockspeed':
      case 'memoryclock':
        return memoryClock;
      case 'memorybuswidth':
        return memoryBusWidth;
      case 'caseexpansionslotwidth':
      case 'slotwidth':
        return slotWidth;
      case 'totalslotamount':
      case 'totalslots':
        return totalSlots;
      case 'coolingtype':
        return coolingType;
      case 'framesync':
        return frameSync;
      case 'ramslots':
      case 'ramslotsamount':
        return ramSlots;
      case 'maxram':
      case 'maxramamount':
        return maxRam;
      case 'cpufanheaderamount':
      case 'cpufanheaders':
        return cpuFanHeaders;
      case 'casefanheaderamount':
      case 'casefanheaders':
        return caseFanHeaders;
      case 'pumpheaderamount':
      case 'pumpheaders':
        return pumpHeaders;
      case 'argb5vheaderamount':
      case 'argb5vheaders':
        return argb5vHeaders;
      case 'rgb12vheaderamount':
      case 'rgb12vheaders':
        return rgb12vHeaders;
      case 'audiochipset':
        return audioChipset;
      case 'maxaudiochannels':
        return maxAudioChannels;
      case 'hasraidsupport':
      case 'raidsupport':
        return raidSupport;
      case 'biosflashback':
      case 'hasflashback':
        return biosFlashback;
      case 'clearcmos':
      case 'hascmos':
        return clearCmos;
      case 'caslatency':
        return casLatency;
      case 'timings':
        return timings;
      case 'modules':
        return modules;
      case 'modulecapacity':
        return moduleCapacity;
      case 'ecc':
        return ecc;
      case 'registered':
        return registered;
      case 'haveheatspreader':
      case 'heatspreader':
        return heatSpreader;
      case 'havergb':
      case 'rgb':
        return rgb;
      case 'voltage':
        return voltage;
      case 'interface':
        return interface;
      case 'hasnvme':
      case 'nvme':
        return nvme;
      case 'wattage':
        return wattage;
      case 'efficiency':
        return efficiency;
      case 'modularity':
      case 'modularitytype':
        return modularity;
      case 'fanless':
        return fanless;
      case 'radiatorsize':
        return radiatorSize;
      case 'fansize':
        return fanSize;
      case 'fanquantity':
        return fanQuantity;
      case 'minfanrotationspeed':
      case 'minfanspeed':
        return minFanSpeed;
      case 'maxfanrotationspeed':
      case 'maxfanspeed':
        return maxFanSpeed;
      case 'minnoise':
      case 'minnoiselevel':
        return minNoise;
      case 'maxnoise':
      case 'maxnoiselevel':
        return maxNoise;
      case 'canoperatefanless':
      case 'fanlessoperation':
        return fanlessOperation;
      case 'size':
        return size;
      case 'quantity':
        return quantity;
      case 'minairflow':
        return minAirflow;
      case 'maxairflow':
        return maxAirflow;
      case 'pulsewidthmodulation':
      case 'pwm':
        return pwm;
      case 'ledtype':
        return ledType;
      case 'connector':
        return connector;
      case 'controller':
        return controller;
      case 'staticpressure':
      case 'staticpressureamount':
        return staticPressure;
      case 'flowdirection':
        return flowDirection;
      case 'powersupplyshrouded':
        return powerSupplyShrouded;
      case 'includedpsu':
      case 'powersupplyamount':
        return includedPsu;
      case 'hastransparentsidepanel':
      case 'transparentsidepanel':
        return transparentSidePanel;
      case 'sidepaneltype':
        return sidePanelType;
      case 'maxgpulength':
      case 'maxvideocardlength':
        return maxGpuLength;
      case 'maxcpucoolerheight':
        return maxCpuCoolerHeight;
      case 'screensize':
        return screenSize;
      case 'resolution':
        return resolution;
      case 'maxrefreshrate':
      case 'refreshrate':
        return refreshRate;
      case 'paneltype':
        return panelType;
      case 'responsetime':
        return responseTime;
      case 'viewingangle':
        return viewingAngle;
      case 'aspectratio':
        return aspectRatio;
      case 'maxbrightness':
        return maxBrightness;
      case 'hdr':
      case 'highdynamicrangetype':
        return hdr;
      case 'adaptivesync':
      case 'adaptivesynctype':
        return adaptiveSync;
      case 'sata6gbs':
        return sata6Gbs;
      case 'sata3gbs':
        return sata3Gbs;
      case 'u2portamount':
      case 'u2ports':
        return u2Ports;
      case 'wifi':
        return wifi;
      case 'watercooled':
        return waterCooled;
      case 'aircooled':
        return airCooled;
      case 'type':
        return type;
      case 'price':
        return price;
      case 'releasedate':
        return releaseDate;
      case 'manufacturer':
        return manufacturer;
      case 'vendors':
        return vendors;
      case 'name':
        return name;
      case 'cores':
        return cores2;
      case 'coresthreads':
        return coresThreads;
      case 'baseboost':
        return baseBoost;
      case 'microarch':
        return microarch;
      case 'arch':
        return arch;
      case 'graphics':
        return graphics;
      case 'product':
        return product;
      case 'maxgpu':
        return maxGpu;
      case 'maxcooler':
        return maxCooler;
      case 'radiator':
        return radiator;
      case 'fanqty':
        return fanQty;
      case 'airflow':
        return airflow;
      case 'noise':
        return noise;
      case 'led':
        return led;
      case 'refresh':
        return refresh;
      case 'panel':
        return panel;
      case 'sync':
        return sync;
      case 'rating':
        return rating;
      case 'details':
        return details;
      case 'generalinformation':
        return generalInformation;
      case 'performance':
        return performance;
      case 'connectivity':
        return connectivity;
      case 'headersconnectors':
        return headersConnectors;
      case 'features':
        return features;
      case 'dimensions':
        return dimensions;
      case 'display':
        return display;
      case 'compatibility':
        return compatibilitySection;
      case 'general':
        return general;
      case 'cpuspecifications':
        return cpuSpecifications;
      case 'gpuspecifications':
        return gpuSpecifications;
      case 'memoryspecifications':
        return memorySpecifications;
      case 'storagespecifications':
        return storageSpecifications;
      case 'powersupplyspecifications':
        return powerSupplySpecifications;
      case 'coolerspecifications':
        return coolerSpecifications;
      case 'casefanspecifications':
        return caseFanSpecifications;
      case 'motherboardspecifications':
        return motherboardSpecifications;
      case 'monitorspecifications':
        return monitorSpecifications;
      case 'casespecifications':
        return caseSpecifications;
      case 'sockettype':
        return socketType;
      case 'performanceamount':
      case 'performancecores':
        return performanceCores;
      case 'efficiencyamount':
      case 'efficiencycores':
        return efficiencyCores;
      case 'totalthreads':
        return totalThreads;
      case 'baseclockpcore':
      case 'baseclockpcores':
      case 'baseperformancespeed':
        return baseClockPCores;
      case 'boostclockpcore':
      case 'boostclockpcores':
      case 'boostperformancespeed':
        return boostClockPCores;
      case 'baseclockecore':
      case 'baseclockecores':
      case 'baseefficiencyspeed':
        return baseClockECores;
      case 'boostclockecore':
      case 'boostclockecores':
      case 'boostefficiencyspeed':
        return boostClockECores;
      case 'sata6gbsamount':
      case 'sata6gbsports':
        return sata6GbSPorts;
      case 'sata3gbsamount':
      case 'sata3gbsports':
        return sata3GbSPorts;
      case 'wirelessnetworkingstandard':
      case 'wirelessstandard':
        return wirelessStandard;
      case 'mainpowerconnector':
      case 'mainpowertype':
        return mainPowerConnector;
      case 'cpuoptionalfanheaderamount':
      case 'optionalcpufanheaders':
        return optionalCpuFanHeaders;
      case 'temperaturesensorheaderamount':
      case 'temperaturesensorheaders':
        return temperatureSensorHeaders;
      case 'thunderboltheaderamount':
      case 'thunderboltheaders':
        return thunderboltHeaders;
      case 'comportheaderamount':
      case 'comportheaders':
        return comPortHeaders;
      case 'haspowerbuttonheader':
      case 'powerbuttonheader':
        return powerButtonHeader;
      case 'hasresetbuttonheader':
      case 'resetbuttonheader':
        return resetButtonHeader;
      case 'haspowerledheader':
      case 'powerledheader':
        return powerLedHeader;
      case 'hashddledheader':
      case 'hddledheader':
        return hddLedHeader;
      case 'totalcapacity':
        return totalCapacity;
      case 'modulequantity':
        return moduleQuantity;
      case 'registeredtype':
        return registeredType;
      case 'poweroutput':
        return powerOutput;
      case 'efficiencyrating':
        return efficiencyRating;
      case 'fanlessmode':
      case 'isfanless':
        return fanlessMode;
      case 'rearconnectingmbsupport':
      case 'rearconnectorsupport':
      case 'supportsrearconnectingmotherboard':
        return rearConnectingMbSupport;
      case '35bays':
      case '35internalbays':
      case 'internal35bayamount':
      case 'internal35bays':
        return internal35Bays;
      case '25bays':
      case '25internalbays':
      case 'internal25bayamount':
      case 'internal25bays':
        return internal25Bays;
      case '35externalbays':
      case 'external35bayamount':
      case 'external35bays':
        return external35Bays;
      case '525bays':
      case '525externalbays':
      case 'external525bayamount':
      case 'external525bays':
        return external525Bays;
      case 'expansionslotamount':
      case 'expansionslots':
        return expansionSlots;
      case 'dimensionswidth':
      case 'width':
        return width;
      case 'depth':
      case 'dimensionsdepth':
        return depth;
      case 'volume':
        return volume;
      case 'weight':
        return weight;
      case 'maxcoolerheight':
        return maxCoolerHeight;
      case 'connectortype':
        return connectorType;
      case 'controllertype':
        return controllerType;
      case 'psushrouded':
        return psuShrouded;
      case 'psuincluded':
        return psuIncluded;
      case 'drivetype':
        return driveType;
      case 'horizontalresolution':
        return horizontalResolution;
      case 'verticalresolution':
        return verticalResolution;
      case 'iswatercooled':
      case 'watercooling':
        return waterCooling;
      case 'cpu':
        return cpu;
      case 'gpu':
      case 'gpuvideocard':
        return gpu;
      case 'motherboard':
        return motherboard;
      case 'memory':
        return memory;
      case 'memoryram':
        return memoryRam;
      case 'ram':
        return ram;
      case 'storage':
        return storage;
      case 'powersupply':
        return powerSupply;
      case 'psu':
        return psu;
      case 'cooler':
        return cooler;
      case 'cpucooler':
        return cpuCooler;
      case 'case':
      case 'pccase':
        return pcCase;
      case 'casefan':
        return caseFan;
      case 'monitor':
        return monitor;
      case 'all':
        return all;
      case 'draft':
        return draft;
      case 'active':
        return active;
      case 'inactive':
        return inactive;
      case 'banned':
        return banned;
      case 'newest':
        return newest;
      case 'oldest':
        return oldest;
      case 'troubleshooting':
        return troubleshooting;
      case 'buildadvice':
        return buildAdvice;
      case 'showoffyourbuild':
        return showOffBuild;
      case 'generaldiscussion':
        return generalDiscussion;
      case 'gaming':
        return gaming;
      case 'hardware':
        return hardware;
      case 'software':
        return software;
      case 'female':
        return female;
      case 'male':
        return male;
      case 'other':
        return other;
      case 'prefernottosay':
        return preferNotToSay;
      case 'suggestion':
        return suggestion;
      case 'bugreport':
        return bugReport;
      case 'published':
        return statusPublished;
      case 'official':
        return statusOfficial;
      case 'generated':
        return statusGenerated;
      default:
        return value;
    }
  }

  /// Returns the translation of a known backend/provider message, or null.
  String? knownMessage(String message) {
    final text = message.replaceFirst(RegExp(r'^(Exception: )+'), '').trim();
    switch (text.toLowerCase()) {
      case 'invalid or expired reset token. please request a new password reset link.':
        return resetTokenInvalid;
      case 'this reset link has expired. please request a new password reset link.':
        return resetLinkExpired;
      case 'an error occurred while resetting your password. please try again.':
        return resetPasswordError;
      case 'invalid or expired confirmation token. please request a new confirmation email.':
        return confirmationTokenInvalid;
      case 'this confirmation link has expired. please request a new confirmation email.':
        return confirmationLinkExpired;
      case 'you must be logged in to save a build.':
        return mustBeLoggedInToSaveBuild;
      case 'you must be logged in to post a comment':
        return mustBeLoggedInToComment;
      case 'comment text cannot be empty':
        return commentCannotBeEmpty;
      case 'user not logged in':
        return userNotLoggedIn;
      case 'account not verified':
        return accountNotVerified;
      case 'account banned.':
        return accountBanned;
      case 'login already in use':
        return loginAlreadyInUse;
      case 'email already in use':
        return emailAlreadyInUse;
      case 'old password incorrect!':
        return oldPasswordIncorrect;
      case 'user registered! please confirm via email.':
        return userRegisteredConfirmEmail;
      case 'password reset instructions sent!':
        return passwordResetInstructionsSent;
      case 'password changed successfully!':
        return passwordChangedSuccessfully;
      case 'new forum entry posted successfully!':
        return forumEntryPosted;
      case 'forum post updated successfully!':
        return forumPostUpdated;
      case 'comment posted successfully!':
        return commentPosted;
      case 'comment updated successfully!':
        return commentUpdated;
      case 'image allocation limit reached! you can only add up to 5 images.':
        return imageLimitReached;
      case 'message sent successfully!':
        return messageSentSuccessfully;
      case 'message updated successfully!':
        return messageUpdatedSuccessfully;
      case 'message deleted successfully!':
        return messageDeletedSuccessfully;
      default:
        return null;
    }
  }
}
