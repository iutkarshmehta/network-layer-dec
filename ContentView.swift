import SwiftUI

struct ContentView: View {
    @StateObject var vm: ContentViewModel
    
    var body: some View {
        ScrollView {
            Group {
                switch vm.viewState {
                case .loading:
                    ProgressView()
                case let .success(users):
                    listView(users)
                case .error:
                    Text("Failed to fetch users")
                }
            }
            .task {
                await vm.loadData()
            }
        }
    }
    
    func listView(_ users: [User]) -> some View {
        ForEach(users) { user in
            Text(user.title)
        }
        
    }
}
