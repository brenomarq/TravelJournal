//
//  ViewController.swift
//  TravelJournal
//
//  Created by Breno Marques on 07/10/25.
//

import UIKit
import MapKit

class HomeVC: UIViewController {
    
    private let mapView = CustomMapView()
    private let searchButton = UIButton(type: .system)
    private let drawRouteButton = UIButton(type: .system)
    private let buttonStackView = UIStackView()
    
    var destination: CLLocationCoordinate2D?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupLayout()
        configureMap()
        setupButtons()
        setupStackView()
    }
    
    
    private func setupLayout() {
        view.addSubview(mapView)
        mapView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.topAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    
    private func configureMap() {
        let coordinate = CLLocationCoordinate2D(latitude: -15.7942, longitude: -47.8822)
        
        mapView.configureRegion(latitude: -15.7942, longitude: -47.8822)
        mapView.addAnnotation(
            title: "Rodoviária",
            subtitle: "Brasília - DF",
            coordinate: coordinate
        )
    }
    
    
    private func setupButtons() {
        [searchButton, drawRouteButton].forEach { button in
            button.backgroundColor = .systemBlue
            button.tintColor = .white
            button.layer.cornerRadius = 12
            button.titleLabel?.font = .boldSystemFont(ofSize: 16)
        }
        
        searchButton.setTitle("Buscar locais", for: .normal)
        drawRouteButton.setTitle("Mostrar rota", for: .normal)
        
        searchButton.addTarget(self, action: #selector(openSearchView), for: .touchUpInside)
        drawRouteButton.addTarget(self, action: #selector(drawRoute), for: .touchUpInside)
    }
    
    
    private func setupStackView() {
        buttonStackView.axis = .horizontal
        buttonStackView.alignment = .fill
        buttonStackView.distribution = .fillEqually
        buttonStackView.spacing = 20
        
        buttonStackView.addArrangedSubview(searchButton)
        buttonStackView.addArrangedSubview(drawRouteButton)
        
        view.addSubview(buttonStackView)
        buttonStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            buttonStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            buttonStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            buttonStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            buttonStackView.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    
    @objc private func openSearchView() {
        let searchVC = UIViewController()
        let searchView = LocationSearchView(region: mapView.mapView.region)
        searchView.delegate = self
        searchVC.view = searchView
        searchVC.modalPresentationStyle = .pageSheet
        if let sheet = searchVC.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
        }
        
        present(searchVC, animated: true)
    }
    
    
    @objc private func drawRoute() {
        guard let destination = destination else {
            let alert = UIAlertController(
                title: "Atenção",
                message: "Selecione um local antes de traçar a rota.",
                preferredStyle: .alert
            )
            
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }
        
        mapView.drawRoute(to: destination)
    }
    
}

extension HomeVC: LocationSearchViewDelegate {
    
    func didSelectLocation(_ mapItem: MKMapItem) {
        dismiss(animated: true)
        
        let coordinate = mapItem.location.coordinate
        mapView.addAnnotation(
            title: mapItem.name ?? "Local encontrado",
            subtitle: mapItem.address?.shortAddress,
            coordinate: CLLocationCoordinate2D(
                latitude: coordinate.latitude, longitude: coordinate.longitude
            )
        )
        mapView.configureRegion(latitude: coordinate.latitude, longitude: coordinate.longitude, delta: Global.delta)
        
        self.destination = coordinate
    }
    
}

