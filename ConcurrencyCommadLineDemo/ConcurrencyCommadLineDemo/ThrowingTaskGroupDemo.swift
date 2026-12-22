//
//  ThrowingTaskGroupDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/12.
//

import Foundation


/// withThrowingTaskGroup Demo
class ThrowingTaskGroupDemo: Job {
    
    func demo() async {
        
//        await simpleDemo()
//        await throwingTaskGroupDemo()
//        await withThrowingTaskGroupWithoutCancelDemo()
        
        await simpleTaskGroupDemo()
    }
    
    
    func simpleDemo() async -> Void {
        do {
            
            let results = try await withThrowingTaskGroup { group in
                
                group.addTask {
                    try await self.fetch("A", delay: 3)
                }
                
                group.addTask {
                    try await self.fetch("B", delay: 1)
                }
                
                group.addTask {
                    try await self.fetch("C", delay: 2)
                }
               
                var results: [String] = []
                for try await result in group {
                    print("收到: \(result)")
                    results.append(result)
                }
    
                return results
            }
            
            print("最终结果: \(results)")
        } catch {
            print("发生错误: \(error)")
        }
    }
    
    
    func throwingTaskGroupDemo() async -> Void {
        
        do {
            let results = try await withThrowingTaskGroup(of: String.self) { group in
                group.addTask {
//                    try await self.fetch("A", delay: 3)
                    try await self.fetchWithoutExit("A", delay: 3,)
                }
                
                group.addTask {
//                    try await self.fetch("B", delay: 1, shouldFail: true)
                    try await self.fetchWithoutExit("B", delay: 1, shouldFail: true)
                }
                
                group.addTask {
//                    try await self.fetch("C", delay: 2)
                    try await self.fetchWithoutExit("C", delay: 2)
                }
                
                for try await result in group {
                    print("收到结果:\(result)")
                }
            }
            print("全部结束: \(results)")
        } catch {
            print("发生错误: \(error)")
        }
    }


    func fetch(_ name: String, delay: Int = 1, shouldFail: Bool = false) async throws -> String {
        
        print("\(name) start")
        try await Task.sleep(for: .seconds(delay))
        
        if shouldFail {
            print("\(name) failed")
            throw URLError(.badServerResponse)
        }
        print("\(name) end")
        return "\(name)'s value"
    }


    func fetchWithoutExit(_ name: String, delay: Int = 1, shouldFail: Bool = false) async throws -> String {
        
        print("\(name) start")
        do {
            try await Task.sleep(for: .seconds(delay))
        } catch {
            print("\(name) received cancellation")
            print("\(name) cleanup...")
            try? await Task.sleep(for: .seconds(3))
            print("\(name) cleanup finished")
            throw error
        }
        
        if shouldFail {
            print("\(name) failed")
            throw URLError(.badServerResponse)
        }
        print("\(name) end")
        return "\(name)'s value"
    }



    /// withThrowingTaskGroup Cancel后不使用Task.isCancelled
    func withThrowingTaskGroupWithoutCancelDemo() async -> Void {
        
        do {
            try await withThrowingTaskGroup(of: String.self) { group in
                group.addTask {
                    try? await self.work("A")
                    return "A"
                }
                group.addTask {
                    try await self.workAndFail("B")
                    return "B"
                }
                group.addTask {
                    try? await self.work("C")
                    return "C"
                }
                for try await result in group {
                    print("收到：\(result)")
                }
            }
        } catch {
            print("发生错误:\(error)")
        }
    }



    func work(_ name: String) async throws -> Void {
        
        print("\(name) start")
        
        // 故意不检查 Task.isCancelled
        var sum = 0
        for i in 0..<3_000_000_000 {
//            if Task.isCancelled {
//                return
//            }
            try Task.checkCancellation()
            sum += i
            if i % 1_000_000_000 == 0 {
                print("\(name): \(i)")
            }
        }
        print("\(name) finished, sum = \(sum)")
    }

    func workAndFail(_ name: String) async throws {
        print("\(name) start")
        try await Task.sleep(for: .seconds(1))
        print("\(name) failed")
        throw URLError(.badServerResponse)
    }


}
