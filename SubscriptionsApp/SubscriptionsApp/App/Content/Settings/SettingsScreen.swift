import SwiftUI

struct SettingsScreen: View {
    
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: SettingsViewModel
    @EnvironmentObject var rootViewModel: RootViewModel
    
    var body: some View {
        NavigationView {
            List {
                Section("Подписка") {
                    HStack {
                        Text("Статус")
                        Spacer()
                        Text(viewModel.subscriptionStatus)
                            .foregroundColor(.green)
                    }
                    
                }
                
                Section {
                    Button("Отменить подписку") {
                        viewModel.cancelSubscription()
                    }
                    .foregroundColor(.red)
                }
            }
            .navigationTitle("Настройки")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Готово") {
                        dismiss()
                    }
                }
            }
            .alert("Отменить подписку?", isPresented: $viewModel.showingAlert) {
                Button("Отмена", role: .cancel) { }
                Button("Подтвердить", role: .destructive) {
                    rootViewModel.cancelSubscription()
                    dismiss()
                }
            } message: {
                Text("Вы уверены, что хотите отменить подписку?")
            }
        }
    }
    
}
