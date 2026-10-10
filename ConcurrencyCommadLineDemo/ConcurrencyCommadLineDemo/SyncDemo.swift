//
//  SyncDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation


// 串行

func syncDemo() async -> Void {
    let a = await loadA()
    let b = await loadB()
    print(a)
    print(b)
}


func loadA() async -> String {
    print("A 开始")
    try? await Task.sleep(for: .seconds(2))
    print("A 结束")
    return "AAA"
}

func loadB() async -> String {
    print("B 开始")
    try? await Task.sleep(for: .seconds(2))
    print("B 结束")
    return "BBB"
}
