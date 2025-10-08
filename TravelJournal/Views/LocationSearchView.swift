//
//  LocationSearchView.swift
//  TravelJournal
//
//  Created by Breno Marques on 07/10/25.
//

import UIKit
import MapKit

protocol LocationSearchViewDelegate: AnyObject {
    func didSelectLocation(_ mapItem: MKMapItem)
    func didSelectToDrawRoute(to mapItem: MKMapItem)
}

class LocationSearchView: UIView, UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate {

    weak var delegate: LocationSearchViewDelegate?

    private let searchBar = UISearchBar()
    private let tableView = UITableView()
    private var searchResults: [MKMapItem] = []
    private let searchCompleter = MKLocalSearchCompleter()
    private let searchRegion: MKCoordinateRegion?

    init(region: MKCoordinateRegion?) {
        self.searchRegion = region
        super.init(frame: .zero)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    
    private func setupView() {
        backgroundColor = .systemBackground

        searchBar.placeholder = "Buscar locais..."
        searchBar.delegate = self

        tableView.delegate = self
        tableView.dataSource = self

        addSubview(searchBar)
        addSubview(tableView)

        searchBar.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: trailingAnchor),

            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    
    // MARK: - Busca
    public func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let query = searchBar.text, !query.isEmpty else { return }

        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query

        if let region = searchRegion {
            request.region = region
        }

        let search = MKLocalSearch(request: request)
        search.start { [weak self] response, error in
            guard let self = self, let response = response else { return }
            self.searchResults = response.mapItems
            self.tableView.reloadData()
        }

        searchBar.resignFirstResponder()
    }

    
    // MARK: - TableView
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return searchResults.count
    }

    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        let item = searchResults[indexPath.row]
        cell.textLabel?.text = item.name
        cell.detailTextLabel?.text = item.location.description
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedItem = searchResults[indexPath.row]
        delegate?.didSelectLocation(selectedItem)
        delegate?.didSelectToDrawRoute(to: selectedItem)
    }
}
