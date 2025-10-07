//
//  ViewController.swift
//  TravelJournal
//
//  Created by Breno Marques on 07/10/25.
//

import UIKit
import MapKit

class ViewController: UIViewController {
    
    let mapView = MKMapView()

    override func viewDidLoad() {
        super.viewDidLoad()
        configureMapView()
    }
    
    
    private func configureMapView() {
        mapView.frame = view.bounds
        mapView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(mapView)
        
        let coordinate = CLLocationCoordinate2D(latitude: -15.7942, longitude: -47.8822)
        let region = MKCoordinateRegion(center: coordinate, span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
        mapView.setRegion(region, animated: true)
        
        let annotation = MKPointAnnotation()
        annotation.title = "Rodoviária do Plano"
        annotation.subtitle = "Brasília - DF"
        annotation.coordinate = coordinate
        mapView.addAnnotation(annotation)
    }
    
}

