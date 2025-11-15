//
//  WhirlDataSource.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import Foundation

enum MahjongCategory: String, CaseIterable {
    case wType = "w"
    case whType = "wh"
    case whhiType = "whhi"
}

class WhirlDataSource {
    
    static let shared = WhirlDataSource()
    
    let allMahjongTiles: [WhirlMJModel] = [
        whirMj_w1, whirMj_w2, whirMj_w3, whirMj_w4, whirMj_w5, whirMj_w6, whirMj_w7, whirMj_w8, whirMj_w9,
        whirMj_wh1, whirMj_wh2, whirMj_wh3, whirMj_wh4, whirMj_wh5, whirMj_wh6, whirMj_wh7, whirMj_wh8, whirMj_wh9,
        whirMj_whhi1, whirMj_whhi2, whirMj_whhi3, whirMj_whhi4, whirMj_whhi5, whirMj_whhi6, whirMj_whhi7, whirMj_whhi8, whirMj_whhi9
    ]
    
    let wTypeTiles: [WhirlMJModel] = [
        whirMj_w1, whirMj_w2, whirMj_w3, whirMj_w4, whirMj_w5, whirMj_w6, whirMj_w7, whirMj_w8, whirMj_w9
    ]
    
    let whTypeTiles: [WhirlMJModel] = [
        whirMj_wh1, whirMj_wh2, whirMj_wh3, whirMj_wh4, whirMj_wh5, whirMj_wh6, whirMj_wh7, whirMj_wh8, whirMj_wh9
    ]
    
    let whhiTypeTiles: [WhirlMJModel] = [
        whirMj_whhi1, whirMj_whhi2, whirMj_whhi3, whirMj_whhi4, whirMj_whhi5, whirMj_whhi6, whirMj_whhi7, whirMj_whhi8, whirMj_whhi9
    ]
    
    func getRandomTiles(count: Int) -> [WhirlMJModel] {
        return Array(allMahjongTiles.shuffled().prefix(count))
    }
    
    func getRandomTile() -> WhirlMJModel {
        return allMahjongTiles.randomElement()!
    }
    
    func getTilesWithSameValue(as tile: WhirlMJModel) -> [WhirlMJModel] {
        return allMahjongTiles.filter { $0.whirValue == tile.whirValue }
    }
    
    func getTilesByCategory(_ category: MahjongCategory) -> [WhirlMJModel] {
        switch category {
        case .wType:
            return wTypeTiles
        case .whType:
            return whTypeTiles
        case .whhiType:
            return whhiTypeTiles
        }
    }
    
    func getRandomCategory() -> MahjongCategory {
        return MahjongCategory.allCases.randomElement()!
    }
}

