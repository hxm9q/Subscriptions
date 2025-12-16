import Foundation

final class OnboardingViewModel: ObservableObject {
    
    @Published var currentPage = 0
    
    let onComplete: () -> Void
    
    let pages: [OnboardingPage] = [
        OnboardingPage(
            imageName: "star.fill",
            title: "Добро пожаловать",
            description: "Откройте мир премиум возможностей с нашим приложением"
        ),
        OnboardingPage(
            imageName: "bolt.fill",
            title: "Быстро и удобно",
            description: "Получите доступ ко всем функциям без ограничений"
        ),
        OnboardingPage(
            imageName: "heart.fill",
            title: "Начните сейчас",
            description: "Выберите подходящий тариф и начните пользоваться"
        )
    ]
    
    init(onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
    }
    
    var buttonTitle: String {
        currentPage < pages.count - 1 ? "Продолжить" : "Начать"
    }
    
    var isLastPage: Bool {
        currentPage == pages.count - 1
    }
    
    func nextPage() {
        if currentPage < pages.count - 1 {
            currentPage += 1
        } else {
            onComplete()
        }
    }
    
}
