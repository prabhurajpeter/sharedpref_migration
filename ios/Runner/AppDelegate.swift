import UIKit
import Flutter

@UIApplicationMain
class AppDelegate: FlutterAppDelegate {
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        
        let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
        
        let migrationChannel = FlutterMethodChannel(
            name: "com.example.sharedpref/migrate_prefs",
            binaryMessenger: controller.binaryMessenger
        )
        
        migrationChannel.setMethodCallHandler { (call: FlutterMethodCall, result: FlutterResult) in
            
            switch call.method {
                
            case "getOldUserData":
                let defaults = UserDefaults.standard
                
                let name = defaults.string(forKey: "name")
                let age = defaults.string(forKey: "age")
                let email = defaults.string(forKey: "email")
                
                let map: [String: String?] = [
                    "name": name,
                    "age": age,
                    "email": email
                ]
                
                result(map)
                
            case "clearOldUserData":
                let defaults = UserDefaults.standard
                defaults.removeObject(forKey: "name")
                defaults.removeObject(forKey: "age")
                defaults.removeObject(forKey: "email")
                result(true)
                
            default:
                result(FlutterMethodNotImplemented)
            }
        }
        
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
