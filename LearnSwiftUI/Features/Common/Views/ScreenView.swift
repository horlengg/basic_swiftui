//import SwiftUI
//
//struct UserView: View {
//    @State private var showToast = false
//    @State private var isExpanded = false
//
//    var body: some View {
//        ZStack {
//            VStack(spacing: 16) {
//                
//                APDButtonUI(
//                    label: "Update",
//                    backgroundColor: Color.cyan,
//                    action: {
//                        updateUserClick()
//                    }
//                )
//                
//                APDButtonUI(
//                    label: "Create",
//                    backgroundColor: Color.orange,
//                    action: {
//                        createUserClick()
//                    }
//                )
//                
//                APDButtonUI(
//                    label: "Show Toast",
//                    backgroundColor: Color.green,
//                    textColor: Color.white,
//                    action: {
//                        withAnimation { showToast = true }
//                        autoHideToast()
//                    }
//                )
//                
//                Button("Tap Me") {
//                    isExpanded.toggle()
//                }
//                    .frame(width: isExpanded ? 200 : 100, height: 50)
//                    .padding(.vertical,2)
//                    .background(Color.blue)
//                    .foregroundColor(.white)
//                    .cornerRadius(20)
//                    .animation(.easeInOut(duration: 0.3), value: isExpanded)
//            }
//            .padding()
//
//            // overlay toast at the bottom
//            if showToast {
//                VStack {
//                    Spacer()
//                    Toast(message: "This is a toast 🚀")
//                        .transition(.move(edge: .bottom).combined(with: .opacity))
//                        .padding(.bottom, 40)
//                }
//                .zIndex(1)
//            }
//        }
//        
//        .animation(.easeInOut, value: showToast)
//    }
//
//    func updateUserClick() {
//        print("updateUserClick()")
//        withAnimation { showToast = true }
//        autoHideToast()
//    }
//
//    func createUserClick() {
//        print("createUserClick()")
//    }
//
//    private func autoHideToast() {
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            withAnimation { showToast = false }
//        }
//    }
//}
//
//struct Toast: View {
//    var message: String
//
//    var body: some View {
//        Text(message)
//            .font(.body)
//            .padding(.horizontal, 16)
//            .padding(.vertical, 10)
//            .background(Color.black.opacity(0.8))
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .shadow(radius: 5)
//    }
//}
