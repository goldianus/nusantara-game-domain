//
//  DetailUseCase.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 02/12/24.
//

import Foundation

public protocol DetailUseCase {
  func getDetailGame(id: Int, completion: @escaping (Result<GameDetail?, Error>) -> Void)
}

public final class DetailInteractor: DetailUseCase {
  private let repository: GamesRepositoryProtocol
  public init(repository: GamesRepositoryProtocol) {
    self.repository = repository
  }
  
  public func getDetailGame(id: Int, completion: @escaping (Result<GameDetail?, Error>) -> Void) {
    repository.getDetailGame(id: id, completion: { result in
      completion(result)
    })
  }
}
