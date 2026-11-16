//
//  ActorDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation


func startCounter() async -> Void {
    let counter = Counter()
    await counter.increment()
    let v = await counter.get()

}


actor Counter {
    
    private var value = 0
    
    func increment() -> Void {
        value += 1
    }
    
    func get() -> Int {
        value
    }
}


actor BankAccount {
    
    var balance: Double = 100.0

    func withdraw(amount: Double) async {
        // 1. 检查余额是否充足（非异步）
        if balance >= amount {
            print("余额充足，准备扣款...")
            // 2. 模拟一个异步的网络扣款或风控验证
            let approved = await networkCheck(amount: amount)
            // ⚠️ 危险点：在此处 await 时，Actor 释放了独占权！
            // 其他任务可以在此时进来修改 balance。
            if approved {
                // 3. 扣款
                balance -= amount
                print("扣款成功，剩余: \(balance)")
            }
        }
    }
    
    
    func networkCheck(amount: Double) async -> Bool {
        print("network check start")
        try? await Task.sleep(for: .seconds(2))
        print("network check end")
        return true
    }
    
}
