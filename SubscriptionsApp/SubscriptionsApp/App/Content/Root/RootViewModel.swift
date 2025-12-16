import Foundation

final class RootViewModel: ObservableObject {
    
    @Published var flow: AppFlow
    
    private let subscriptionService: SubscriptionService
    
    init(subscriptionService: SubscriptionService = .shared) {
        self.subscriptionService = subscriptionService
        self.flow = subscriptionService.isSubscribed ? .main : .onboarding
    }
    
    func moveToPaywall() {
        flow = .paywall
    }
    
    func completeSubscription() {
        subscriptionService.subscribe()
        flow = .main
    }
    
    func cancelSubscription() {
        subscriptionService.unsubscribe()
        flow = .onboarding
    }
    
}
