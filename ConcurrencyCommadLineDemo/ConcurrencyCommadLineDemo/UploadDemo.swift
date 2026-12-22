//
//  FileBatchDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/12/22.
//

import Foundation



struct UploadResult {
    let name: String
    let success: Bool
    let error: Error?
}


struct UploadDemo {
    
    // Best Effort 模式
    func uploadTaskDemo() async -> Void {
        
        let names = ["A", "B", "C", "D", "E", "F", "G", "H"]
        let results = await withTaskGroup(of: UploadResult.self) { group in
            
            let maxConcurrent = 3
            var results: [UploadResult] = []
            for name in names.prefix(maxConcurrent) {
                group.addTask {
                    do {
                        try await uploadTask(name: name)
                        return UploadResult(name: name, success: true, error: nil)
                    } catch {
                        return UploadResult(name: name, success: false, error: error)
                    }
                }
            }
            
            var nextIndex = maxConcurrent
            while let result = await group.next() {
                results.append(result)
                if nextIndex < names.count {
                    let name = names[nextIndex]
                    group.addTask {
                        do {
                            try await uploadTask(name:name)
                            return UploadResult(name: name, success: true, error: nil)
                        } catch {
                            return UploadResult(name: name, success: false, error: error)
                        }
                    }
                }
                nextIndex += 1
            }
            
            return results
        }
        
        print("\(results)")
    }
    
    
    func uploadTask(name: String) async throws -> Void {
        
        let delay = Int.random(in: 1...3)
        print("\(name) upload start")
        try await Task.sleep(for: .seconds(delay))
        if ["B", "E"].contains(name) {
            throw URLError(.badServerResponse)
        }
        print("\(name) upload finished")
        
    }
    
    
//    func addTask(group: inout ThrowingTaskGroup<ChildTaskResult, any Error>, name: String) {
//        group.addTask {
//            do {
//                
//            } catch {
//                
//            }
//        }
//    }
    
    
}
