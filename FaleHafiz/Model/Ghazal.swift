import Foundation

struct Ghazal: Codable, Identifiable, Equatable {
    let id: Int
    let title: String
    let interpreter: String
    
    // Equatable conformance is automatically synthesized by Swift
    // since all properties (Int, String) are already Equatable
}
