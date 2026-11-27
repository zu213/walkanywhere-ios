//
//  OnboardingCarousel.swift
//  walkanywhere
//
//  Created by Zachary Upstone on 26/11/2026.
//

import SwiftUI

struct OnboardingCarouselView: View {
  @State var currentScreen: Int = 0
  private var carouselScreens: [OnboardingViewData]
  
  init() {
    self.currentScreen = 0
    self.carouselScreens = [
      OnboardingViewData(imagePath: "ios_onboarding_1_no_main_route", title: "Getting Started", content: "Navigate to the routes page to create a route"),
      OnboardingViewData(imagePath: "ios_onboarding_2_add_route", title: "Create A Route", content: "Pree the + icon to start creating a route"),
      OnboardingViewData(imagePath: "ios_onboarding_3_set_main_route", title: "Favourite A Route", content: "Press the heart icon to select a route to walk")
    ]
  }
  
  var body: some View {
    OnboardingView(currentScreen: $currentScreen, onboardingViewData: carouselScreens[currentScreen], lastScreen: currentScreen >= carouselScreens.count - 1)
    HStack {
      ForEach(0..<carouselScreens.count, id: \.self) { i in
        Image(systemName: currentScreen == i ? "circle.fill" : "circle")
      }
    }
    .padding(.top, 10)
  }
  
  struct OnboardingViewData {
    let imagePath: String
    let title: String
    let content: String
  }
  
  struct OnboardingView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var currentScreen: Int
    
    let onboardingViewData: OnboardingViewData
    let lastScreen: Bool
    
    var body: some View {
      VStack {
        Text(onboardingViewData.title)
          .font(.title)
          .padding(.bottom, 10)
        
        ZStack {
          HStack {
            if currentScreen != 0 {
              Image(systemName: "chevron.left")
                .font(.system(size: 30))
            } else {
              Spacer()
                .frame(width: 30)
            }
            Image(onboardingViewData.imagePath)
              .resizable()
              .scaledToFit()
            if !lastScreen{
              Image(systemName: "chevron.right")
              .font(.system(size: 30))
            } else {
              Spacer()
                .frame(width: 30)
            }
          }
          
          HStack {
            Color.clear
              .contentShape(Rectangle())
              .onTapGesture {
                previousScreen()
              }
            Color.clear
              .contentShape(Rectangle())
              .onTapGesture {
                nextScreen()
              }
          }
        }
        .containerRelativeFrame(.vertical) { height, _ in height * 3/5 }
        Text(onboardingViewData.content)
          .padding(.all, 10)
      }
      
      
      Button(action: nextScreen , label: {
        Text(lastScreen ? "Exit" : "Next")
          .padding(.all, 10)
          .font(.headline)
      })
      .padding(.all, 2)
      .buttonStyle(.borderedProminent)
    }
    
    private var nextScreen: () -> Void {
      {
        if lastScreen {
          dismiss()
        } else {
          currentScreen += 1
        }
      }
    }
    
    private var previousScreen: () -> Void {
      {
        if currentScreen > 0 {
          currentScreen -= 1
        }
      }
    }

    
  }
}

#Preview {
  OnboardingCarouselView()
}
