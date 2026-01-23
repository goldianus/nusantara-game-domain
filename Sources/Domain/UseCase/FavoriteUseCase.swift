//
//  FavoriteUseCase.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 27/12/25.
//

import Foundation

public protocol FavoriteUseCase {
  func getFavoriteGames(completion: @escaping (Result<[Game], Error>) -> Void)
  func addFavoriteGame(_ game: Game, completion: @escaping (Result<Void, Error>) -> Void)
  func removeFavoriteGame(id: Int, completion: @escaping (Result<Void, Error>) -> Void)
  func isFavorite(id: Int, completion: @escaping (Result<Bool, Error>) -> Void)
}

public final class FavoriteInteractor: FavoriteUseCase {
  private let repository: FavoriteRepositoryProtocol
  
  public init(repository: FavoriteRepositoryProtocol) {
    self.repository = repository
  }
  
  public func getFavoriteGames(completion: @escaping (Result<[Game], Error>) -> Void) {
    repository.getFavoriteGames { result in
      completion(result)
    }
  }
  
  public func addFavoriteGame(_ game: Game, completion: @escaping (Result<Void, Error>) -> Void) {
    repository.addFavoriteGame(game) { result in
      completion(result)
    }
  }
  
  public func removeFavoriteGame(id: Int, completion: @escaping (Result<Void, Error>) -> Void) {
    repository.removeFavoriteGame(id: id) { result in
      completion(result)
    }
  }
  
  public func isFavorite(id: Int, completion: @escaping (Result<Bool, Error>) -> Void) {
    repository.isFavorite(id: id) { result in
      completion(result)
    }
  }
}
