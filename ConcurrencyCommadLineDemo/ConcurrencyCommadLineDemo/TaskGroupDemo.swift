//
//  TaskGroupDemo.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/10.
//

import Foundation

class TaskGroupDemo: Job {
    
    func demo() async {
        
    }
    
    // 结构化并发
    func taskGroupDemo() async -> Void {
        
        let jobs = [
            (id: 1, delay: 3),
            (id: 2, delay: 1),
            (id: 3, delay: 2),
            (id: 4, delay: 1),
        ]
        
        let taskResults = await withTaskGroup(of: String.self) { group in
            for job in jobs {
                group.addTask {
                    await self.load(id: job.id, delay: job.delay)
                }
            }
            var results: [String] = []
            for await result in group {
                print("收到：\(result)")
                results.append(result)
                if results.count == 2 {
                    break
                }
            }
            return results
        }
        print("最终结果:\(taskResults)")
    }

    func downloadTaskDemo() async -> Void {
        
        let start = Date()
        let results = await downloadAll(ids: Array(1...8), maxConcurrent: 3)
        print("downloadTaskDemo: \(results)")
        print("downloadTaskDemo总耗时:\(Date().timeIntervalSince(start))")
    }


    func downloadAll(ids: [Int], maxConcurrent: Int) async -> [String] {
        
        await withTaskGroup { group in
            
            var results: [Int: String] = [:]
            var nextIndex = 0
            
            // 先启动 不超过maxConcurrent个任务
            while nextIndex < min(maxConcurrent, ids.count) {
                let id = ids[nextIndex]
                group.addTask {
                    (id, await self.downloadTask(id: id))
                }
                nextIndex += 1
            }
            
            // 每完成一个任务，再补充一个新任务
            // group.next() 会异步等待并取出一个已完成的子任务结果。
            while let (id, result) = await group.next() {
                results[id] = result
                if nextIndex < ids.count {
                    let nextId = ids[nextIndex]
                    group.addTask {
                        (nextId, await self.downloadTask(id: nextId))
                    }
                    nextIndex += 1
                }
            }
            // 按输入顺序返回，而不是完成顺序
            return ids.compactMap { results[$0]}
        }
    }



    func downloadTask(id: Int) async -> String {
        print("开始下载: \(id)")
        try? await Task.sleep(for: .seconds(id % 3))
        print("下载完成:\(id)")
        return "图片\(id)"
    }
    
    
    
    func loadErrorDemo() async -> Void {
        
        do {
            let taskResults = try await withThrowingTaskGroup(of: String.self) { group in
                for id in 1...4 {
                    group.addTask {
                        try await self.loadError(id: id, delay: id == 2 ? 1 : 3)
                    }
                }
                
                var results:[String] = []
                for try await result in group {
                    logger("收到: \(result)")
                    results.append(result)
                }
                
                return results
            }
        } catch {
            logger("捕获错误：\(error)")

        }
        
    }
    
}


