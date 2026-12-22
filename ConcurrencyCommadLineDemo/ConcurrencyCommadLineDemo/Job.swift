//
//  Job.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/11/13.
//

import Foundation


enum LoadError: Error {
    case failed(Int)
}


func logger(_ message: String, function: String? = #function) -> Void {
    print("\(function ?? "logger"):\(message)")
}


protocol Job {
    
    
    func demo() async
    
    func doWork(_ index: Int) async -> Void
    
    func load(_ name: String) async -> String

    func load(id: Int, delay: Int) async -> String
    
    func loadError(id: Int, delay: Int) async throws -> String
    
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
    
    func load(id: Int, delay: Int) async -> String {
        print("load Job \(id) 开始")
        try? await Task.sleep(for: .seconds(delay))
        print("load Job \(id) 结束")
        return "load Job \(id) result"
    }
    
    
    func loadError(id: Int, delay: Int) async throws -> String {
        logger("任务\(id)开始")
        try await Task.sleep(for: .seconds(delay))
        
        if id == 2 {
            print("任务\(id)抛出错误")
            throw LoadError.failed(id)
        }
        print("任务\(id)完成")
        return "结果\(id)"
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
