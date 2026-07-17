//
//  WorkoutData.swift
//  FitPulse
//
//  Created by Apple Orchard on 12/07/2026.
//

//
//  WorkoutData.swift
//  FitPulse
//

import Foundation

struct WorkoutData {

    static let exercises: [WorkoutExercise] = [
        
        // MARK: - Chest
        WorkoutExercise(
            name: "Push Up",
            image: "push_up",
            bodyPart: "Upper Body",
            muscle: "Chest",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 120,
            duration: 15,
            instructions: [
                "Place your hands slightly wider than shoulder-width apart.",
                "Keep your body in a straight line.",
                "Lower your chest until it's close to the floor.",
                "Push back up to the starting position.",
                "Repeat with controlled movement."
            ],
            category: .chest,
            sets: 3,
            timerPerSet: 30
        ),
        WorkoutExercise(
            name: "Bench Press",
            image: "bench_press",
            bodyPart: "Upper Body",
            muscle: "Chest",
            equipment: "Barbell",
            difficulty: .intermediate,
            calories: 180,
            duration: 20,
            instructions: [
                "Lie flat on the bench.",
                "Grip the bar slightly wider than shoulder width.",
                "Lower the bar slowly to your chest.",
                "Press upward until your arms are straight.",
                "Repeat with control."
            ],
            category: .chest,
            sets: 4,
            timerPerSet: 45
        ),
        WorkoutExercise(
            name: "Incline Dumbbell Press",
            image: "incline_dumbbell_press",
            bodyPart: "Upper Body",
            muscle: "Upper Chest",
            equipment: "Dumbbells",
            difficulty: .intermediate,
            calories: 170,
            duration: 20,
            instructions: [
                "Set the bench to a 30–45° incline.",
                "Hold dumbbells at chest level.",
                "Press both dumbbells upward.",
                "Lower slowly to the starting position.",
                "Repeat."
            ],
            category: .chest,
            sets: 4,
            timerPerSet: 45
        ),
        WorkoutExercise(
            name: "Chest Fly",
            image: "chest_fly",
            bodyPart: "Upper Body",
            muscle: "Chest",
            equipment: "Dumbbells",
            difficulty: .beginner,
            calories: 150,
            duration: 18,
            instructions: [
                "Lie on a flat bench.",
                "Hold dumbbells above your chest.",
                "Open your arms in a wide arc.",
                "Bring the dumbbells back together.",
                "Repeat slowly."
            ],
            category: .chest,
            sets: 3,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Decline Push Up",
            image: "decline_push_up",
            bodyPart: "Upper Body",
            muscle: "Upper Chest",
            equipment: "Body Weight",
            difficulty: .advanced,
            calories: 160,
            duration: 18,
            instructions: [
                "Place your feet on a bench.",
                "Keep your hands on the floor.",
                "Lower your chest toward the ground.",
                "Push back up until your arms are straight.",
                "Repeat."
            ],
            category: .chest,
            sets: 4,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Cable Crossover",
            image: "cable_crossover",
            bodyPart: "Upper Body",
            muscle: "Chest",
            equipment: "Cable Machine",
            difficulty: .intermediate,
            calories: 170,
            duration: 20,
            instructions: [
                "Stand between the cable pulleys.",
                "Hold the handles with a slight bend in your elbows.",
                "Bring your hands together in front of your chest.",
                "Return slowly to the starting position.",
                "Repeat."
            ],
            category: .chest,
            sets: 4,
            timerPerSet: 45
        ),
        
        
        // MARK: - Back
        
        WorkoutExercise(
            name: "Pull Up",
            image: "pull_up",
            bodyPart: "Upper Body",
            muscle: "Back",
            equipment: "Pull-Up Bar",
            difficulty: .intermediate,
            calories: 150,
            duration: 20,
            instructions: [
                "Grip the pull-up bar with hands slightly wider than shoulders.",
                "Hang with arms fully extended.",
                "Pull yourself upward until your chin passes the bar.",
                "Lower yourself slowly to the starting position.",
                "Repeat with control."
            ],
            category: .back,
            sets: 3,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Lat Pulldown",
            image: "lat_pulldown",
            bodyPart: "Upper Body",
            muscle: "Lats",
            equipment: "Cable Machine",
            difficulty: .beginner,
            calories: 160,
            duration: 20,
            instructions: [
                "Sit at the lat pulldown machine.",
                "Grip the bar wider than shoulder width.",
                "Pull the bar toward your upper chest.",
                "Pause briefly and squeeze your back.",
                "Slowly return to the starting position."
            ],
            category: .back,
            sets: 4,
            timerPerSet: 45
        ),
        WorkoutExercise(
            name: "Bent Over Row",
            image: "bent_over_row",
            bodyPart: "Upper Body",
            muscle: "Middle Back",
            equipment: "Barbell",
            difficulty: .intermediate,
            calories: 180,
            duration: 22,
            instructions: [
                "Hold a barbell with both hands.",
                "Bend at your hips while keeping your back straight.",
                "Pull the bar toward your lower chest.",
                "Lower it slowly.",
                "Repeat."
            ],
            category: .back,
            sets: 4,
            timerPerSet: 45
        ),
        WorkoutExercise(
            name: "Seated Cable Row",
            image: "seated_cable_row",
            bodyPart: "Upper Body",
            muscle: "Back",
            equipment: "Cable Machine",
            difficulty: .beginner,
            calories: 170,
            duration: 20,
            instructions: [
                "Sit with your feet against the platform.",
                "Grip the cable handle firmly.",
                "Pull the handle toward your waist.",
                "Squeeze your shoulder blades together.",
                "Slowly extend your arms."
            ],
            category: .back,
            sets: 3,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Deadlift",
            image: "deadlift",
            bodyPart: "Full Body",
            muscle: "Lower Back",
            equipment: "Barbell",
            difficulty: .advanced,
            calories: 250,
            duration: 25,
            instructions: [
                "Stand with feet shoulder-width apart.",
                "Grip the bar just outside your knees.",
                "Keep your back straight.",
                "Lift the bar by extending your hips and knees.",
                "Lower the bar under control."
            ],
            category: .back,
            sets: 4,
            timerPerSet: 50
        ),
        
        // MARK: - Leg
        
        
        WorkoutExercise(
            name: "Squat",
            image: "squat",
            bodyPart: "Lower Body",
            muscle: "Quadriceps",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 180,
            duration: 20,
            instructions: [
                "Stand with feet shoulder-width apart.",
                "Keep your chest up and back straight.",
                "Lower your hips until thighs are parallel to the floor.",
                "Push through your heels to stand back up.",
                "Repeat with control."
            ],
            category: .legs,
            sets: 3,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Lunges",
            image: "lunges",
            bodyPart: "Lower Body",
            muscle: "Quadriceps",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 170,
            duration: 20,
            instructions: [
                "Stand tall with your feet together.",
                "Step forward with one leg.",
                "Lower both knees to about 90 degrees.",
                "Push back to the starting position.",
                "Alternate legs."
            ],
            category: .legs,
            sets: 3,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Leg Press",
            image: "leg_press",
            bodyPart: "Lower Body",
            muscle: "Quadriceps",
            equipment: "Leg Press Machine",
            difficulty: .intermediate,
            calories: 220,
            duration: 25,
            instructions: [
                "Sit on the leg press machine.",
                "Place your feet shoulder-width apart.",
                "Lower the platform slowly.",
                "Push the platform back without locking your knees.",
                "Repeat."
            ],
            category: .legs,
            sets: 4,
            timerPerSet: 45
        ),
        WorkoutExercise(
            name: "Leg Curl",
            image: "leg_curl",
            bodyPart: "Lower Body",
            muscle: "Hamstrings",
            equipment: "Leg Curl Machine",
            difficulty: .beginner,
            calories: 150,
            duration: 18,
            instructions: [
                "Adjust the machine properly.",
                "Curl your legs upward.",
                "Pause briefly at the top.",
                "Lower slowly.",
                "Repeat."
            ],
            category: .legs,
            sets: 3,
            timerPerSet: 40
        ),
        WorkoutExercise(
            name: "Calf Raise",
            image: "calf_raise",
            bodyPart: "Lower Body",
            muscle: "Calves",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 120,
            duration: 15,
            instructions: [
                "Stand with feet hip-width apart.",
                "Raise your heels off the ground.",
                "Pause at the top.",
                "Lower slowly.",
                "Repeat."
            ],
            category: .legs,
            sets: 3,
            timerPerSet: 30
        ),
        WorkoutExercise(
            name: "Bulgarian Split Squat",
            image: "bulgarian_split_squat",
            bodyPart: "Lower Body",
            muscle: "Quadriceps",
            equipment: "Bench",
            difficulty: .advanced,
            calories: 210,
            duration: 22,
            instructions: [
                "Place one foot behind you on a bench.",
                "Lower your body until your front thigh is parallel to the floor.",
                "Push through the front heel.",
                "Keep your balance.",
                "Repeat on both legs."
            ],
            category: .legs,
            sets: 4,
            timerPerSet: 45
        ),
        
        
        // MARK: - Shoulder
        
        WorkoutExercise(
            name: "Shoulder Press",
            image: "shoulder_press",
            bodyPart: "Upper Body",
            muscle: "Shoulders",
            equipment: "Dumbbells",
            difficulty: .beginner,
            calories: 170,
            duration: 20,
            instructions: [
                "Hold dumbbells at shoulder height.",
                "Press upward until arms are extended.",
                "Lower slowly.",
                "Keep your core engaged.",
                "Repeat."
            ],
            category: .shoulders,
            sets: 3,
            timerPerSet: 40
        ),
       
        WorkoutExercise(
            name: "Lateral Raise",
            image: "lateral_raise",
            bodyPart: "Upper Body",
            muscle: "Side Delts",
            equipment: "Dumbbells",
            difficulty: .beginner,
            calories: 140,
            duration: 18,
            instructions: [
                "Stand holding dumbbells at your sides.",
                "Raise your arms to shoulder height.",
                "Pause briefly.",
                "Lower slowly.",
                "Repeat."
            ],
            category: .shoulders,
            sets: 3,
            timerPerSet: 35
        ),
   
        WorkoutExercise(
            name: "Front Raise",
            image: "front_raise",
            bodyPart: "Upper Body",
            muscle: "Front Delts",
            equipment: "Dumbbells",
            difficulty: .beginner,
            calories: 140,
            duration: 18,
            instructions: [
                "Hold dumbbells in front of your thighs.",
                "Raise them to shoulder height.",
                "Pause briefly.",
                "Lower under control.",
                "Repeat."
            ],
            category: .shoulders,
            sets: 3,
            timerPerSet: 35
        ),
    
        WorkoutExercise(
            name: "Rear Delt Fly",
            image: "rear_delt_fly",
            bodyPart: "Upper Body",
            muscle: "Rear Delts",
            equipment: "Dumbbells",
            difficulty: .intermediate,
            calories: 150,
            duration: 18,
            instructions: [
                "Bend at your hips with a flat back.",
                "Hold dumbbells below your shoulders.",
                "Lift your arms out to the sides.",
                "Squeeze your shoulder blades.",
                "Lower slowly."
            ],
            category: .shoulders,
            sets: 3,
            timerPerSet: 40
        ),
     
        WorkoutExercise(
            name: "Arnold Press",
            image: "arnold_press",
            bodyPart: "Upper Body",
            muscle: "Shoulders",
            equipment: "Dumbbells",
            difficulty: .intermediate,
            calories: 190,
            duration: 22,
            instructions: [
                "Start with dumbbells in front of your shoulders.",
                "Rotate your palms outward while pressing overhead.",
                "Fully extend your arms.",
                "Reverse the motion slowly.",
                "Repeat."
            ],
            category: .shoulders,
            sets: 4,
            timerPerSet: 45
        ),
        
        // MARK: - Biceps
        
        WorkoutExercise(
            name: "Barbell Curl",
            image: "barbell_curl",
            bodyPart: "Upper Body",
            muscle: "Biceps",
            equipment: "Barbell",
            difficulty: .beginner,
            calories: 150,
            duration: 18,
            instructions: [
                "Stand with feet shoulder-width apart.",
                "Hold the barbell with an underhand grip.",
                "Curl the bar toward your shoulders.",
                "Squeeze your biceps at the top.",
                "Lower slowly."
            ],
            category: .biceps,
            sets: 3,
            timerPerSet: 35
        ),
      
        WorkoutExercise(
            name: "Hammer Curl",
            image: "hammer_curl",
            bodyPart: "Upper Body",
            muscle: "Biceps",
            equipment: "Dumbbells",
            difficulty: .beginner,
            calories: 145,
            duration: 18,
            instructions: [
                "Hold dumbbells with palms facing each other.",
                "Curl both dumbbells upward.",
                "Keep elbows close to your body.",
                "Pause briefly.",
                "Lower slowly."
            ],
            category: .biceps,
            sets: 3,
            timerPerSet: 35
        ),
  
        WorkoutExercise(
            name: "Concentration Curl",
            image: "concentration_curl",
            bodyPart: "Upper Body",
            muscle: "Biceps",
            equipment: "Dumbbell",
            difficulty: .intermediate,
            calories: 140,
            duration: 18,
            instructions: [
                "Sit on a bench.",
                "Rest your elbow against your inner thigh.",
                "Curl the dumbbell upward.",
                "Pause at the top.",
                "Lower under control."
            ],
            category: .biceps,
            sets: 3,
            timerPerSet: 35
        ),
  
        WorkoutExercise(
            name: "Preacher Curl",
            image: "preacher_curl",
            bodyPart: "Upper Body",
            muscle: "Biceps",
            equipment: "EZ Bar",
            difficulty: .intermediate,
            calories: 155,
            duration: 20,
            instructions: [
                "Place your arms on the preacher bench.",
                "Grip the EZ bar.",
                "Curl upward until fully contracted.",
                "Pause briefly.",
                "Lower slowly."
            ],
            category: .biceps,
            sets: 4,
            timerPerSet: 40
        ),

        WorkoutExercise(
            name: "Cable Curl",
            image: "cable_curl",
            bodyPart: "Upper Body",
            muscle: "Biceps",
            equipment: "Cable Machine",
            difficulty: .intermediate,
            calories: 160,
            duration: 20,
            instructions: [
                "Stand facing the cable machine.",
                "Grip the straight bar.",
                "Curl toward your shoulders.",
                "Squeeze your biceps.",
                "Return slowly."
            ],
            category: .biceps,
            sets: 4,
            timerPerSet: 40
        ),
    
        
        // MARK: - Tricep
        
        
        WorkoutExercise(
            name: "Tricep Dip",
            image: "tricep_dip",
            bodyPart: "Upper Body",
            muscle: "Triceps",
            equipment: "Dip Bars",
            difficulty: .beginner,
            calories: 170,
            duration: 20,
            instructions: [
                "Grip the dip bars firmly.",
                "Lower yourself until elbows reach 90 degrees.",
                "Push yourself back up.",
                "Keep your elbows close.",
                "Repeat."
            ],
            category: .triceps,
            sets: 3,
            timerPerSet: 40
        ),
 
        WorkoutExercise(
            name: "Skull Crusher",
            image: "skull_crusher",
            bodyPart: "Upper Body",
            muscle: "Triceps",
            equipment: "EZ Bar",
            difficulty: .intermediate,
            calories: 165,
            duration: 20,
            instructions: [
                "Lie on a bench.",
                "Hold the EZ bar above your chest.",
                "Lower it toward your forehead.",
                "Extend your arms back up.",
                "Repeat."
            ],
            category: .triceps,
            sets: 4,
            timerPerSet: 40
        ),
  
        WorkoutExercise(
            name: "Rope Pushdown",
            image: "rope_pushdown",
            bodyPart: "Upper Body",
            muscle: "Triceps",
            equipment: "Cable Machine",
            difficulty: .beginner,
            calories: 160,
            duration: 18,
            instructions: [
                "Grip the rope attachment.",
                "Keep elbows close to your sides.",
                "Push downward until your arms are straight.",
                "Pause briefly.",
                "Return slowly."
            ],
            category: .triceps,
            sets: 3,
            timerPerSet: 35
        ),
     
        WorkoutExercise(
            name: "Overhead Tricep Extension",
            image: "overhead_tricep_extension",
            bodyPart: "Upper Body",
            muscle: "Triceps",
            equipment: "Dumbbell",
            difficulty: .intermediate,
            calories: 165,
            duration: 20,
            instructions: [
                "Hold one dumbbell overhead.",
                "Lower it behind your head.",
                "Keep elbows pointing forward.",
                "Extend your arms upward.",
                "Repeat."
            ],
            category: .triceps,
            sets: 3,
            timerPerSet: 40
        ),
 
        
        
        WorkoutExercise(
            name: "Close Grip Bench Press",
            image: "close_grip_bench_press",
            bodyPart: "Upper Body",
            muscle: "Triceps",
            equipment: "Barbell",
            difficulty: .advanced,
            calories: 200,
            duration: 22,
            instructions: [
                "Lie on a flat bench.",
                "Grip the bar slightly narrower than shoulder width.",
                "Lower the bar to your chest.",
                "Press upward while focusing on the triceps.",
                "Repeat."
            ],
            category: .triceps,
            sets: 4,
            timerPerSet: 45
        ),
        
        // MARK: - ABS
        
        WorkoutExercise(
            name: "Crunch",
            image: "crunch",
            bodyPart: "Core",
            muscle: "Abs",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 100,
            duration: 15,
            instructions: [
                "Lie on your back with knees bent.",
                "Place your hands behind your head.",
                "Lift your shoulders toward your knees.",
                "Slowly lower back down.",
                "Repeat."
            ],
            category: .abs,
            sets: 3,
            timerPerSet: 30
        ),
        
        WorkoutExercise(
            name: "Plank",
            image: "plank",
            bodyPart: "Core",
            muscle: "Abs",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 90,
            duration: 15,
            instructions: [
                "Place forearms on the floor.",
                "Keep your body straight.",
                "Engage your core.",
                "Hold the position.",
                "Breathe normally."
            ],
            category: .abs,
            sets: 3,
            timerPerSet: 45
        ),
       
        WorkoutExercise(
            name: "Russian Twist",
            image: "russian_twist",
            bodyPart: "Core",
            muscle: "Obliques",
            equipment: "Body Weight",
            difficulty: .intermediate,
            calories: 120,
            duration: 18,
            instructions: [
                "Sit with knees bent.",
                "Lean back slightly.",
                "Rotate your torso left and right.",
                "Keep your core tight.",
                "Repeat."
            ],
            category: .abs,
            sets: 3,
            timerPerSet: 35
        ),
       
        WorkoutExercise(
            name: "Bicycle Crunch",
            image: "bicycle_crunch",
            bodyPart: "Core",
            muscle: "Abs",
            equipment: "Body Weight",
            difficulty: .intermediate,
            calories: 130,
            duration: 20,
            instructions: [
                "Lie on your back.",
                "Lift your legs.",
                "Bring opposite elbow to opposite knee.",
                "Alternate sides.",
                "Repeat."
            ],
            category: .abs,
            sets: 3,
            timerPerSet: 35
        ),
      
        WorkoutExercise(
            name: "Leg Raise",
            image: "leg_raise",
            bodyPart: "Core",
            muscle: "Lower Abs",
            equipment: "Body Weight",
            difficulty: .intermediate,
            calories: 120,
            duration: 18,
            instructions: [
                "Lie flat on your back.",
                "Raise your legs together.",
                "Pause at the top.",
                "Lower slowly.",
                "Repeat."
            ],
            category: .abs,
            sets: 3,
            timerPerSet: 35
        ),
        
        // MARK: - CARDIO
    
        
        WorkoutExercise(
            name: "Jumping Jacks",
            image: "jumping_jacks",
            bodyPart: "Full Body",
            muscle: "Cardio",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 180,
            duration: 20,
            instructions: [
                "Stand upright.",
                "Jump while spreading your legs.",
                "Raise your arms overhead.",
                "Return to the starting position.",
                "Repeat."
            ],
            category: .cardio,
            sets: 3,
            timerPerSet: 40
        ),
    
        WorkoutExercise(
            name: "High Knees",
            image: "high_knees",
            bodyPart: "Lower Body",
            muscle: "Cardio",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 200,
            duration: 20,
            instructions: [
                "Run in place.",
                "Lift your knees as high as possible.",
                "Swing your arms naturally.",
                "Keep a fast pace.",
                "Repeat."
            ],
            category: .cardio,
            sets: 3,
            timerPerSet: 40
        ),
      
        WorkoutExercise(
            name: "Burpees",
            image: "burpees",
            bodyPart: "Full Body",
            muscle: "Cardio",
            equipment: "Body Weight",
            difficulty: .advanced,
            calories: 250,
            duration: 25,
            instructions: [
                "Squat down.",
                "Kick your feet back.",
                "Perform a push-up.",
                "Jump upward explosively.",
                "Repeat."
            ],
            category: .cardio,
            sets: 4,
            timerPerSet: 45
        ),
     
        WorkoutExercise(
            name: "Mountain Climbers",
            image: "mountain_climbers",
            bodyPart: "Full Body",
            muscle: "Cardio",
            equipment: "Body Weight",
            difficulty: .intermediate,
            calories: 220,
            duration: 20,
            instructions: [
                "Start in a plank position.",
                "Drive one knee toward your chest.",
                "Switch legs quickly.",
                "Keep your core tight.",
                "Repeat."
            ],
            category: .cardio,
            sets: 3,
            timerPerSet: 40
        ),
        
        WorkoutExercise(
            name: "Jump Rope",
            image: "jump_rope",
            bodyPart: "Full Body",
            muscle: "Cardio",
            equipment: "Jump Rope",
            difficulty: .beginner,
            calories: 240,
            duration: 20,
            instructions: [
                "Hold the rope handles.",
                "Swing the rope overhead.",
                "Jump as the rope passes.",
                "Maintain a steady rhythm.",
                "Repeat."
            ],
            category: .cardio,
            sets: 3,
            timerPerSet: 40
        ),
        // MARK: - YOGA
      
        WorkoutExercise(
            name: "Downward Dog",
            image: "downward_dog",
            bodyPart: "Full Body",
            muscle: "Yoga",
            equipment: "Yoga Mat",
            difficulty: .beginner,
            calories: 70,
            duration: 15,
            instructions: [
                "Start on hands and knees.",
                "Lift your hips upward.",
                "Straighten your arms and legs.",
                "Press your heels toward the floor.",
                "Hold and breathe."
            ],
            category: .yoga,
            sets: 2,
            timerPerSet: 45
        ),
       
        WorkoutExercise(
            name: "Cobra Pose",
            image: "cobra_pose",
            bodyPart: "Upper Body",
            muscle: "Yoga",
            equipment: "Yoga Mat",
            difficulty: .beginner,
            calories: 60,
            duration: 12,
            instructions: [
                "Lie face down.",
                "Place hands beneath shoulders.",
                "Lift your chest.",
                "Relax your shoulders.",
                "Hold the pose."
            ],
            category: .yoga,
            sets: 2,
            timerPerSet: 40
        ),
   
        WorkoutExercise(
            name: "Child's Pose",
            image: "child_pose",
            bodyPart: "Full Body",
            muscle: "Yoga",
            equipment: "Yoga Mat",
            difficulty: .beginner,
            calories: 50,
            duration: 10,
            instructions: [
                "Sit back on your heels.",
                "Stretch your arms forward.",
                "Rest your forehead on the mat.",
                "Breathe deeply.",
                "Hold."
            ],
            category: .yoga,
            sets: 2,
            timerPerSet: 40
        ),
      
        WorkoutExercise(
            name: "Warrior II",
            image: "warrior_ii",
            bodyPart: "Lower Body",
            muscle: "Yoga",
            equipment: "Yoga Mat",
            difficulty: .intermediate,
            calories: 80,
            duration: 15,
            instructions: [
                "Step one foot forward.",
                "Bend the front knee.",
                "Extend your arms.",
                "Look over the front hand.",
                "Hold."
            ],
            category: .yoga,
            sets: 2,
            timerPerSet: 45
        ),
    
        WorkoutExercise(
            name: "Tree Pose",
            image: "tree_pose",
            bodyPart: "Lower Body",
            muscle: "Yoga",
            equipment: "Yoga Mat",
            difficulty: .beginner,
            calories: 60,
            duration: 12,
            instructions: [
                "Stand on one leg.",
                "Place the other foot against your inner thigh.",
                "Bring your palms together.",
                "Balance and breathe.",
                "Switch sides."
            ],
            category: .yoga,
            sets: 2,
            timerPerSet: 40
        ),
        // MARK: - FULL BODY
        
        WorkoutExercise(
            name: "Push Press",
            image: "push_press",
            bodyPart: "Full Body",
            muscle: "Full Body",
            equipment: "Barbell",
            difficulty: .intermediate,
            calories: 220,
            duration: 20,
            instructions: [
                "Hold the barbell at shoulder height.",
                "Slightly bend your knees.",
                "Drive upward and press the bar overhead.",
                "Lower under control.",
                "Repeat."
            ],
            category: .fullBody,
            sets: 4,
            timerPerSet: 45
        ),
        
        WorkoutExercise(
            name: "Kettlebell Swing",
            image: "kettlebell_swing",
            bodyPart: "Full Body",
            muscle: "Full Body",
            equipment: "Kettlebell",
            difficulty: .intermediate,
            calories: 230,
            duration: 20,
            instructions: [
                "Hold the kettlebell with both hands.",
                "Swing it between your legs.",
                "Drive your hips forward.",
                "Swing to chest height.",
                "Repeat."
            ],
            category: .fullBody,
            sets: 4,
            timerPerSet: 45
        ),
    
        WorkoutExercise(
            name: "Thrusters",
            image: "thrusters",
            bodyPart: "Full Body",
            muscle: "Full Body",
            equipment: "Dumbbells",
            difficulty: .advanced,
            calories: 260,
            duration: 25,
            instructions: [
                "Hold dumbbells at shoulder height.",
                "Perform a squat.",
                "Stand and press overhead.",
                "Lower the weights.",
                "Repeat."
            ],
            category: .fullBody,
            sets: 4,
            timerPerSet: 50
        ),
       
        WorkoutExercise(
            name: "Bear Crawl",
            image: "bear_crawl",
            bodyPart: "Full Body",
            muscle: "Core",
            equipment: "Body Weight",
            difficulty: .intermediate,
            calories: 210,
            duration: 20,
            instructions: [
                "Start on hands and feet.",
                "Keep your knees slightly off the floor.",
                "Move opposite hand and foot together.",
                "Maintain a flat back.",
                "Continue crawling."
            ],
            category: .fullBody,
            sets: 3,
            timerPerSet: 40
        ),
   
        WorkoutExercise(
            name: "Battle Ropes",
            image: "battle_ropes",
            bodyPart: "Full Body",
            muscle: "Full Body",
            equipment: "Battle Ropes",
            difficulty: .advanced,
            calories: 280,
            duration: 25,
            instructions: [
                "Grip the ropes firmly.",
                "Alternate your arms rapidly.",
                "Keep your knees slightly bent.",
                "Engage your core.",
                "Maintain a steady rhythm."
            ],
            category: .fullBody,
            sets: 4,
            timerPerSet: 45
        ),
        
//---------------------------------------------------------
        WorkoutExercise(
            name: "Push Up",
            image: "push_up",
            bodyPart: "Chest",
            muscle: "Pectorals",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 25,
            duration: 30,
            
            instructions: [
                "Keep your body straight.",
                "Lower your chest.",
                "Push yourself back up."
            ],
            category: .chest,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Bench Press",
            image: "bench_press",
            bodyPart: "Chest",
            muscle: "Pectorals",
            equipment: "Barbell",
            difficulty: .intermediate,
            calories: 45,
            duration: 45,
            instructions: [
                "Lie on the bench.",
                "Lower the bar slowly.",
                "Press upward."
            ],
            category: .chest,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Pull Up",
            image: "pull_up",
            bodyPart: "Back",
            muscle: "Latissimus Dorsi",
            equipment: "Pull-up Bar",
            difficulty: .advanced,
            calories: 35,
            duration: 30,
            instructions: [
                "Grab the bar.",
                "Pull your chin above the bar.",
                "Lower slowly."
            ],
            category: .back,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Bent Over Row",
            image: "bent_over_row",
            bodyPart: "Back",
            muscle: "Lats",
            equipment: "Barbell",
            difficulty: .intermediate,
            calories: 40,
            duration: 40,
            instructions: [
                "Bend slightly forward.",
                "Pull the bar toward your stomach.",
                "Lower under control."
            ],
            category: .back,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Bicep Curl",
            image: "bicep_curl",
            bodyPart: "Arms",
            muscle: "Biceps",
            equipment: "Dumbbell",
            difficulty: .beginner,
            calories: 20,
            duration: 30,
            instructions: [
                "Hold dumbbells.",
                "Curl upward.",
                "Lower slowly."
            ],
            category: .biceps,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Tricep Dip",
            image: "tricep_dip",
            bodyPart: "Arms",
            muscle: "Triceps",
            equipment: "Bench",
            difficulty: .beginner,
            calories: 20,
            duration: 30,
            instructions: [
                "Place hands on bench.",
                "Lower body.",
                "Push upward."
            ],
            category: .triceps,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Squat",
            image: "squat",
            bodyPart: "Legs",
            muscle: "Quadriceps",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 30,
            duration: 40,
            instructions: [
                "Stand shoulder-width apart.",
                "Lower hips.",
                "Return to standing."
            ],
            category: .legs,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Lunges",
            image: "lunges",
            bodyPart: "Legs",
            muscle: "Quadriceps",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 28,
            duration: 35,
            instructions: [
                "Step forward.",
                "Lower both knees.",
                "Push back."
            ],
            category: .legs,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Plank",
            image: "plank",
            bodyPart: "Core",
            muscle: "Abs",
            equipment: "Body Weight",
            difficulty: .beginner,
            calories: 18,
            duration: 60,
            instructions: [
                "Support your body on elbows.",
                "Keep your body straight.",
                "Hold the position."
            ],
            category: .abs,
            sets: 3,
            timerPerSet: 30
        ),

        WorkoutExercise(
            name: "Burpees",
            image: "burpees",
            bodyPart: "Full Body",
            muscle: "Multiple",
            equipment: "Body Weight",
            difficulty: .advanced,
            calories: 55,
            duration: 45,
            instructions: [
                "Squat down.",
                "Kick feet back.",
                "Perform push-up.",
                "Jump upward."
            ],
            category: .fullBody,
            sets: 3,
            timerPerSet: 30
        )

    ]

}
