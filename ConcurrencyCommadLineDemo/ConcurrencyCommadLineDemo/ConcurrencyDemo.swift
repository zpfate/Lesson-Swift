//
//  ConcurrencyDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation

// 并发
func concurrencyDemo() async -> Void {
    let taskA = Task {
        await loadA()
    }

    let taskB = Task {
        await loadB()
    }

    let a = await taskA.value
    let b = await taskB.value
}
