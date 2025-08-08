import Foundation

class OmenViewModel: ObservableObject {
    @Published var selectedGhazal: Ghazal?
    private var allGhazals: [Ghazal] = []
    
    init() {
        loadAllGhazals()
        print("🔄 OmenViewModel initialized with \(allGhazals.count) ghazals")
    }
    
    func selectRandomGhazal() {
        print("🎲 Selecting random ghazal from \(allGhazals.count) available")
        guard !allGhazals.isEmpty else {
            print("⚠️ No ghazals available!")
            selectedGhazal = nil
            return
        }
        selectedGhazal = allGhazals.randomElement()
        if let selected = selectedGhazal {
            print("✅ Selected ghazal: \(selected.title) (ID: \(selected.id))")
        }
    }
    
    private func loadAllGhazals() {
        print("📚 Starting to load ghazals...")
        
        // Try to load from JSON file in Data subdirectory first (most complete data)
        if let url = Bundle.main.url(forResource: "horescope", withExtension: "json", subdirectory: "Data") {
            print("📂 Found JSON file at: \(url.path)")
            loadJSONFromURL(url)
            if !allGhazals.isEmpty {
                print("✅ Loaded \(allGhazals.count) ghazals from JSON in Data folder")
                return
            }
        } else {
            print("❌ JSON file not found in Data subdirectory")
        }
        
        // Try to load from JSON file in root bundle
        if let url = Bundle.main.url(forResource: "horescope", withExtension: "json") {
            print("📂 Found JSON file in root at: \(url.path)")
            loadJSONFromURL(url)
            if !allGhazals.isEmpty {
                print("✅ Loaded \(allGhazals.count) ghazals from JSON in root")
                return
            }
        } else {
            print("❌ JSON file not found in root bundle")
        }
        
        // Fallback to embedded data (reliable but limited)
        print("📖 JSON files not found, loading embedded data...")
        let embeddedGhazals = GhazalData.loadGhazals()
        if !embeddedGhazals.isEmpty {
            self.allGhazals = embeddedGhazals
            print("✅ Loaded \(allGhazals.count) ghazals from embedded data")
            return
        }
        print("⚠️ Embedded data failed, using minimal fallback...")
        
        // Last resort: minimal fallback data
        print("🆘 Using minimal fallback data...")
        loadMinimalFallbackGhazals()
        print("✅ Loaded \(allGhazals.count) fallback ghazals")
    }
    
    private func loadJSONFromURL(_ url: URL) {
        do {
            let data = try Data(contentsOf: url)
            print("📊 JSON data size: \(data.count) bytes")
            let decoder = JSONDecoder()
            let ghazals = try decoder.decode([Ghazal].self, from: data)
            self.allGhazals = ghazals
            print("✅ Successfully decoded \(ghazals.count) ghazals from JSON")
        } catch {
            print("❌ Error loading JSON: \(error)")
            if let decodingError = error as? DecodingError {
                switch decodingError {
                case .dataCorrupted(let context):
                    print("Data corrupted: \(context.debugDescription)")
                case .keyNotFound(let key, let context):
                    print("Key '\(key)' not found: \(context.debugDescription)")
                case .typeMismatch(let type, let context):
                    print("Type '\(type)' mismatch: \(context.debugDescription)")
                case .valueNotFound(let type, let context):
                    print("Value '\(type)' not found: \(context.debugDescription)")
                @unknown default:
                    print("Unknown decoding error: \(decodingError)")
                }
            }
            self.allGhazals = []
        }
    }
    
    private func loadMinimalFallbackGhazals() {
        self.allGhazals = [
            Ghazal(id: 1, title: "صبح روز افزون", interpreter: "ای صاحب فال، برای کسب آنچه که دلخواهت است، حاضری از همه چیز خود چشم‌پوشی کنی اما باید به این نکته توجه داشته باشی که هنوز در نیمه‌ی راه هستی و باید تلاش خود را معقولانه معطوف‌رسیدن به این هدف کنی."),
            Ghazal(id: 2, title: "غرور حُسن", interpreter: "ای صاحب فال، غرور و خودبینی، صفات پسندیده‌ای نیست. اگر پروردگار به مخلوقی، امتیازاتی داد، نباید به آنها بنازد و به سبب زیبایی، ثروت، مقام و... دچار نخوت شود."),
            Ghazal(id: 3, title: "نسیم صبحگاهی", interpreter: "ای صاحب فال، نیازمند گوشه‌چشمی از مقامی هستی. برای حل این مسئله و گشودن گره مشکلت، منتظر توجه و التفات کسی هستی که می‌تواند به اشاره‌ای مشکلت را حل کند."),
            Ghazal(id: 4, title: "جوانان چمن", interpreter: "ای صاحب فال، روزگار بر وفق و مراد توست. نیروی جوانی و سرزندگی تو باعث شده بر مشکلات فائق آیی. اگر مشکلی هم داری حتما حل خواهد شد چرا که در طالع تو، خوشبختی و نیک فرجامی است."),
            Ghazal(id: 5, title: "گلشن احباب", interpreter: "ای صاحب فال، آنکس که طالب واقعی باشد به نیت خود خواهد رسید و این موضوع درباره کسی که تورا دوست دارد نیز صدق میکند. امید به توجه‌ات دارد و منتظر است که از جانب تو نیز گوشه‌چشمی به او شود.")
        ]
    }
}
