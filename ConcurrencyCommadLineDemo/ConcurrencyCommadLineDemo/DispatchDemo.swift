//
//  DispatchDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/11/13.
//

import Foundation

class DispatchDemo {
    
   static func excute() -> Void {
        DispatchQueue.global().async {
            print("执行任务")
        }
       sleep(2)
    }
    
    static func excuteJob() -> Void {
        
        var workItem: DispatchWorkItem?
        workItem = DispatchWorkItem {
            print("开始执行\n")
            for i in 0..<10 {
                if workItem!.isCancelled {
                    print("任务被取消")
                    return
                }
                print(i)
                sleep(1)
            }
        }
        print("执行结束\n")
        DispatchQueue.global().async(execute: workItem!)
        sleep(2)
        workItem!.cancel()
    }
    
}
