import 'package:rumour/core/utilities/navigation/route_data.dart';
import 'package:rumour/core/utilities/navigation/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
class AppRouteInformationParser extends RouteInformationParser<RouteData>{

final List<RouteEntry> routes;
 AppRouteInformationParser({required this.routes});

 @override

 Future<RouteData> parseRouteInformation(
  RouteInformation routeInformation
 ) async{
    final uri=routeInformation.uri;
    return SynchronousFuture(RouteData(uri: uri,routePattern:findMatchingRoutePattern(uri,routes)));
 }

 @override 
 RouteInformation? restoreRouteInformation(RouteData  configuration){
  if(configuration.pathWithParams.isNotEmpty){
    return RouteInformation(uri: configuration.uri);
  }
  return null;
 }



}