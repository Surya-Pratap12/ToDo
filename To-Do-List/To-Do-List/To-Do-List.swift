//
//  To-Do-List.swift
//  To-Do-List
//
//  Created by Surya Pratap on 04/12/25.
// use crud to create the list

import Foundation
import SwiftData

@Model
class ToDoList
{
    var title: String
    
    init(title: String) {
        self.title = title
    }
}

