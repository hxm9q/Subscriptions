import SwiftUI

struct PaywallScreen: View {
    
    @ObservedObject var viewModel: PaywallViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            VStack(spacing: 16) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.yellow)
                
                Text("Премиум Подписка")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Получите полный доступ ко всем функциям")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            
            Spacer()
            
            VStack(spacing: 12) {
                SubscriptionPlanCardView(
                    plan: .yearly,
                    isSelected: viewModel.selectedPlan == .yearly,
                    onTap: { viewModel.selectedPlan = .yearly }
                )
                
                SubscriptionPlanCardView(
                    plan: .monthly,
                    isSelected: viewModel.selectedPlan == .monthly,
                    onTap: { viewModel.selectedPlan = .monthly }
                )
            }
            .padding(.horizontal, 24)
            
            Button(action: {
                viewModel.subscribe()
            }) {
                Group {
                    if viewModel.isProcessing {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("Оформить подписку")
                    }
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .cornerRadius(12)
            }
            .disabled(viewModel.isProcessing)
            .padding(.horizontal, 24)
            .padding(.top, 16)
            
            Text("Отменить можно в любое время")
                .font(.caption)
                .foregroundColor(.gray)
                .padding(.top, 8)
            
            Spacer()
        }
        .padding(.vertical, 24)
    }
    
}
