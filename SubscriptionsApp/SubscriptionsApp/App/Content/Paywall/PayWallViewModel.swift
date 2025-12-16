import Foundation

final class PaywallViewModel: ObservableObject {
    
    @Published var selectedPlan: SubscriptionPlan = .yearly
    @Published var isProcessing = false
    
    let onSubscribe: () -> Void
    
    init(onSubscribe: @escaping () -> Void) {
        self.onSubscribe = onSubscribe
    }
    
    func selectPlan(_ plan: SubscriptionPlan) {
        selectedPlan = plan
    }
    
    func subscribe() {
        isProcessing = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            self?.isProcessing = false
            self?.onSubscribe()
        }
    }
    
}
