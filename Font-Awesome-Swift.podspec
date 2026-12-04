Pod::Spec.new do |s|
  s.name = 'Font-Awesome-Swift'
  s.version = '2.0.0'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.summary = 'Font Awesome 7 icons for UIKit and SwiftUI, in Swift 6.'
  s.description = <<-DESC
    Font Awesome 7 Free (solid, regular and brands) for iOS, tvOS, visionOS and macOS.
    Type-safe icon enums generated from the Font Awesome metadata, SwiftUI views and modifiers,
    and the UIKit extensions from 1.x. The fonts are SIL OFL 1.1, the icons CC BY 4.0.
  DESC
  s.homepage = 'https://github.com/Vaberer/Font-Awesome-Swift'
  s.authors = { 'Patrik Vaberer' => 'patrik.vaberer@gmail.com' }
  s.source = { :git => 'https://github.com/Vaberer/Font-Awesome-Swift.git', :tag => s.version.to_s }

  s.swift_versions = ['6.0']
  s.ios.deployment_target = '15.0'
  s.tvos.deployment_target = '15.0'
  s.osx.deployment_target = '12.0'
  s.visionos.deployment_target = '1.0'

  s.source_files = 'Sources/FontAwesomeSwift/**/*.swift'
  s.resource_bundles = {
    'FontAwesomeSwift' => [
      'Sources/FontAwesomeSwift/Resources/*.otf',
      'Sources/FontAwesomeSwift/Resources/LICENSE-FontAwesome.txt',
    ]
  }
  s.frameworks = 'CoreText', 'CoreGraphics'
  s.ios.frameworks = 'UIKit'
  s.osx.frameworks = 'AppKit'
  s.tvos.frameworks = 'UIKit'
  s.visionos.frameworks = 'UIKit'
end
