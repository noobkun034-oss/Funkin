import Foundation
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif
import SpriteKit
import GameplayKit
import AVFoundation
import AVKit

public class Main {
  var gameWidth: Int = 1280
  var gameHeight: Int = 720
  var initialState: AnyClass = InitState.self
  var zoom: Float = -1
  var skipSplash: Boolean = true

  public static func main() {
    #if os(iOS)
    if let documentsDir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
        FileManager.default.changeCurrentDirectoryPath(documentsDir.path)
    }
    #endif
    CrashHandler.initialize()
    CrashHandler.queryStatus()
    #if canImport(UIKit)
    window?.rootViewController?.view.addSubview(Main())
    #elseif canImport(AppKit)
    window?.contentView?.addSubview(Main())
  }
  override init(frame: CGRect) {
      super.init(frame: frame)
      setup()
  }
    
  required init?(coder: NSCoder) {
      super.init(coder: coder)
      setup()
  }
  public func new()
}
