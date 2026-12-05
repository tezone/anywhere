import StoreKit
import SwiftUI

struct VoyagerMemberCard: View {
    @Environment(VoyagerStore.self) private var store
    @State private var showsMembership = false

    var body: some View {
        Button {
            showsMembership = true
        } label: {
            Label(
                store.isMember ? "Voyager Member" : "Anywhere Voyager",
                systemImage: "creditcard.rewards.fill"
            )
            .font(.headline)
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .buttonStyle(.plain)
        .voyagerCover(isPresented: $showsMembership)
    }
}

struct VoyagerCardBackground: View {
    var body: some View {
        Color.voyagerAccent.opacity(0.15)
    }
}

extension View {
    func voyagerCover(isPresented: Binding<Bool>) -> some View {
        sheet(isPresented: isPresented) {
            VoyagerMembershipView()
        }
    }
}

private struct VoyagerMembershipView: View {
    @Environment(VoyagerStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var error: String?
    @State private var isRestoring = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if store.isMember {
                        Label("Voyager Member", systemImage: "checkmark.seal")
                    } else {
                        Button {
                            Task {
                                do {
                                    try await store.purchase()
                                } catch {
                                    self.error = error.localizedDescription
                                }
                            }
                        } label: {
                            if let price = store.displayPrice {
                                Text("Join for \(price)")
                            } else {
                                Text("Join Voyager")
                            }
                        }
                        .disabled(store.product == nil || store.purchaseInFlight || isRestoring)
                        if store.isLoadingProduct {
                            ProgressView()
                        } else if store.product == nil {
                            Text("Anywhere Voyager is currently unavailable. Please try again later.")
                                .foregroundStyle(.secondary)
                        }
                    }
                    Button("Restore Purchases") {
                        Task {
                            isRestoring = true
                            defer { isRestoring = false }
                            do {
                                try await store.restore()
                            } catch {
                                self.error = error.localizedDescription
                            }
                        }
                    }
                    .disabled(store.purchaseInFlight || isRestoring)
                    if let error {
                        Text(error).foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Anywhere Voyager")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .task {
                await store.loadProduct()
            }
        }
    }
}
