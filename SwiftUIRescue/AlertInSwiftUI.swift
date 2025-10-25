//
//  AlertInSwiftUI.swift
//  SwiftUIRescue
//
//  Created by Shahriar Islam Sazid on 10/25/25.
//

import SwiftUI

enum AlertType: String, CaseIterable {
    case success, warning, error, confirmation
}

struct AlertInSwiftUI: View {
    
    @State private var alertType: AlertType = .success
    
    @State private var alertMessage: Bool = false
    
    var body: some View {
        
        ZStack{
            
            LinearGradient(
                colors: [Color.green.opacity(0.6), Color.blue.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView{
                
                
                VStack(spacing: 8) {
                    Image(systemName: "bell.badge.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.black)
                    
                    Text("Alerts Demo")
                        .font(.title.bold())
                        .foregroundColor(.white)
                    
                    Text("Handle unlimited alerts with enum pattern")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 30)
                .padding(.bottom, 10)
                
                
                // Alert Buttons
                VStack(spacing: 15) {
                    AlertButton(
                        icon: "checkmark.circle.fill",
                        title: "Success Alert",
                        color: .green
                    ) {
                        alertType = .success
                        alertMessage = true
                    }
                    
                    AlertButton(
                        icon: "xmark.circle.fill",
                        title: "Error Alert",
                        color: .red
                    ) {
                        alertType = .error
                        alertMessage = true
                    }
                    
                    AlertButton(
                        icon: "exclamationmark.triangle.fill",
                        title: "Warning Alert",
                        color: .orange
                    ) {
                        alertType = .warning
                        alertMessage = true
                    }
                    
                    AlertButton(
                        icon: "questionmark.circle.fill",
                        title: "Confirmation Alert",
                        color: .blue
                    ) {
                        alertType = .confirmation
                        alertMessage = true
                    }
                }
                .padding(.horizontal)
            }
            
        }
        .alert(isPresented: $alertMessage){
            generateAlert(alert: alertType)
        }
        
        
    }
    
    func generateAlert(alert: AlertType) -> Alert{
        
        switch alert  {
            
        case .success:
            return Alert(
                title: Text("✅ Success"),
                message: Text("Your profile has been updated successfully!"),
                dismissButton: .default(Text("Great!"))
            )
        case .warning:
            return Alert(
                title: Text("❌ Error"),
                message: Text("Unable to connect to server. Please try again."),
                dismissButton: .default(Text("OK"))
            )
        case .error:
            return Alert(
                title: Text("⚠️ Warning"),
                message: Text("Your storage is almost full (90% used)."),
                dismissButton: .default(Text("Got it"))
            )
        case .confirmation:
            return Alert(
                title: Text("Save Changes?"),
                message: Text("Do you want to save your changes before leaving?"),
                primaryButton: .default(Text("Confirm")),
                secondaryButton: .cancel()
            )
      
            
        }
    }
}


#Preview {
    AlertInSwiftUI()
}


// MARK: - Custom Alert Button Component

struct AlertButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                Text(title)
                    .font(.headline)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .opacity(0.6)
            }
            .foregroundColor(.white)
            .padding()
            .background(
                LinearGradient(
                    colors: [color, color.opacity(0.8)],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(15)
            .shadow(color: color.opacity(0.3), radius: 8, y: 4)
        }
    }
}

