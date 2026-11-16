//
//  File.swift
//  ConcurrencyCommadLineDemo
//
//  Created by zpfate on 2026/10/22.
//

import Foundation


protocol ConcurrencyProtocol {
    
    func fetch(_ name: String) -> Void
}


extension ConcurrencyProtocol {
    
    func loadAsync(_ name: String) -> Void {
        
    }
    
    func fetch(_ name: String) -> Void {
        
    }
    
    func fetchAsync(_ name: String) -> Void {
        
    }
    
    func fetchAsyncThrows(_ name: String) -> Void {
        
    }
}
