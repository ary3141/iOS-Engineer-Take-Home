//
//  DummyListView.swift
//  PotterHead
//
//  Created by Muhammad Dwiva Arya Erlangga on 03/12/25.
//


//
//  DummyListView.swift
//  PotterHead
//

import SwiftUI

struct DummyListView: View {
    let title: String
    var body: some View {
        VStack(spacing: 12) {
            Text("\(title) List Placeholder")
                .font(.title2)
                .bold()
                .padding(.top, 24)

            Text("This is a placeholder for the \(title) list screen.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding()

            Spacer()
        }
        .navigationTitle(title)
    }
}

struct DummyListView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            DummyListView(title: "Books")
        }
    }
}
