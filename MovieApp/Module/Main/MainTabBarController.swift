//
//  MainTabBarController.swift
//  MovieApp
//
//  Created by Devang Parmar on 14/04/26.
//

import UIKit
import SwiftUI

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        setupObservers()
        setupAppearance()
    }

    private func setupAppearance() {
        view.backgroundColor = UIColor(named: "AppBackground")!
        
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = UIColor(named: "AppBackground")!
        tabBarAppearance.shadowColor = .clear
        
        tabBar.standardAppearance = tabBarAppearance
        
        let navAppearance = UINavigationBarAppearance()
        navAppearance.configureWithOpaqueBackground()
        navAppearance.backgroundColor = UIColor(named: "AppBackground")!
        navAppearance.shadowColor = .clear
        navAppearance.titleTextAttributes = [.foregroundColor: UIColor(named: "PrimaryText")!]
        
        UINavigationBar.appearance().standardAppearance = navAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navAppearance
        UINavigationBar.appearance().compactAppearance = navAppearance
    }

    private func setupObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleSearchSwitch(_:)),
            name: .switchToSearch,
            object: nil
        )
    }

    @objc private func handleSearchSwitch(_ notification: Notification) {
        guard let query = notification.object as? String else { return }
        
        self.selectedIndex = 1
        
        if let nav = viewControllers?[1] as? UINavigationController,
           let searchVC = nav.viewControllers.first as? SearchViewController {
            searchVC.updateSearchQuery(query)
        }
    }

    private func setupTabs() {
        let homeVC = UIHostingController(
            rootView: HomeView()
        )
        homeVC.view.backgroundColor = UIColor(named: "AppBackground")!

        homeVC.tabBarItem = UITabBarItem(
            title: "Home",
            image: UIImage(systemName: "house"),
            tag: 0
        )

        let searchVC = UINavigationController(
            rootViewController: SearchViewController()
        )

        searchVC.tabBarItem = UITabBarItem(
            title: "Search",
            image: UIImage(systemName: "magnifyingglass"),
            tag: 1
        )
        
        let detailVC = UIHostingController(
            rootView: WatchListView()
        )
        detailVC.view.backgroundColor = UIColor(named: "AppBackground")!

        detailVC.tabBarItem = UITabBarItem(
            title: "Watch List",
            image: UIImage(systemName: "bookmark"),
            tag: 3
        )

        viewControllers = [homeVC, searchVC, detailVC]
    }
}

extension Notification.Name {
    static let switchToSearch = Notification.Name("SwitchToSearch")
}
