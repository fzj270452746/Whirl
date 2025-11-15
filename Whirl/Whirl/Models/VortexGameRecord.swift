//
//  VortexGameRecord.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import Foundation

struct VortexGameRecord: Codable {
    var gameMode: String
    var finalScore: Int
    var timestamp: Date
    var duration: TimeInterval
    
    init(gameMode: String, finalScore: Int, timestamp: Date = Date(), duration: TimeInterval) {
        self.gameMode = gameMode
        self.finalScore = finalScore
        self.timestamp = timestamp
        self.duration = duration
    }
}

class VortexRecordManager {
    
    static let shared = VortexRecordManager()
    
    var recordsKey = "GameRecordsKey"
    
    func saveRecord(_ record: VortexGameRecord) {
        var records = fetchAllRecords()
        records.append(record)
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }
    
    func fetchAllRecords() -> [VortexGameRecord] {
        guard let data = UserDefaults.standard.data(forKey: recordsKey),
              let records = try? JSONDecoder().decode([VortexGameRecord].self, from: data) else {
            return []
        }
        return records.sorted { $0.timestamp > $1.timestamp }
    }
    
    func deleteRecord(at index: Int) {
        var records = fetchAllRecords()
        guard index < records.count else { return }
        records.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }
    
    func deleteAllRecords() {
        UserDefaults.standard.removeObject(forKey: recordsKey)
    }
}

