import Foundation

final class MainHomeViewModel: ObservableObject {
    
    @Published var showingSettings = false
    
    private let subscriptionService: SubscriptionService
    
    init(subscriptionService: SubscriptionService = .shared) {
        self.subscriptionService = subscriptionService
    }
    
    var isSubscribed: Bool {
        subscriptionService.isSubscribed
    }
    
    func openSettings() {
        showingSettings = true
    }
    
    func closeSettings() {
        showingSettings = false
    }
    
}
