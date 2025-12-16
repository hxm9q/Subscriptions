import SwiftUI

struct MainHomeScreen: View {
    
    @ObservedObject var viewModel: MainHomeViewModel
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Spacer()
                
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.green)
                
                Text("Добро пожаловать!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("У вас активна премиум подписка")
                    .font(.body)
                    .foregroundColor(.gray)
                
                VStack(spacing: 16) {
                    FeatureRowView(icon: "star.fill", title: "Все функции разблокированы")
                    FeatureRowView(icon: "bell.fill", title: "Без рекламы")
                    FeatureRowView(icon: "cloud.fill", title: "Безлимитное хранилище")
                    FeatureRowView(icon: "lock.fill", title: "Приоритетная поддержка")
                }
                .padding(.horizontal, 24)
                .padding(.top, 32)
                
                Spacer()
                
                Button(action: {
                    viewModel.openSettings()
                }) {
                    Text("Управление подпиской")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(12)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
            .navigationTitle("Главная")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $viewModel.showingSettings) {
                SettingsScreen(viewModel: SettingsViewModel())
            }
        }
    }
    
}
