//
//  MultiEdit.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/18/23.
//

import Foundation
import SwiftUI

///NOTE: Taken from https://kobachi.jp/posts/2023/swiftui-editmode-macos.html

#if os(macOS)
public enum EditMode:Equatable, Hashable {
    
    case active /// The user can edit the view content.
    case inactive /// The user can’t edit the view content.
    case transient /// The view is in a temporary edit mode.
    
    /// Indicates whether a view is being edited. This property returns `true` if the mode is something other than inactive.
    public var isEditing: Bool {
      self != .inactive
    }
}

/// Sets the environment key
private struct EditModeEnvironmentKey: EnvironmentKey {
  static var defaultValue: Binding<EditMode>?
}

extension EnvironmentValues {
    
  public var editMode: Binding<EditMode>? { /// An indication of whether the user can edit the contents of a view associated with this environment.
    get { self[EditModeEnvironmentKey.self] }
    set { self[EditModeEnvironmentKey.self] = newValue }
  }
}
#endif

extension Optional where Wrapped == Binding<EditMode> {

  /// Convenience property so call sites can use a clean `editMode.isEditing` instead of the
  /// ugly boilerplate `editMode?.wrappedValue.isEditing == true`.
  public var isEditing: Bool {
    self?.wrappedValue.isEditing == true
  }
}

extension EditMode {

  public mutating func toggle() { /// Toggles the edit mode between `.inactive` and `.active`.
    switch self {
    case .inactive: self = .active
    case .active: self = .inactive
    case .transient: break
#if os(iOS)
    @unknown default: break
#endif
    }
  }
}
