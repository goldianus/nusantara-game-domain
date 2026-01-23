//
//  FavoriteRepositoryProtocol.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 27/12/25.
//

import Foundation

public protocol FavoriteRepositoryProtocol {
  func getFavoriteGames(completion: @escaping (Result<[Game], Error>) -> Void)
  func addFavoriteGame(_ game: Game, completion: @escaping (Result<Void, Error>) -> Void)
  func removeFavoriteGame(id: Int, completion: @escaping (Result<Void, Error>) -> Void)
  func isFavorite(id: Int, completion: @escaping (Result<Bool, Error>) -> Void)
}

