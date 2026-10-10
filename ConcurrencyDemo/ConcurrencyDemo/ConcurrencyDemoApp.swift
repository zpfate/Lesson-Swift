//
//  ConcurrencyDemoApp.swift
//  ConcurrencyDemo
//
//  Created by zpfate on 2026/10/9.
//

import SwiftUI

@main
struct ConcurrencyDemoApp: App {
    
    
    init() {
        
        taskDemo()
        
  
    }
    
    
    
    
    
    func gcdDemo() -> Void {
        
        let workItem = DispatchWorkItem {
            print("A start")
            sleep(2)
            print("A end")
        }
        DispatchQueue.global().async(execute: workItem)
    }
    
    func taskDemo() -> Void {
        Task {
            print("A start")

            try? await Task.sleep(for: .seconds(2))

            print("A end")
        }

        Task {
            print("B start")

            try? await Task.sleep(for: .seconds(2))

            print("B end")
        }
    }
    
    

    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
    
    
    
    
    
    func task() -> Void {
        Task {
            print("Task 1")

            for i in 0..<1_000_000_000 {
                _ = i * i
            }

            print("Task 1 end")
        }

        Task {
            print("Task 2")

            for i in 0..<1_000_000_000 {
                _ = i * i
            }

            print("Task 2 end")
        }
    }
    
    
}
