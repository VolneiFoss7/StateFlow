//
//  ContentView.swift
//  StateFlowApp
//
//  Created by Volnei Foss on 01/03/26.
//

import SwiftUI
import Combine

//MARK: Item entity
struct Item {
    let image: ImageResource
    let title: String
    let price: String
}

//MARK: Item VM
@MainActor
final class ItemViewModel: ObservableObject {
    
    enum ViewState {
        case loading
        case idle
        case error
    }
    
    @Published var state: ViewState = .idle
    let item: Item
    
    private var loadTask: Task<Void, Never>?
    
    init(item: Item, state: ViewState) {
        self.item = item
        self.state = state
    }
    
    func retry() {
        guard state != .loading else { return }
        
        state = .loading
        
        loadTask?.cancel()
        
        loadTask = Task { [weak self] in
            guard let self else { return }
            
            do {
                try await Task.sleep(nanoseconds: 3_000_000_000)

                guard !Task.isCancelled else { return }
                
                self.state = .idle
            } catch {
                if !Task.isCancelled {
                    self.state = .error
                }
            }
        }
    }
    
    deinit {
        loadTask?.cancel()
    }
}

//MARK: Item View
struct ItemView: View {
    
    @ObservedObject var viewModel: ItemViewModel
    
    var body: some View {
        VStack {
            image
            infos
        }
        .padding()
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.secondary, lineWidth: 1)
        }
    }
    
    private var image: some View {
        VStack {
            switch viewModel.state {
            case .loading:
                ProgressView()
            case .idle:
                Image(viewModel.item.image)
                    .resizable()
                    .cornerRadius(8)
            case .error:
                VStack {
                    Text("Error load image")
                    Button(action: { viewModel.retry() }) {
                        Text("Retry")
                    }
                }
            }
        }
        .frame(width: 150, height: 150)
    }
    
    private var infos: some View {
        VStack(alignment: .leading) {
            Text(viewModel.item.title)
                .font(.headline)
            Text(viewModel.item.price)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

//MARK: Content view
struct ContentView: View {
    var body: some View {
        VStack {
            ItemView(viewModel: ItemViewModel(
                item: Item(image: .dunk,
                           title: "Dunk low panda",
                           price: "R$ 999,90"),
                state: .error)
            )
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
