//
//  WorkoutPlansView.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct WorkoutPlansView: View {

    var body: some View {

        NavigationStack {

            ScrollView {

                LazyVStack(spacing: 16) {

                    ForEach(WorkoutPlanData.plans) { plan in

                        NavigationLink {

                            WorkoutPlanDetailView(plan: plan)

                        } label: {

                            WorkoutPlanCard(plan: plan)

                        }
                        .buttonStyle(.plain)

                    }

                }
                .padding()

            }
            .navigationTitle("Workout Plans")

        }

    }

}

#Preview {

    WorkoutPlansView()

}


