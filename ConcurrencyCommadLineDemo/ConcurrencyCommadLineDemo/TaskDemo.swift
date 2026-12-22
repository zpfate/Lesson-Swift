//
//  TaskDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation


class TaskDemo: Job {
    
    func demo() async {
        
    }
    
    func taskTest() async -> Void {
        let task = Task {
            for i in 0..<10 {
                // 如果被取消,抛出 CancellationError
                try Task.checkCancellation()
                /// 或者使用
//                if Task.isCancelled {
//
//                }
                await doWork(i)
            }
        }
        sleep(3)
        task.cancel()
    }
    
    @MainActor
    static func run() async {
        print("1. MainActor：\(checkIsMainThread())")

        /// 继承当前的Actor
        Task {
            print("2. Task：\(checkIsMainThread())")
            try? await Task.sleep(for: .seconds(1))
            print("3. Task 恢复：\(checkIsMainThread())")
        }

        /// Task.detached不会继承当前的Actor
        Task.detached {
            print("4. Detached：\(self.checkIsMainThread())")
            try? await Task.sleep(for: .seconds(1))
            print("5. Detached 恢复：\(self.checkIsMainThread())")
        }

        // 等待两个 Task 完成
        try? await Task.sleep(for: .seconds(2))
    }

    static func checkIsMainThread() -> Bool {
        return Thread.isMainThread
    }


//    static func taskAsyncDemo() async {
//        
//        let task = Task {
//            print("task start")
//            try? await Task.sleep(for: .seconds(2))
//            print("tastk end")
//            return 100
//        }
//        
//        print("waiting task")
//        let res = await task.value
//        print("get task result:\(res)")
//    }
    
    
    /// 并行
    func taskAsyncDemo() async -> Void {
        
        let task1 = Task {
            return await load("A")
        }
        let task2 = Task {
            return await load("B")
        }
        let a = await task1.value
        let b = await task2.value
    }
    
    
    /// 串行
    func taskSyncDemo() async -> Void {
        let a = await load("A")
        let b = await load("B")
    }
    
}





