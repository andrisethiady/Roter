//
//  HomeViewController.swift
//  RoTer
//
//  Created by Andri on 10/04/26.
//

import UIKit
import RxSwift
import RxCocoa

class HomeViewController: UIViewController {
    private let viewModel: HomeViewModel
    
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        // Menggunakan .xib secara eksplisit
        super.init(nibName: "HomeViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented. Gunakan custom init.")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
     
    }
    
    private func bindViewModel() {
        // Ingat untuk SELALU menggunakan [weak self] pada closure binding
        viewModel.state = { [weak self] state in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.render(state)
            }
        }
    }
    
    private func render(_ state: HomeViewState) {
        switch state {
        case .loading:
            // Tampilkan UI skeleton / loading indicator
//            titleLabel.text = "Memuat data..."
//            activeOrdersLabel.text = "-"
//            lowStockLabel.text = "-"
            
        case .success(let activeOrders, let lowStockItems):
//            titleLabel.text = "Ringkasan Hari Ini"
//            activeOrdersLabel.text = "Pesanan Aktif: \(activeOrders)"
//            lowStockLabel.text = "Stok Menipis: \(lowStockItems)"
            
        case .error(let message):
            // Handle error, tampilkan alert/snackbar
            print("Error: \(message)")
        }
    }
}

