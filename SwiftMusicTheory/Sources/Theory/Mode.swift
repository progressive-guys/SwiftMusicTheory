import os

public struct Mode: Sendable {

  public let root: Note
  public let scale: Scale
  public let notes: [Note]
  public let names: [String]
  public let chords: [Chord]
  public let shortName: String

  public init(
    root: Note,
    scale: Scale
  ) {
    self.scale = scale
    self.root = root
    self.notes = scale.degrees.map { degree in root + degree.intervalFromRoot }
    self.shortName = scale.degrees.first?.shortName ?? ""
    self.names = scale.degrees.first?.modeNames ?? []

    self.chords = notes.enumerated().flatMap { noteIndex, note in
      let triads = scale.degrees[noteIndex].triads
      return triads.map { Chord(triad: $0, root: note) }
    }
  }

  public var relativeModes: [Mode] {
    notes.compactMap(relativeMode)
  }

  public var parallelModes: [Mode] {
    scale.degrees.indices.map(parallelMode)
  }

  public func parallelMode(at scaleDegree: Int) -> Mode {
    Mode(root: root, scale: scale.shifted(at: scaleDegree))
  }

  public func relativeMode(at scaleDegree: Int) -> Mode {
    Mode(root: notes[scaleDegree - 1], scale: scale.shifted(at: scaleDegree - 1))
  }

  public func relativeMode(at note: Note) -> Mode? {
    guard
      let noteIndex = notes.firstIndex(of: note)
    else {
      TheoryLog.warning("There is no \(note) in \(self)")
      return nil
    }

    return relativeMode(at: noteIndex + 1)
  }

  public func degree(under note: Note) -> Scale.Degree? {
    guard let noteIndex = notes.firstIndex(of: note) else {
      TheoryLog.warning("There is no \(note) in \(self)")
      return nil
    }

    return scale.degrees[noteIndex]
  }
}

extension Mode: CustomStringConvertible {

  public var title: String {
    "\(root) \(shortName)"
  }

  public var description: String {
    title
  }
}

extension Mode: Equatable, Hashable { }

extension Mode {
  public func at(root note: Note) -> Mode {
    Mode(root: note, scale: self.scale)
  }
}
