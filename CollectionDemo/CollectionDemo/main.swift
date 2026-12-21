//
//  main.swift
//  CollectionDemo
//
//  Created by zpfate on 2026/12/21.
//

import Foundation

print("Hello, World!")

// filter 筛选, 保留符合条件的元素
let numbers = [1, 2, 3, 4, 5, 6]
let evens = numbers.filter { $0 % 2 == 0 }
print(evens)

//  map 转换, 对每个元素都进行转换
let mapNumbers = [1, 2, 3]
let doubled = mapNumbers.map { $0 * 2 }
print(doubled)
let mapStrings = mapNumbers.map { value in
    String(value)
}
print(mapStrings)

// compactMap 转换并丢掉nil
let compactMapString = ["12", "abc", "30"]
let compactMapNumbers = compactMapString.compactMap {Int($0)}
print(compactMapNumbers)

// flatMap 转换并展开一层
// 适合处理嵌套集合
let flatMapGroup = [[1, 2], [3, 4], [5]]
let flatMapNumbers = flatMapGroup.flatMap{ $0 }
print(flatMapNumbers)

let flatMapNumbersTogether = flatMapNumbers.flatMap { n in
    [n, n * 10]
}

// reduce 聚合
let reduceNumbers = [1, 2, 3, 4]
let sum = reduceNumbers.reduce(0) { partialResult, number in
    partialResult + number
}
print(sum)
let sum2 = reduceNumbers.reduce(0, +)
print(sum2)
