import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../core/constants/credential.dart';

class SubscriptionProvider extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;

  Offering? _currentOffering;
  Offering? get currentOffering => _currentOffering;

  bool _isSubscribed = false;
  bool get isSubscribed => _isSubscribed;

  String _activeProductId = '';
  String get activeProductId => _activeProductId;

  bool _restoreLoading = false;
  bool get restoreLoading => _restoreLoading;

  String _userMessage = '';
  String get userMessage => _userMessage;

  bool _hasError = false;
  bool get hasError => _hasError;

  Future<void> fetchOfferings() async {
    _loading = true;
    _hasError = false;
    _userMessage = '';
    notifyListeners();

    try {
      final offerings = await Purchases.getOfferings();
      _currentOffering = offerings.current;
      if (_currentOffering == null && offerings.all.isNotEmpty) {
        _currentOffering = offerings.all.values.first;
      }
      _loading = false;
      notifyListeners();
    } on PurchasesError catch (e) {
      log('RevenueCat fetchOfferings error: ${e.code} - ${e.message}', name: 'RevenueCat');
      _loading = false;
      _hasError = true;
      _userMessage = 'Unable to load subscription plans';
      notifyListeners();
    } catch (e) {
      log('RevenueCat fetchOfferings unexpected error: $e', name: 'RevenueCat');
      _loading = false;
      _hasError = true;
      _userMessage = 'Something went wrong. Please try again.';
      notifyListeners();
    }
  }

  Future<bool> purchasePackage(Package package) async {
    _loading = true;
    _hasError = false;
    _userMessage = '';
    notifyListeners();

    try {
      final result = await Purchases.purchasePackage(package);
      final customerInfo = result.customerInfo;
      _updateSubscriptionStatus(customerInfo);
      _loading = false;
      if (_isSubscribed) {
        _userMessage = 'Subscription activated!';
      }
      notifyListeners();
      return _isSubscribed;
    } on PurchasesError catch (e) {
      log('RevenueCat purchase error: ${e.code} - ${e.message}', name: 'RevenueCat');
      _loading = false;
      if (e.code == PurchasesErrorCode.purchaseCancelledError.index) {
        _userMessage = '';
      } else if (e.code == PurchasesErrorCode.paymentPendingError.index) {
        _userMessage = 'Payment is processing. Please check back later.';
        _hasError = true;
      } else {
        _userMessage = 'Purchase failed. Please try again.';
        _hasError = true;
      }
      notifyListeners();
      return false;
    } catch (e) {
      log('RevenueCat purchase unexpected error: $e', name: 'RevenueCat');
      _loading = false;
      _hasError = true;
      _userMessage = 'Something went wrong. Please try again.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> restorePurchases() async {
    _restoreLoading = true;
    _hasError = false;
    _userMessage = '';
    notifyListeners();

    try {
      final customerInfo = await Purchases.restorePurchases();
      _updateSubscriptionStatus(customerInfo);
      _restoreLoading = false;
      if (_isSubscribed) {
        _userMessage = 'Purchases restored!';
      } else {
        _userMessage = 'No previous purchases found';
        _hasError = true;
      }
      notifyListeners();
      return _isSubscribed;
    } on PurchasesError catch (e) {
      log('RevenueCat restore error: ${e.code} - ${e.message}', name: 'RevenueCat');
      _restoreLoading = false;
      _hasError = true;
      _userMessage = 'Could not restore purchases';
      notifyListeners();
      return false;
    } catch (e) {
      log('RevenueCat restore unexpected error: $e', name: 'RevenueCat');
      _restoreLoading = false;
      _hasError = true;
      _userMessage = 'Something went wrong';
      notifyListeners();
      return false;
    }
  }

  Future<void> checkSubscriptionStatus() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      _updateSubscriptionStatus(customerInfo);
      notifyListeners();
    } catch (e) {
      log('RevenueCat checkStatus error: $e', name: 'RevenueCat');
      _isSubscribed = false;
      _activeProductId = '';
      notifyListeners();
    }
  }

  void _updateSubscriptionStatus(CustomerInfo customerInfo) {
    final activeEntitlement = customerInfo.entitlements.active[RevenueCatConfig.entitlementIdentifier];
    if (activeEntitlement != null) {
      _isSubscribed = true;
      _activeProductId = activeEntitlement.productIdentifier;
    } else {
      _isSubscribed = false;
      _activeProductId = '';
    }
  }

  void clearUserMessage() {
    _userMessage = '';
    _hasError = false;
  }
}
