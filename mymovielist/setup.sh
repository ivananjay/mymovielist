#!/usr/bin/env bash
# Menyiapkan folder android/, permission CAMERA, dan minSdk 21.
# Jalankan SEKALI dari root project: bash setup.sh
set -e

mkdir -p .tmp_backup
cp -r lib test pubspec.yaml .tmp_backup/
flutter create --project-name mymovielist --org id.ac.telkomuniversity --platforms android .
rm -rf lib test pubspec.yaml
cp -r .tmp_backup/lib .tmp_backup/test .tmp_backup/pubspec.yaml .
rm -rf .tmp_backup
rm -f test/widget_test.dart

MANIFEST=android/app/src/main/AndroidManifest.xml
if ! grep -q "android.permission.CAMERA" "$MANIFEST"; then
  sed -i '0,/<manifest[^>]*>/s//&\n    <uses-permission android:name="android.permission.CAMERA" \/>/' "$MANIFEST"
fi

for f in android/app/build.gradle.kts android/app/build.gradle; do
  if [ -f "$f" ]; then
    sed -i 's/minSdk = flutter.minSdkVersion/minSdk = 21/; s/minSdkVersion flutter.minSdkVersion/minSdkVersion 21/' "$f"
  fi
done

flutter pub get
dart format .
echo "Selesai. Jalankan: flutter analyze && flutter test && flutter run"
