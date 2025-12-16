import SwiftUI

@main
struct SubscriptionsAppApp: App {
    
    @StateObject private var rootViewModel = RootViewModel()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(rootViewModel)
        }
    }
    
}
