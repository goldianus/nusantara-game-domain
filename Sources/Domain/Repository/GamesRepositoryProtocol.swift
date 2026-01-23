//
//  GamesRepositoryProtocol.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 11/01/26.
//

import Foundation

public protocol GamesRepositoryProtocol {
  func getGameList(completion: @escaping (Result<[Game], Error>) -> Void)
  func getDetailGame(id: Int, completion: @escaping (Result<GameDetail?, Error>) -> Void)
}
