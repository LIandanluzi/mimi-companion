import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }

            NotesView()
                .tabItem {
                    Label("纸条", systemImage: "note.text")
                }

            AboutView()
                .tabItem {
                    Label("关于", systemImage: "heart.fill")
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppStore())
}
