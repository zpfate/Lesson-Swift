//
//  BatchDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/20.
//

import Foundation


func batchDemo() async -> Void {
    
    do {
        let res = try await withThrowingTaskGroup { group in
            
            let names = ["A", "B", "C", "D", "E"]
            for name in names {
                group.addTask {
                    try await fetch(name)
                }
            }
            var results:[String] = []
            for try await result in group {
                print("收到结果: \(result)")
                results.append(result)
            }
            return results
        }
        print("最终结果:\(res)")
    } catch {
        print("发生错误：\(error)")
    }
}


