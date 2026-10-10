//
//  TaskDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation



@MainActor
func runDemo() async {
    print("1. MainActor：\(checkIsMainThread())")

    /// 继承当前的Actor
    Task {
        print("2. Task：\(checkIsMainThread())")
        try? await Task.sleep(for: .seconds(1))
        print("3. Task 恢复：\(checkIsMainThread())")
    }

    /// Task.detached不会继承当前的Actor
    Task.detached {
        print("4. Detached：\(checkIsMainThread())")
        try? await Task.sleep(for: .seconds(1))
        print("5. Detached 恢复：\(checkIsMainThread())")
    }

    // 等待两个 Task 完成
    try? await Task.sleep(for: .seconds(2))
}

func checkIsMainThread() -> Bool {
    return Thread.isMainThread
}


func taskAsyncDemo() async {
    
    let task = Task {
        
        print("task start")
        try? await Task.sleep(for: .seconds(2))
        print("tastk end")
        return 100
    }
    
    print("waiting task")
    let res = await task.value
    print("get task result:\(res)")
}


