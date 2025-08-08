import SwiftUI

struct OmenView: View {
    @ObservedObject var viewModel: OmenViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showContent = false
    @State private var contentOpacity: Double = 0
    
    // Debug: Set to true to force text visibility for debugging
    private let debugForceVisible = false
    
    var body: some View {
        NavigationView {
            GeometryReader { geometry in
                ZStack {
                    // Background Image
                    Image("background-wood-cartoon")
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea(.all)
                        .accessibilityHidden(true)
                    
                    // Dark overlay for better readability
                    Color.black.opacity(0.4)
                        .ignoresSafeArea(.all)
                        .accessibilityHidden(true)
                    
                    ScrollView {
                        VStack(spacing: 0) {
                            // Top padding
                            Rectangle()
                                .fill(Color.clear)
                                .frame(height: max(geometry.safeAreaInsets.top, 20))
                            
                            if let ghazal = viewModel.selectedGhazal {
                                // Debug: Print ghazal info
                                let _ = print("🎯 DEBUG: Showing ghazal ID=\(ghazal.id), title=\(ghazal.title.prefix(20))..., interpreter=\(ghazal.interpreter.prefix(50))...")
                                
                                // Omen Content
                                VStack(spacing: adaptiveSpacing(for: geometry)) {
                                    // Crystal Ball Icon
                                    Text("🔮")
                                        .font(.system(size: adaptiveEmojiSize(for: geometry)))
                                        .opacity(debugForceVisible ? 1.0 : contentOpacity)
                                        .scaleEffect(showContent ? 1.2 : 0.8)
                                        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: showContent)
                                    
                                    // Ghazal Number
                                    Text("غزل شماره \(ghazal.id)")
                                        .naskhFont(size: adaptiveNumberSize(for: geometry))
                                        .foregroundColor(.yellow.opacity(0.9))
                                        .shadow(color: .black.opacity(0.7), radius: 2, x: 1, y: 1)
                                        .opacity(debugForceVisible ? 1.0 : contentOpacity)
                                        .accessibilityLabel("غزل شماره \(ghazal.id)")
                                    
                                    // Ghazal Title
                                    Text(cleanText(ghazal.title))
                                        .persianTitle(size: adaptiveTitleSize(for: geometry))
                                        .foregroundStyle(
                                            LinearGradient(
                                                colors: [.white, .yellow.opacity(0.8)],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .shadow(color: .black.opacity(0.7), radius: 2, x: 1, y: 1)
                                        .padding(.horizontal, 20)
                                        .opacity(debugForceVisible ? 1.0 : contentOpacity)
                                        .accessibilityLabel("عنوان غزل: \(cleanText(ghazal.title))")
                                    
                                    // Interpretation Text
                                    VStack(spacing: 16) {
                                        Text("تفسیر فال:")
                                            .naskhFont(size: adaptiveSubtitleSize(for: geometry))
                                            .foregroundColor(.orange.opacity(0.9))
                                            .fontWeight(.semibold)
                                            .multilineTextAlignment(.center)
                                            .opacity(debugForceVisible ? 1.0 : contentOpacity)
                                        
                                        Text(cleanText(ghazal.interpreter))
                                            .persianBody(size: adaptiveBodySize(for: geometry))
                                            .foregroundColor(.white)
                                            .shadow(color: .black.opacity(0.8), radius: 1, x: 0, y: 1)
                                            .opacity(debugForceVisible ? 1.0 : contentOpacity)
                                            .accessibilityLabel("تفسیر فال: \(cleanText(ghazal.interpreter))")
                                    }
                                    .padding(.horizontal, 24)
                                    
                                    // Decorative Elements
                                    HStack {
                                        Text("✨")
                                        Text("🌙")
                                        Text("⭐")
                                        Text("🌙")
                                        Text("✨")
                                    }
                                    .font(.system(size: adaptiveDecorationSize(for: geometry)))
                                    .opacity(debugForceVisible ? 0.7 : contentOpacity * 0.7)
                                    .padding(.top, 20)
                                    .accessibilityHidden(true)
                                }
                                .padding(.vertical, 30)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color.brown.opacity(0.1),
                                                    Color.black.opacity(0.2),
                                                    Color.brown.opacity(0.1)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [.yellow.opacity(0.3), .orange.opacity(0.2)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 1
                                                )
                                        )
                                )
                                .padding(.horizontal, 16)
                                .opacity(debugForceVisible ? 1.0 : contentOpacity)
                                
                            } else {
                                // Debug: Print when no ghazal
                                let _ = print("⚠️ DEBUG: No ghazal selected - viewModel.selectedGhazal is nil")
                                
                                // Error State
                                VStack(spacing: 20) {
                                    Text("❌")
                                        .font(.system(size: 60))
                                    
                                    Text("فالی انتخاب نشد")
                                        .persianTitle(size: 24)
                                        .foregroundColor(.red.opacity(0.8))
                                    
                                    Text("لطفاً به صفحه قبل بازگردید و مجدد تلاش کنید")
                                        .persianBody(size: 18)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 30)
                                }
                                .padding()
                                .accessibilityLabel("خطا: فالی انتخاب نشد. لطفاً به صفحه قبل بازگردید و مجدد تلاش کنید")
                            }
                            
                            // Bottom padding
                            Rectangle()
                                .fill(Color.clear)
                                .frame(height: max(geometry.safeAreaInsets.bottom + 20, 40))
                        }
                    }
                }
            }
            .navigationTitle("فال شما")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.right")
                            Text("بازگشت")
                                .naskhFont(size: 16)
                        }
                        .foregroundColor(.primary)
                    }
                    .accessibilityLabel("بازگشت به صفحه اصلی")
                    .accessibilityAddTraits(.isButton)
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .onAppear {
            // Always initialize the animation state immediately
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeIn(duration: 0.5)) {
                    showContent = true
                    contentOpacity = 1.0
                }
            }
        }
        .onChange(of: viewModel.selectedGhazal) { newValue in
            // Animate content appearance when data loads/changes
            if newValue != nil {
                withAnimation(.easeIn(duration: 0.5)) {
                    showContent = true
                    contentOpacity = 1.0
                }
            }
        }
    }
    
    // MARK: - Helper Functions
    private func cleanText(_ text: String) -> String {
        // Remove leading dots and clean up text
        return text.trimmingCharacters(in: CharacterSet(charactersIn: ".، "))
    }
    
    // MARK: - Adaptive Sizing Functions
    private func adaptiveSpacing(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.height * 0.025, 16), 24)
    }
    
    private func adaptiveEmojiSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.12, 40), 60)
    }
    
    private func adaptiveNumberSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.045, 18), 24)
    }
    
    private func adaptiveTitleSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.06, 22), 32)
    }
    
    private func adaptiveSubtitleSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.05, 16), 22)
    }
    
    private func adaptiveBodySize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.04, 14), 20)
    }
    
    private func adaptiveDecorationSize(for geometry: GeometryProxy) -> CGFloat {
        min(max(geometry.size.width * 0.04, 16), 22)
    }
}

struct OmenView_Previews: PreviewProvider {
    static var previews: some View {
        let viewModel = OmenViewModel()
        OmenView(viewModel: viewModel)
            .onAppear {
                viewModel.selectRandomGhazal()
            }
    }
}
