import Foundation

final class SubscriptionService {
    
    static let shared = SubscriptionService()
    
    private let storage = SubscriptionStorage.shared
    
    var isSubscribed: Bool {
        storage.isSubscribed
    }
    
    func subscribe() {
        storage.isSubscribed = true
    }
    
    func unsubscribe() {
        storage.isSubscribed = false
    }
    
}
