import Foundation

final class SettingsViewModel: ObservableObject {
    
    @Published var showingAlert = false
    
    private let subscriptionService: SubscriptionService
    
    init(subscriptionService: SubscriptionService = .shared) {
        self.subscriptionService = subscriptionService
    }
    
    var subscriptionStatus: String {
        subscriptionService.isSubscribed ? "Активна" : "Неактивна"
    }
    
    func cancelSubscription() {
        showingAlert = true
    }
    
}
