runner:
	(dart run build_runner build -d)

watch:
	(dart run build_runner watch -d)

init:
	(rm -f .env.production .env.development .env.staging android/secrets.properties ios/Flutter/Debug.xcconfig ios/Flutter/Release.xcconfig; echo  "BASE_URL=url" >> .env.production;  echo  "BASE_URL=url" >> .env.development; echo  "BASE_URL=url" >> .env.staging; echo  '#include? "Pods/Target Support Files/Pods-Runner/Pods-Runner.debug.xcconfig"' >> ios/Flutter/Debug.xcconfig;echo '#include "Generated.xcconfig"' >> ios/Flutter/Debug.xcconfig; echo  "MAPS_API_KEY=[Google Maps API key]" >> ios/Flutter/Debug.xcconfig;echo  '#include? "Pods/Target Support Files/Pods-Runner/Pods-Runner.debug.xcconfig"' >> ios/Flutter/Release.xcconfig;echo '#include "Generated.xcconfig"' >> ios/Flutter/Release.xcconfig; echo  "MAPS_API_KEY=[Google Maps API key]" >> ios/Flutter/Release.xcconfig; echo  "MAPS_API_KEY=[Google Maps API key]" >> android/secrets.properties; flutter clean; flutter pub get; dart run build_runner build -d)

get:
	(flutter pub get)

fresh:
	(rm pubspec.lock; flutter clean; flutter pub get; dart run build_runner build -d)


apk:
	(flutter build apk --target lib/main_production.dart)

devApk:
	( flutter build apk --flavor production -t lib/main_develop.dart)

prodApk:
	( flutter build apk --flavor production -t lib/main_production.dart)

aab:
	( flutter build aab --flavor production -t lib/main_production.dart)