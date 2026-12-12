//
//  SettingsView.swift
//  walkanywhere
//
//  Created by Zachary Upstone on 25/10/2026.
//

import SwiftUI

struct SettingsView: View {
  var routeManager: RouteManager
  
  var body: some View {
    ZStack(alignment: .top) {
      List {
        Section {
          SettingsTableItem(buttonTitle: "Delete All Records", buttonIcon: "trash", buttonAction: ButtonAction.deleteAllItems, routeManager: routeManager)
        }
//        Section {
//          SettingsTableItem(buttonTitle: "Buy Me A Coffee", buttonIcon: "cup.and.heat.waves", buttonAction: ButtonAction.url(url: "https://buymeacoffee.com/zachupstone"))
//        }
        Section {
          SettingsTableItem(buttonTitle: "Privacy Policy", buttonIcon: "long.text.page.and.pencil", buttonAction: ButtonAction.url(url: "https://zachupstone.com/#/walkanywhere-app"))
        }
        Section {
          SettingsTableItem(buttonTitle: "Show Onboarding Screens", buttonIcon: "rectangle.stack", buttonAction: ButtonAction.showOnboarding)
        }
      }
      .listStyle(.plain)
    }
    .navigationTitle("Settings")
  }

  private func colorForRoute(index: Int) -> Color {
    let colors: [Color] = [.blue, .green, .purple, .orange, .pink, .indigo, .teal, .cyan]
    return colors[index % colors.count]
  }
  
  struct SettingsTableItem: View {
    let buttonTitle: String
    let buttonIcon: String
    let buttonAction: ButtonAction
    var routeManager: RouteManager? = nil
    @State private var deleteRecordsRequest = false
    @State var showingOnboardingCarousel = false
    
    var body: some View {
      HStack {
        Button(action: getButtonAction(buttonAction: buttonAction)) {
          HStack {
            Label {
              Text(buttonTitle)
            } icon: {
              Image(systemName: buttonIcon)
                .foregroundStyle(.black)
            }
          }
        }
        .buttonStyle(.automatic)
      }
      .padding(.vertical, 10)
      .alert("Delete All Records", isPresented: $deleteRecordsRequest) {
        Button(role: .destructive) {
          routeManager?.deleteAllRoutes()
        } label: {
            Text("Delete")
        }
      }
      .sheet(isPresented: $showingOnboardingCarousel) {
        OnboardingCarouselView()
      }
    }
    
    func getButtonAction(buttonAction: ButtonAction) -> () -> Void {
      switch buttonAction {
      case .url(let url):
        return {
          if let processedUrl = URL(string: url) {
            UIApplication.shared.open(processedUrl)
          }
        }
      case .deleteAllItems:
        return {
          deleteRecordsRequest = true
        }
      case .showOnboarding:
        return {
          showingOnboardingCarousel = true
        }
      }
    }
  }

  enum ButtonAction {
    case url(url: String)
    case deleteAllItems
    case showOnboarding
  }
}

#Preview {
  let routeManager = RouteManager()
  SettingsView(routeManager: routeManager)
}
