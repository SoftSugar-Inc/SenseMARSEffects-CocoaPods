Pod::Spec.new do |s|
  s.name = 'SenseMARSEffects'
  s.version = '9.10.1.1'
  s.summary = 'SenseMARS Effects OpenGL ES SDK for iOS.'
  s.homepage = 'https://github.com/SoftSugar-Inc/SenseMARSEffects-CocoaPods'
  s.author = 'SoftSugar'
  s.license = { :type => 'Commercial', :text => 'Use is subject to the SDK license agreement.' }
  s.source = { :git => "#{s.homepage}.git", :tag => s.version.to_s }
  s.ios.deployment_target = '9.0'
  s.cocoapods_version = '>= 1.11'
  # The upstream simulator archive contains only x86_64.
  simulator_archs = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
  s.pod_target_xcconfig = simulator_archs
  s.user_target_xcconfig = simulator_archs
  s.vendored_frameworks = 'st_mobile.xcframework'
  s.source_files = 'include/*.h'
  s.public_header_files = 'include/*.h'
  s.resources = 'ResourceExternal/*.zip'
  s.frameworks = 'Foundation', 'OpenGLES', 'Accelerate', 'CoreVideo', 'CoreMedia', 'AVFoundation', 'UIKit', 'Security', 'AudioToolbox', 'CFNetwork', 'CoreGraphics', 'ImageIO'
  s.weak_frameworks = 'CoreML'
  s.libraries = 'c++', 'z', 'resolv', 'sqlite3', 'icucore'
end
