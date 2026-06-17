//
//  Coordinator.swift
//  RoTer
//
//  Created by Andri on 12/06/26.
//

import UIKit

protocol Coordinator: AnyObject {
    var childCoordinators: [Coordinator] { get set }
    var navigationController: UINavigationController { get set }
    
    func start()
}
