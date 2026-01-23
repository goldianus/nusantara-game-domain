//
//  GameDetail.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 11/01/26.
//

import Foundation

// MARK: - GameDetail Domain Model

public struct GameDetail: Identifiable, Equatable, Codable {
  public let id: Int
  public let slug: String
  public let name: String
  public let nameOriginal: String
  public let description: String
  public let descriptionRaw: String
  public let released: String
  public let backgroundImage: String
  public let backgroundImageAdditional: String?
  public let rating: Double
  public let ratingTop: Int
  public let metacritic: Int?
  public let website: String?
  public let platforms: [PlatformInfo]
  public let genres: [GenreInfo]
  public let developers: [DeveloperInfo]
  public let publishers: [PublisherInfo]
  public let esrbRating: EsrbRatingInfo?
  
  public init(
    id: Int,
    slug: String,
    name: String,
    nameOriginal: String,
    description: String,
    descriptionRaw: String,
    released: String,
    backgroundImage: String,
    backgroundImageAdditional: String?,
    rating: Double,
    ratingTop: Int,
    metacritic: Int?,
    website: String?,
    platforms: [PlatformInfo],
    genres: [GenreInfo],
    developers: [DeveloperInfo],
    publishers: [PublisherInfo],
    esrbRating: EsrbRatingInfo?
  ) {
    self.id = id
    self.slug = slug
    self.name = name
    self.nameOriginal = nameOriginal
    self.description = description
    self.descriptionRaw = descriptionRaw
    self.released = released
    self.backgroundImage = backgroundImage
    self.backgroundImageAdditional = backgroundImageAdditional
    self.rating = rating
    self.ratingTop = ratingTop
    self.metacritic = metacritic
    self.website = website
    self.platforms = platforms
    self.genres = genres
    self.developers = developers
    self.publishers = publishers
    self.esrbRating = esrbRating
  }
}

// MARK: - Convenience Methods
public extension GameDetail {
  func getPlatformNames() -> [String] {
    return platforms.map { $0.name }
  }
  
  func getPlatformNamesString() -> String {
    return platforms.map { $0.name }.joined(separator: ", ")
  }
  
  func getGenreNames() -> [String] {
    return genres.map { $0.name }
  }
  
  func getDeveloperNames() -> [String] {
    return developers.map { $0.name }
  }
  
  func getPublisherNames() -> [String] {
    return publishers.map { $0.name }
  }
  
  func getParsedDescription() -> String {
    if let attributed = try? AttributedString(markdown: description) {
      return String(attributed.characters)
    }
    
    return descriptionRaw.isEmpty ? "Description not available" : descriptionRaw
  }
}
