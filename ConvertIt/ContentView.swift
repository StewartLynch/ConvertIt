//
//----------------------------------------------
// Original project: ConvertIt
//
// Follow me on Mastodon: https://iosdev.space/@StewartLynch
// Follow me on Threads: https://www.threads.net/@stewartlynch
// Follow me on Bluesky: https://bsky.app/profile/stewartlynch.bsky.social
// Follow me on X: https://x.com/StewartLynch
// Follow me on LinkedIn: https://linkedin.com/in/StewartLynch
// Email: slynch@createchsol.com
// Website: https://www.createchsol.com
// Subscribe on YouTube: https://youTube.com/@StewartLynch
// Buy me a ko-fi:  https://ko-fi.com/StewartLynch
//----------------------------------------------
// Copyright © 2026 CreaTECH Solutions (Stewart Lynch). Licensed under the MIT License. See LICENSE.


import SwiftUI

struct ContentView: View {
    @State private var input = "1"
    @State private var selectedID = Conversion.milesToKilometres.id

    private var conversion: Conversion {
        Conversion.all.first { $0.id == selectedID } ?? .milesToKilometres
    }

    private var result: Double? {
        guard let value = try? Double(input, format: .number) else { return nil }
        return conversion.convert(value)
    }

    var body: some View {
        NavigationStack {
            Form {
                Picker("Conversion", selection: $selectedID) {
                    ForEach(Conversion.all) { conversion in
                        Text(conversion.name).tag(conversion.id)
                    }
                }

                Section("Value") {
                    HStack {
                        TextField("Enter a number", text: $input)
                            .keyboardType(.numbersAndPunctuation)
                        Text(conversion.fromUnit)
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Result") {
                    if let result {
                        HStack {
                            Text(result, format: .number.precision(.fractionLength(0...2)))
                                .font(.title.bold())
                            Spacer()
                            Text(conversion.toUnit)
                                .foregroundStyle(.secondary)
                        }
                    } else {
                        Text("Enter a number to convert")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("ConvertIt")
        }
    }
}

#Preview {
    ContentView()
}
