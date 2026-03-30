//
//  Helper.swift
//  ManageUsers
//
//  Created by Ringo Wathelet on 2026/03/23.
//
import SwiftUI

extension View {
    
  func onMac(_ block: (Self) -> some View) -> some View {
    #if os(macOS)
      return block(self)
    #else
      return self
    #endif
  }
    
}


