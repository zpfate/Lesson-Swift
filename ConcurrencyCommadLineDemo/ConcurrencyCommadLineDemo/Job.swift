//
//  Job.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/11/13.
//

import Foundation


protocol Job {
    
    func doWork(_ index: Int) async -> Void
    
    func load(_ name: String) async -> String

    func fetch(_ name: String, delay: Int) async -> String
    
    func fetchThrows(_ name: String, delay: Int) async throws -> String 

}

extension Job {
    
    
    func doWork(_ index: Int) async -> Void {
        
        try? await Task.sleep(for: .seconds(1))
        print("do work \(index)")
    }
    
    func load(_ name: String) async -> String {
        print("load Job \(name) 开始")
        try? await Task.sleep(for: .seconds(2))
        print("load Job \(name) 结束")
        return "load Job \(name) result"
    }
    
    func fetch(_ name: String, delay: Int = 2) async -> String {
        print("fetch Job \(name) 开始")
        try? await Task.sleep(for: .seconds(delay))
        print("fetch Job \(name) 结束")
        return "fetch Job \(name) result"
    }
    
    func fetchThrows(_ name: String, delay: Int = 2) async throws -> String {
        let delay = Int.random(in: 1...3)
        print("\(name) start, 耗时: \(delay)s")
        try await Task.sleep(for: .seconds(delay))
        print("\(name) finished")
        return name
    }
}
