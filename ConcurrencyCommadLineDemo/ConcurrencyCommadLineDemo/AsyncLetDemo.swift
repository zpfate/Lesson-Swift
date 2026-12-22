//
//  AsyncLetDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation

class AsyncLetDemo: Job {
    
    func demo() async {
        
    }
    
    func runSync() async -> Void {
        
        let start = Date()

        let a = await load("A")
        let b = await load("B")
        let elapsed = Date().timeIntervalSince(start)

        print("run sync a===\(a) b== \(b)")
        print("runSync耗时: \(elapsed)秒")

    }
    
    func runAsync() async -> Void {
        
        let taskA = Task {
            await load("A")
        }
        let taskB = Task {
            await load("B")
        }
        let a = await taskA.value
        let b = await taskB.value
        print("run async a===\(a) b== \(b)")
    }
    

    // async let 相当于启动一个子任务，让它并发执行，并把最终结果绑定到 a。
    // 结构化并发
    func asyncLetDemo() async -> Void {
        let start = Date()
        async let a = self.load("A")
        async let b = self.load("B")
        
        let resultA = await a
        let resultB = await b
        
        let elapsed = Date().timeIntervalSince(start)
        
        print("asyncLetDemo结果:\(resultA), \(resultB)")
        print("asyncLetDemo耗时: \(elapsed)秒")
    }



}

