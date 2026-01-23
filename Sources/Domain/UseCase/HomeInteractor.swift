//
//  HomeInteractor.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 02/12/24.
//

import Foundation

public protocol HomeUseCase {
  func getGameList(completion: @escaping (Result<[Game], Error>) -> Void)
}

public final class HomeInteractor: HomeUseCase {
  private let repository: GamesRepositoryProtocol
  public init(repository: GamesRepositoryProtocol) {
    self.repository = repository
  }
  
  public func getGameList(completion: @escaping (Result<[Game], Error>) -> Void) {
    repository.getGameList(completion: { result in
      completion(result)
    })
  }
}
