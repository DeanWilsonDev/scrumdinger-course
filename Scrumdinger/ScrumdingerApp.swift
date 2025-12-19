//
//  ScrumdingerApp.swift
//  Scrumdinger
//
//  Created by Dean Wilson on 12/12/2025.
//

import SwiftUI

@main
struct ScrumdingerApp: App {
    @State private var scrums = DailyScrum.sampleData
    
    var body: some Scene {
        WindowGroup {
            ScrumsView(scrums: $scrums)
        }
    }
}
