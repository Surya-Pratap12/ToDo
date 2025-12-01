//
//  ContentView.swift
//  To-Do-List
//
//  Created by Surya Pratap on 04/12/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    //Used to perform CRUD operations
    @Environment(\.modelContext)private
    var modelContext
    
    
    
    @Query private var lists: [ToDoList]
    
    @State private var title: String = ""
    @State private var isAlertShowing: Bool = false
    var body: some View {
        NavigationStack{
            List {
                ForEach(lists)
                {
                    list in
                    Text(list.title)
                        .font(.title2)
                        .fontWeight(.light)
                        .padding(.vertical, 2)
                        .swipeActions{
                            Button("Delete", role:.destructive){
                                modelContext.delete(list)
                            }
                        }
                }
                
            }
            .navigationTitle("To Do Lists")
            .toolbar{
                ToolbarItem(placement:.topBarTrailing){
                    Button{
                        isAlertShowing.toggle()
                    } label:{
                        Image(systemName: "plus")
                            .imageScale(.large)
                    }
                }
                
            }
                .alert("Create a new list", isPresented:$isAlertShowing){
                    TextField("Enter a list", text: $title)
                    
                    Button(){
                        modelContext.insert(ToDoList(title: title))
                        title = ""
                    }label:{
                        Text("Save")
                    }
                    .disabled(title.isEmpty)
                    
                }
                
            }
            .overlay{
                if lists.isEmpty{
                    ContentUnavailableView("My lists are not available.",systemImage: "plus.circle.fill",description: Text("No list is yet. Add one to get started."))
                    
                }
            }
            
        }
    }

#Preview("Second List"){
    
        let container = try! ModelContainer(for: ToDoList.self,
                                            configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        let ctx = container.mainContext
        ctx.insert(ToDoList(title: "Swift Coding Club"))
        ctx.insert(ToDoList(title: "Good Morning"))
        ctx.insert(ToDoList(title: "Good Afternoon"))
        
        return ContentView()
            .modelContainer(container)
}

#Preview("Main List") {
    ContentView()
        .modelContainer(for: ToDoList.self,inMemory:true)
}
