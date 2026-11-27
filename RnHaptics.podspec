require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "RnHaptics"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => min_ios_version_supported }
  s.source       = { :git => "https://github.com/JunKwon91/rn-haptics.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,m,mm,swift,cpp}"
  s.private_header_files = "ios/**/*.h"

  # Apple Core Haptics 프레임워크를 라이브러리에 연결합니다.
  # iOS의 CHHapticEngine 등 실제 구현을 링커가 찾도록 합니다.
  s.frameworks = 'CoreHaptics'
  
  install_modules_dependencies(s)
end
