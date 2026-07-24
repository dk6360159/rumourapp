import 'package:rumour/core/utilities/navigation/utils.dart' ;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Widget;
class RouteEntry{
  final String path;
  final Widget Function(ValueKey<String>?key,RouteData routeData) builder;

  RouteEntry({required this.builder,required this.path});


}

class RoutePath{
  final String path;
  final Object? extra;
  RoutePath({required this.path,this.extra});
}

class RouteData{

  final Uri uri;
  final String routePattern;
  final Object? extra;

  RouteData({required this.uri,required this.routePattern, this.extra});

  String get pathWithParams => uri.toString();

  Map<String,String> get queryParameters => uri.queryParameters;

  Map<String,String> get pathParameters{
    final params= <String,String> {};
    final pathSegments = uri.pathSegments;
    final patternSegments= getSegments(routePattern);

    if(patternSegments.length!=patternSegments.length){
      return params;
    }

for (var i=0;i<patternSegments.length;i++){
  if(patternSegments[i].startsWith(':')){
    final paramName=patternSegments[i].substring(1);
    params[paramName]=pathSegments[i];
  }

}

return params;
  }

    @override
  String toString() {
    return 'RouteData(uri: $uri, routePattern: $routePattern, queryParameters: $queryParameters, pathParameters: $pathParameters, extra: $extra)';
  }


 @override 
 bool operator == (Object other){
  return other is RouteData && uri==other.uri && routePattern==other.routePattern && extra==other.extra;
 }

 @override
 int get hashCode => uri.hashCode;




}
