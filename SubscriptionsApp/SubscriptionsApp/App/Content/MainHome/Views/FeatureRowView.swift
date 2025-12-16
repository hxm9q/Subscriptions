import SwiftUI

struct FeatureRowView: View {
    
    let icon: String
    let title: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 40)
            
            Text(title)
                .font(.body)
            
            Spacer()
        }
    }
    
}
