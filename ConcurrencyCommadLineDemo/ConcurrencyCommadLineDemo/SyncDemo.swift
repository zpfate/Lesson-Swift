//
//  SyncDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation


// 串行
class SyncDemo: Job {

    func demo() async {
    
    }
    func syncDemo() async -> Void {
        let a = await load("A")
        let b = await load("B")
        print(a)
        print(b)
    }

    
}


