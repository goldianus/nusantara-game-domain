//
//  Game.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 11/01/26.
//

import Foundation

// MARK: - Game Domain Model

public struct Game: Identifiable, Equatable, Codable {
  public let id: Int
  public let slug: String
  public let name: String
  public let released: String
  public let backgroundImage: String
  public let rating: Double
  public let ratingTop: Int
  public let metacritic: Int?
  public let platforms: [PlatformInfo]
  public let genres: [GenreInfo]
  
  public init(
    id: Int,
    slug: String,
    name: String,
    released: String,
    backgroundImage: String,
    rating: Double,
    ratingTop: Int,
    metacritic: Int?,
    platforms: [PlatformInfo],
    genres: [GenreInfo]
  ) {
    self.id = id
    self.slug = slug
    self.name = name
    self.released = released
    self.backgroundImage = backgroundImage
    self.rating = rating
    self.ratingTop = ratingTop
    self.metacritic = metacritic
    self.platforms = platforms
    self.genres = genres
  }
}

// MARK: - Convenience Methods
public extension Game {
  func getPlatformNames() -> [String] {
    return platforms.map { $0.name }
  }
  
  func getPlatformNamesString() -> String {
    return platforms.map { $0.name }.joined(separator: ", ")
  }
  
  func getGenreNames() -> [String] {
    return genres.map { $0.name }
  }
}
