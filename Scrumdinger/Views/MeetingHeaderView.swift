//
//  MeetingHeaderView.swift
//  Scrumdinger
//
//  Created by Dean Wilson on 19/12/2025.
//

import SwiftUI
import ThemeKit
import TimerKit


struct MeetingHeaderView: View{
    let secondsElapsed: Int
    let secondsRemaining: Int
    let theme: Theme
    
    private var totalSeconds: Int{
        secondsElapsed + secondsRemaining
    }
    
    private var progress: Double{
        guard totalSeconds > 0 else { return 1}
        return Double(secondsElapsed) / Double(totalSeconds)
    }
    
    private var minutesRemaining: Int{
        secondsRemaining / 60
    }
    
    var body: some View{
        VStack{
            ProgressView(value: progress)
                .progressViewStyle(ScrumProgressViewStyle(theme: theme))
            HStack {
                VStack(alignment: .leading) {
                    Text("Seconds Elapsed")
                        .font(.caption)
                    Label("\(secondsElapsed)", systemImage: "hourglass.tophalf.fill")
                        .contentTransition(.numericText(value: Double(secondsElapsed)))
                        .monospacedDigit()
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text("Seconds Remaining")
                        .font(.caption)
                    Label("\(secondsRemaining)", systemImage: "hourglass.bottomhalf.fill")
                        .contentTransition(.numericText(value: Double(secondsRemaining)))
                        .labelStyle(.trailingIcon)
                        .monospacedDigit()
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Time remaining")
        .accessibilityValue("\(minutesRemaining) mintutes")
        .padding([.top, .horizontal])
    }
}

#Preview {
    MeetingHeaderView(secondsElapsed: 60, secondsRemaining: 180, theme: .bubblegum)
}
