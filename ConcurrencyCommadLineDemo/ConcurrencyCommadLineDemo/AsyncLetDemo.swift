//
//  AsyncLetDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation

// async let 相当于启动一个子任务，让它并发执行，并把最终结果绑定到 a。
func asyncLetDemo() async -> Void {
    async let a = loadA()
    async let b = loadB()
    
    let resultA = await a
    let resultB = await b
}



