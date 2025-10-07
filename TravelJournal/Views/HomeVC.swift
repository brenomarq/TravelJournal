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

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupLayout()
        configureMap()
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
    
}

