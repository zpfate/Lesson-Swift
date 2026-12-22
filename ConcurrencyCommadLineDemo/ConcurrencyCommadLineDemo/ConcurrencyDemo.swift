//
//  ConcurrencyDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation


class SimpleConcurrencyDemo: Job {
    
    func demo() async {
        
    }
    
    // 并发
    func concurrencyDemo() async -> Void {
        let taskA = Task {
            await self.load("A")
        }

        let taskB = Task {
            await self.load("B")
        }

        let a = await taskA.value
        let b = await taskB.value
    }

    
}
