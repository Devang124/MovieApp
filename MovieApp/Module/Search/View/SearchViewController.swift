//
//  SearchViewController.swift
//  MovieApp
//
//  Created by Devang Parmar on 14/04/26.
//

import UIKit
import Combine
import SwiftUI

class SearchViewController: UIViewController {

    private let viewModel = SearchViewModel()
    private var cancellables = Set<AnyCancellable>()

    private let searchBar: UISearchBar = {
        let sb = UISearchBar()
        sb.placeholder = "Search"
        sb.searchBarStyle = .minimal
        sb.barStyle = .default
        return sb
    }()
    
    private let tableView: UITableView = {
        let tv = UITableView()
        tv.backgroundColor = .clear
        tv.separatorStyle = .none
        tv.register(SearchMovieCell.self, forCellReuseIdentifier: SearchMovieCell.reuseIdentifier)
        return tv
    }()
    
    private let emptyStateImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "magnifyingglass.circle")
        iv.contentMode = .scaleAspectFit
        iv.tintColor = UIColor(named: "SecondaryText")
        return iv
    }()
    
    private let emptyStateTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "We Are Sorry, We Can Not Find The Movie :("
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = UIColor(named: "PrimaryText")
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let emptyStateSubtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Find your movie by Type title, categories, years, etc"
        label.font = .systemFont(ofSize: 14)
        label.textColor = UIColor(named: "SecondaryText")
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let emptyStateContainer: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = 16
        sv.alignment = .center
        sv.isHidden = true
        return sv
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let ai = UIActivityIndicatorView(style: .medium)
        ai.hidesWhenStopped = true
        return ai
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(named: "AppBackground")
        navigationItem.title = "Search"
        
        let infoButton = UIBarButtonItem(image: UIImage(systemName: "info.circle"), style: .plain, target: nil, action: nil)
        navigationItem.rightBarButtonItem = infoButton
        
        view.addSubview(searchBar)
        view.addSubview(tableView)
        view.addSubview(activityIndicator)
        view.addSubview(emptyStateContainer)
        
        emptyStateContainer.addArrangedSubview(emptyStateImageView)
        emptyStateContainer.addArrangedSubview(emptyStateTitleLabel)
        emptyStateContainer.addArrangedSubview(emptyStateSubtitleLabel)
        
        searchBar.delegate = self
        tableView.dataSource = self
        tableView.delegate = self
        
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        emptyStateContainer.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
            
            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            emptyStateContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 40),
            emptyStateContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            emptyStateContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            
            emptyStateImageView.widthAnchor.constraint(equalToConstant: 100),
            emptyStateImageView.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
    
    private func setupBindings() {
        viewModel.$movies
            .combineLatest(viewModel.$searchText)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] movies, searchText in
                self?.tableView.reloadData()
                
                let shouldShowEmptyState = !searchText.isEmpty && movies.isEmpty
                self?.emptyStateContainer.isHidden = !shouldShowEmptyState
                self?.tableView.isHidden = shouldShowEmptyState
            }
            .store(in: &cancellables)
            
        viewModel.$isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoading in
                if isLoading {
                    self?.activityIndicator.startAnimating()
                    self?.emptyStateContainer.isHidden = true
                } else {
                    self?.activityIndicator.stopAnimating()
                }
            }
            .store(in: &cancellables)
    }
    
    func updateSearchQuery(_ query: String) {
        searchBar.text = query
        viewModel.searchText = query
    }
}

extension SearchViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.searchText = searchText
    }
}

extension SearchViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: SearchMovieCell.reuseIdentifier, for: indexPath) as? SearchMovieCell else {
            return UITableViewCell()
        }
        let movie = viewModel.movies[indexPath.row]
        cell.configure(with: movie)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let movie = viewModel.movies[indexPath.row]
        let detailView = MovieDetailView(movie: movie)
        let hostingController = UIHostingController(rootView: detailView)
        navigationController?.pushViewController(hostingController, animated: true)
    }
}
