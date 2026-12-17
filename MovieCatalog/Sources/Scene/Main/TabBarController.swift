//
//  TabBarController.swift
//  MovieCatalog
//
//  Created by валентин горин on 08.10.2025.
//

import UIKit

final class TabBarController: UITabBarController {

    init() {
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init has not been realized")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        setup()
    }

    private func setup() {
        setupTabs()
        setupAppearance()
    }

    private func setupTabs() {
        let mainVC = MainViewController()
        mainVC.tabBarItem = UITabBarItem(
            title: "Главное",
            image: UIImage(named: "television_icon"),
            selectedImage: UIImage(named: "television_icon")
        )

        let collectionsVC = CollectionsViewController()
        collectionsVC.tabBarItem = UITabBarItem(
            title: "Коллекции",
            image: UIImage(named: "star_icon"),
            selectedImage: UIImage(named: "star_icon")
        )

        let profileVC = ProfileViewController()
        profileVC.tabBarItem = UITabBarItem(
            title: "Профиль",
            image: UIImage(named: "person_icon"),
            selectedImage: UIImage(named: "person_icon")
        )

        viewControllers = [mainVC, collectionsVC, profileVC]
        selectedIndex = 0
    }

    private func setupAppearance() {
        tabBar.tintColor = UIColor(named: "mainOrangeColor")
        tabBar.unselectedItemTintColor = .mainGray
        tabBar.backgroundColor = .mainBar

        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .mainBar

        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
             .font: UIFont.systemFont(ofSize: 16, weight: .regular),
             .foregroundColor: UIColor.mainGray
        ]

        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
             .font: UIFont.systemFont(ofSize: 16, weight: .regular),
             .foregroundColor: UIColor(named: "mainOrangeColor") ?? .orange
        ]

         tabBar.standardAppearance = appearance
    }
}
