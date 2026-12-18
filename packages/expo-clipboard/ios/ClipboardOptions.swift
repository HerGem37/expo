// Copyright 2018-present 650 Industries. All rights reserved.

import ExpoModulesCore

// Stays a `@Field` record: the DSL `imageOptions` prop of the paste button gets the value as a native dictionary, and a
// `@Record` type converts only from JavaScript values. It still works as a `@JS` argument of `getImageAsync`.
internal struct GetImageOptions: Record {
  @Field("format")
  var imageFormat: ImageFormat = .jpeg

  @Field
  var jpegQuality: Double = 1.0
}

internal enum ImageFormat: String, Enumerable {
  case jpeg
  case png

  func getMimeType() -> String {
    switch self {
    case .jpeg:
      return "image/jpeg"
    case .png:
      return "image/png"
    }
  }
}

@Record
internal struct GetStringOptions {
  var preferredFormat: StringFormat = .plainText
}

@Record
internal struct SetStringOptions {
  var inputFormat: StringFormat = .plainText
  var localOnly: Bool = false
  var expiresAt: Double?
}

@Record
internal struct SetImageOptions {}

internal enum StringFormat: String, Enumerable {
  case plainText
  case html
}
