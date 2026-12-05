#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint marmot_flutter.podspec` to validate before publishing.
#
require 'yaml'

Pod::Spec.new do |s|
  s.name             = 'marmot_flutter'
  pubspec            = YAML.load_file(File.join(__dir__, '..', 'pubspec.yaml'))
  s.version          = pubspec['version']
  s.summary          = 'End-to-end encrypted group messaging for Flutter (Marmot protocol, MLS over Nostr).'
  s.description      = pubspec['description']
  s.homepage         = pubspec['homepage']
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'codeswot' => 'https://github.com/codeswot' }
  s.module_name      = 'marmot_flutter'

  # This will ensure the source files in Classes/ are included in the native
  # builds of apps using this FFI plugin. Podspec does not support relative
  # paths, so Classes contains a forwarder C file that relatively imports
  # `../src/*` so that the C sources can be shared among all target platforms.
  s.source           = { :path => '.' }
  s.source_files = 'marmot_flutter/Sources/marmot_flutter/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '18.0'
  s.frameworks = 'Security', 'SystemConfiguration'
  s.resource_bundles = { 'marmot_flutter_privacy' => ['Resources/PrivacyInfo.xcprivacy'] }

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  s.script_phase = {
    :name => 'Build Rust library',
    # First argument is relative path to the `rust` folder, second is name of rust library
    :script => 'sh "$PODS_TARGET_SRCROOT/../cargokit/build_pod.sh" ../rust marmot_flutter',
    :execution_position => :before_compile,
    :input_files => ['${BUILT_PRODUCTS_DIR}/cargokit_phony'],
    # Let XCode know that the static library referenced in -force_load below is
    # created by this build step.
    :output_files => ["${PODS_CONFIGURATION_BUILD_DIR}/marmot_flutter/libmarmot_flutter.a"],
  }
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    # Flutter.framework does not contain a i386 slice.
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'OTHER_LDFLAGS' => '-force_load ${PODS_CONFIGURATION_BUILD_DIR}/marmot_flutter/libmarmot_flutter.a',
  }
end