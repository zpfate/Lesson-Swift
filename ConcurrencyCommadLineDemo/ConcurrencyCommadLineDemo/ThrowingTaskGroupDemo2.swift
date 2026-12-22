//
//  ThrowingTaskGroupDemo2.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/12/21.
//

import Foundation


extension ThrowingTaskGroupDemo {
    
    func simpleTaskGroupDemo() async -> Void {
        
        do {
            let results = try await withThrowingTaskGroup { group in
                
                let names = ["A", "B", "C", "D", "E", "F", "G", "H"]
                let maxConcurrent = 3
            
                for name in names.prefix(maxConcurrent) {
                    group.addTask {
                        try await self.fetch2(name)
                    }
                }
                
                var results: [String] = []
                var nextIndex = maxConcurrent
                
                while let result = try await group.next() {
                    
                    results.append(result)
                    if nextIndex < names.count {
                        let name = names[nextIndex]
                        
                        group.addTask {
                            try await self.fetch2(name)
                        }
                        nextIndex += 1
                    }
                }
                
                return results
                
            }
            print(results)
        } catch {
            print(error)
        }
    }
    
    
    func fetch2(_ name: String) async throws -> String {
        let delay = Int.random(in: 1...5)

        print("\(name) start，耗时 \(delay)s")

        do {
            try await Task.sleep(for: .seconds(delay))
        } catch {
            print("\(name) cancelled")
            throw error
        }

        if name == "D" {
            print("\(name) failed")
            throw URLError(.badServerResponse)
        }

        print("\(name) finished")

        return name
    }
}
