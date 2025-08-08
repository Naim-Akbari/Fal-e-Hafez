import SwiftUI

struct ContentView: View {
    @StateObject private var omenViewModel = OmenViewModel()
    @State private var showingOmenView = false
    @State private var isButtonPressed = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Background Image
                Image("background-wood-grain")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea(.all)
                    .accessibilityHidden(true)
                
                // Dark overlay for better text readability
                Color.black.opacity(0.3)
                    .ignoresSafeArea(.all)
                    .accessibilityHidden(true)
                
                // Main Content
                VStack(spacing: adaptiveSpacing(for: geometry)) {
                    // Top spacing
                    Spacer(minLength: geometry.safeAreaInsets.top + 20)
                    
                    // Title
                    Text("فال حافظ")
                        .persianTitle(size: adaptiveTitleSize(for: geometry))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.white, .yellow.opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: .black.opacity(0.5), radius: 2, x: 1, y: 1)
                        .accessibilityLabel("فال حافظ - عنوان برنامه")
                        .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    // Instructions
                    VStack(spacing: 16) {
                        Text("لطفاً نیت کنید و برای گرفتن فال")
                            .persianBody(size: adaptiveBodySize(for: geometry))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.7), radius: 1, x: 0, y: 1)
                        
                        Text("دکمه زیر را فشار دهید")
                            .persianBody(size: adaptiveBodySize(for: geometry))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.7), radius: 1, x: 0, y: 1)
                    }
                    .padding(.horizontal, 30)
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("دستورالعمل: لطفاً نیت کنید و برای گرفتن فال دکمه زیر را فشار دهید")
                    
                    Spacer(minLength: 30)
                    
                    // Omen Button
                    Button {
                        // Add haptic feedback
                        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
                        impactFeedback.impactOccurred()
                        
                        omenViewModel.selectRandomGhazal()
                        showingOmenView = true
                    } label: {
                        ZStack {
                            // Button background with gradient
                            RoundedRectangle(cornerRadius: 16)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color.brown.opacity(0.8),
                                            Color.brown.opacity(0.6),
                                            Color.brown.opacity(0.8)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(
                                            LinearGradient(
                                                colors: [.yellow.opacity(0.6), .orange.opacity(0.4)],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            ),
                                            lineWidth: 2
                                        )
                                )
                                .shadow(color: .black.opacity(0.4), radius: 8, x: 0, y: 4)
                            
                            // Button Text
                            VStack(spacing: 8) {
                                Text("🔮")
                                    .font(.system(size: adaptiveEmojiSize(for: geometry)))
                                
                                Text("فال بگیر گلم")
                                    .naskhFont(size: adaptiveButtonTextSize(for: geometry))
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .shadow(color: .black.opacity(0.5), radius: 1, x: 0, y: 1)
                            }
                        }
                    }
                    .frame(width: adaptiveButtonWidth(for: geometry), height: adaptiveButtonHeight(for: geometry))
                    .scaleEffect(isButtonPressed ? 0.95 : 1.0)
                    .onLongPressGesture(minimumDuration: 0) { pressing in
                        withAnimation(.easeInOut(duration: 0.1)) {
                            isButtonPressed = pressing
                        }
                    } perform: {}
                    .accessibilityLabel("دکمه گیری فال")
                    .accessibilityHint("برای گرفتن فال حافظ ضربه بزنید")
                    .accessibilityAddTraits(.isButton)
                    
                    Spacer()
                    
                    // Bottom spacing
                    Spacer(minLength: geometry.safeAreaInsets.bottom + 20)
                }
            }
        }
        .sheet(isPresented: $showingOmenView) {
            OmenView(viewModel: omenViewModel)
        }
        .onAppear {
            print("🎯 ContentView appeared. Font name: \(PersianFontConfig.naskhFontName)")
        }
    }
    
    // MARK: - Adaptive Sizing Functions
    private func adaptiveSpacing(for geometry: GeometryProxy) -> CGFloat {
        geometry.size.height * 0.03
    }
    
    private func adaptiveTitleSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.08, 28), 48)
    }
    
    private func adaptiveBodySize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.045, 16), 24)
    }
    
    private func adaptiveButtonTextSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.05, 18), 28)
    }
    
    private func adaptiveEmojiSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.08, 24), 40)
    }
    
    private func adaptiveButtonWidth(for geometry: GeometryProxy) -> CGFloat {
        min(geometry.size.width * 0.7, 300)
    }
    
    private func adaptiveButtonHeight(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.height * 0.12, 80), 120)
    }
}

#Preview {
    ContentView()
        .environment(\.layoutDirection, .rightToLeft)
}
