//
//  AppIconView.swift
//  Anywhere
//
//  Created by NodePassProject on 3/2/26.
//

import SwiftUI

struct AppIconView: View {
    let name: String
    
    init(_ name: String) {
        self.name = name
    }
    
    var body: some View {
        Image(systemName: "globe")
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30)
            .clipShape(.rect(cornerRadius: 8))
            .accessibilityLabel(name)
    }
}
