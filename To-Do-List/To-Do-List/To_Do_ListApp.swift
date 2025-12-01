//
//  To_Do_ListApp.swift
//  To-Do-List
//
//  Created by Surya Pratap on 04/12/25.
//

import SwiftUI
import SwiftData

@main
struct To_Do_ListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: ToDoList.self)
        }
    }
}
