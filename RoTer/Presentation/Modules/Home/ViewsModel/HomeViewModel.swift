//
//  HomeViewModel.swift
//  RoTer
//
//  Created by Andri on 17/06/26.
//

import Foundation
import RxSwift
import RxRelay

// MARK: - UI Contract
protocol HomeViewModelInput {
    func viewDidLoad()
    func didTapActiveOrders()
    func didTapLowStock()
}

protocol HomeViewModelOutput {
    var activeOrdersText: BehaviorRelay<String> { get }
    var lowStockText: BehaviorRelay<String> { get }
    var isLoading: BehaviorRelay<Bool> { get }
    var errorEvent: PublishSubject<String> { get }
}

protocol HomeViewModelType {
    var inputs: HomeViewModelInput { get }
    var outputs: HomeViewModelOutput { get }
}

// MARK: - Navigator Protocol
protocol HomeNavigatorProtocol: AnyObject {
    func navigateToActiveOrders()
    func navigateToLowStock()
}

// MARK: - ViewModel Implementation
final class HomeViewModel: HomeViewModelType, HomeViewModelInput, HomeViewModelOutput {
    
    var inputs: HomeViewModelInput { return self }
    var outputs: HomeViewModelOutput { return self }
    
    // Outputs
    let activeOrdersText = BehaviorRelay<String>(value: "Memuat...")
    let lowStockText = BehaviorRelay<String>(value: "Memuat...")
    let isLoading = BehaviorRelay<Bool>(value: false)
    let errorEvent = PublishSubject<String>()
    
    private let navigator: HomeNavigatorProtocol
    private let disposeBag = DisposeBag()
    
    // Injeksi Navigator (dan UseCases nantinya di sini)
    init(navigator: HomeNavigatorProtocol) {
        self.navigator = navigator
    }
    
    // MARK: - Inputs
    func viewDidLoad() {
        fetchDashboardSummary()
    }
    
    func didTapActiveOrders() {
        // ViewModel tidak push VC, tapi mendelegasikan ke Navigator
        navigator.navigateToActiveOrders()
    }
    
    func didTapLowStock() {
        navigator.navigateToLowStock()
    }
    
    // MARK: - Private Methods
    private func fetchDashboardSummary() {
        isLoading.accept(true)
        
        // TODO: Ganti dengan pemanggilan UseCase dari layer Domain
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            self.isLoading.accept(false)
            
            // Dummy data sesuai spesifikasi PRD Beranda
            self.activeOrdersText.accept("5 Pesanan Aktif")
            self.lowStockText.accept("3 Bahan Hampir Habis")
        }
    }
}
