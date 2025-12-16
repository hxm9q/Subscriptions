import Foundation

final class SubscriptionStorage {
    
    static let shared = SubscriptionStorage()
    
    private let key = "isSubscribed"
    
    var isSubscribed: Bool {
        get { UserDefaults.standard.bool(forKey: key) }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
    
}
