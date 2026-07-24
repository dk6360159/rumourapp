

// import 'dart:collection';

// import 'package:rumour/core/base_service/base_service.dart';
// import 'package:rumour/core/utilities/navigation/route_data.dart';
// import 'package:flutter/widgets.dart';

// final class RouterService extends BaseService{

// RouterService({required this.supportedRoutes}):super(serviceMode: ServiceMode.appOnly){
//   _navigationStack.value=[]
// }
// final List<RouteEntry> supportedRoutes;
// final GlobalKey<NavigatorState> navigatorKey=GlobalKey<NavigatorState>();

// final ValueNotifier<List<RouteData>> _navigationStack=ValueNotifier<List<RouteData>>([]);

// RoutePath? _pendingLaunchRoute;
// Future<void> _logoutFlow;

// bool debugLoggingEnabled=false;







//   @override
//   Future<void> onCleanup() {
//     _navigationStack.value=[]
    
//   }

//   @override
//   Future<void> onCloseup() {

//   }

//   @override
//   Future<void> onInit() {


//   }

//   ValueNotifier<List<RouteData>> get navigationStack => _navigationStack;

//   UnmodifiableListView<RouteData> get navigationStackView => UnmodifiableListView(_navigationStack.value);
  
//   RouteData get current=> _navigationStack.value.last;

//   RouteData? get previous=> _navigationStack.value.length>1?_navigationStack.value[_navigationStack.value.length-2]:null;

//   RouteData get root=>_navigationStack.value.first;

//   bool get canPopUI=> navigatorKey.currentState?.canPop()??false;
//  void popUI(){
//   if(canPopUI) navigatorKey.currentState?.pop();
//  }


//  // Navigation Helpers

//  void goTo(RoutePath path){
  
//  }

  
  
//   }