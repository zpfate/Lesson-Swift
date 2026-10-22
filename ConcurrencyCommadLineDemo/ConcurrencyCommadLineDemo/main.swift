//
//  main.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/9.
//



import Foundation


//await syncDemo()

//await concurrencyDemo()

//await taskGroupDemo()

//await downloadTaskDemo()

//await throwingTaskGroupDemo()

//await withThrowingTaskGroupWithoutCancelDemo()


await batchDemo()

//await taskAsyncDemo()



// Actor 可重入性问题
//let bankAccount = BankAccount()
//
//let taskA = Task {
//    await bankAccount.withdraw(amount: 100)
//}
//
//let taskB = Task{
//    await bankAccount.withdraw(amount: 100)
//}
//
//await taskA.value
//await taskB.value


