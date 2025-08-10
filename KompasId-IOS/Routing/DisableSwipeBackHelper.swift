//
//  DisableSwipeBackHelper.swift
//  Coop-Member
//
//  Created by Enrico Maricar on 26/07/25.
//

import SwiftUI

struct DisableSwipeBackHelper: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> some UIViewController {
        let controller = UIViewController()
        DispatchQueue.main.async {
            controller.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
            controller.navigationController?.interactivePopGestureRecognizer?.delegate = nil
        }
        return controller
    }

    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        DispatchQueue.main.async {
            uiViewController.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
            uiViewController.navigationController?.interactivePopGestureRecognizer?.delegate = nil
        }
    }
}
