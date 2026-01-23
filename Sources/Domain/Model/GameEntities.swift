//
//  GameEntities.swift
//  NusantaraGame
//
//  Created by Goldianus Solangius on 11/01/26.
//

import Foundation

// MARK: - Shared Domain Entities

public struct PlatformInfo: Equatable, Codable {
  public let id: Int
  public let name: String
  public let slug: String

  public init(id: Int, name: String, slug: String) {
    self.id = id
    self.name = name
    self.slug = slug
  }
}

public struct GenreInfo: Equatable, Codable {
  public let id: Int
  public let name: String
  public let slug: String

  public init(id: Int, name: String, slug: String) {
    self.id = id
    self.name = name
    self.slug = slug
  }
}

public struct DeveloperInfo: Equatable, Codable {
  public let id: Int
  public let name: String
  public let slug: String

  public init(id: Int, name: String, slug: String) {
    self.id = id
    self.name = name
    self.slug = slug
  }
}

public struct PublisherInfo: Equatable, Codable {
  public let id: Int
  public let name: String
  public let slug: String

  public init(id: Int, name: String, slug: String) {
    self.id = id
    self.name = name
    self.slug = slug
  }
}

public struct EsrbRatingInfo: Equatable, Codable {
  public let id: Int
  public let name: String
  public let slug: String

  public init(id: Int, name: String, slug: String) {
    self.id = id
    self.name = name
    self.slug = slug
  }
}
