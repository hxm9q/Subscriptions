import Foundation

enum SubscriptionPlan {
    
    case monthly
    case yearly
    
    var title: String {
        switch self {
        case .monthly: return "Месячная подписка"
        case .yearly: return "Годовая подписка"
        }
    }
    
    var price: String {
        switch self {
        case .monthly: return "499 ₽/месяц"
        case .yearly: return "3990 ₽/год"
        }
    }
    
    var savings: String? {
        switch self {
        case .monthly: return nil
        case .yearly: return "Экономия 33%"
        }
    }
    
}
