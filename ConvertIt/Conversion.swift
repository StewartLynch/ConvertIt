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


import Foundation

/// A conversion from one unit to another.
struct Conversion: Identifiable, Sendable {
    let name: String
    let fromUnit: String
    let toUnit: String
    let convert: @Sendable (Double) -> Double

    var id: String { name }
}

extension Conversion {
    static let milesToKilometres = Conversion(
        name: "Miles to Kilometres",
        fromUnit: "mi",
        toUnit: "km",
        convert: { miles in miles * 1.609344 }
    )

    static let poundsToKilograms = Conversion(
        name: "Pounds to Kilograms",
        fromUnit: "lb",
        toUnit: "kg",
        convert: { pounds in pounds * 0.45359237 }
    )
    
    static let inchesToCentimetres = Conversion(
        name: "Inches to Centimetres",
        fromUnit: "in",
        toUnit: "cm") { inches in inches * 2.54 }

    // Subtract 32 before multiplying
    static let fahrenheitToCelsius = Conversion(
        name: "Fahrenheit to Celsius",
        fromUnit: "°F",
        toUnit: "°C",
        convert: { fahrenheit in (fahrenheit - 32) * 5 / 9 }
    )

    /// Every conversion the app offers, in the order it appears in the picker.
    static let all: [Conversion] = [
        milesToKilometres,
        poundsToKilograms,
        inchesToCentimetres,
        fahrenheitToCelsius
    ]
}
