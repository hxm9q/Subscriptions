import SwiftUI

struct RootView: View {
    
    @EnvironmentObject var viewModel: RootViewModel
    
    var body: some View {
        Group {
            switch viewModel.flow {
            case .onboarding:
                OnboardingScreen(viewModel: OnboardingViewModel { viewModel.moveToPaywall() })
            case .paywall:
                PaywallScreen(viewModel: PaywallViewModel { viewModel.completeSubscription() })
            case .main:
                MainHomeScreen(viewModel: MainHomeViewModel())
            }
        }
        .animation(.easeInOut, value: viewModel.flow)
    }
    
}
