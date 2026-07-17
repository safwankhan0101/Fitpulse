




import SwiftUI

struct WorkoutHistoryView: View {

    @StateObject private var manager = WorkoutHistoryManager.shared
    @State private var searchText = ""

    var filteredHistory: [WorkoutHistory] {

        if searchText.isEmpty {

            return manager.history

        }

        return manager.history.filter {

            $0.workoutName.localizedCaseInsensitiveContains(searchText)

        }

    }

    var body: some View {

        NavigationStack {

            List {

                ForEach(filteredHistory) { workout in

                    WorkoutHistoryCard(workout: workout)
                        .listRowSeparator(.hidden)

                }
                .onDelete(perform: manager.delete)

            }
            .listStyle(.plain)
            .searchable(text: $searchText)
            .navigationTitle("Workout History")
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    Button("Clear") {

                        manager.clearAll()

                    }

                }

            }

        }

    }

}

#Preview {

    WorkoutHistoryView()

}
