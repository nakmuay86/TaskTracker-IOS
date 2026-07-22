//
//  ContentView.swift
//  TaskTracker
//
//  Created by Eddie on 2026-07-22.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var taskCount: Int = 0
    @Query private var tasks: [Task]
    @Environment(\.modelContext) private var modelContext
    @State private var newTaskTitle = ""
    var body: some View {
        VStack {
            
            Text("Task Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom)
            
            HStack{
                TextField("New Task", text: $newTaskTitle)
                    .textFieldStyle(.roundedBorder)
                Button("Add"){
                    addTask()
                }
                .buttonStyle(.borderedProminent)
                .disabled(newTaskTitle.isEmpty)
            }
            
            // List of tasks
            List {
                ForEach(tasks){task in
                    HStack{
                        Text(task.title)
                            .strikethrough(task.isCompleted)
                        Image(systemName: task.isCompleted ? "checkmark.circle.fill" :  "square.dashed")
                    }
                    .onTapGesture{
                        toggleTask(task)
                    }
                }
                .onDelete(perform: deleteTask)
            }
            
            
        }
        .padding()
    }
    private func addTask(){
        let newTask = Task(title: newTaskTitle)
        modelContext.insert(newTask) // save it to the database
        newTaskTitle = ""
    }
    private func toggleTask(_ task: Task) {
        task.isCompleted.toggle()
    }
    // deletes the task by swiping left
    private func deleteTask(at offsets: IndexSet){
        for index in offsets {
            modelContext.delete(tasks[index])}
    }
}

#Preview {
    ContentView()
}
