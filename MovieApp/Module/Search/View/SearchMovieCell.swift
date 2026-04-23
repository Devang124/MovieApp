//
//  SearchMovieCell.swift
//  MovieApp
//
//  Created by Devang Parmar on 14/04/26.
//

import UIKit

class SearchMovieCell: UITableViewCell {
    
    static let reuseIdentifier = "SearchMovieCell"
    
    private var imageTask: Task<Void, Never>?
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
        posterImageView.image = nil
    }
    
    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 16
        iv.backgroundColor = UIColor(named: "CardBackground")
        return iv
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.textColor = UIColor(named: "PrimaryText")
        label.numberOfLines = 2
        return label
    }()
    
    private let ratingLabel = IconLabelView(icon: "star", color: .systemOrange)
    private let genreLabel = IconLabelView(icon: "ticket", color: UIColor(named: "PrimaryText")!)
    private let yearLabel = IconLabelView(icon: "calendar", color: UIColor(named: "PrimaryText")!)
    private let durationLabel = IconLabelView(icon: "clock", color: UIColor(named: "PrimaryText")!)
    
    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = 6
        sv.alignment = .leading
        return sv
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(posterImageView)
        contentView.addSubview(stackView)
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(ratingLabel)
        stackView.addArrangedSubview(genreLabel)
        stackView.addArrangedSubview(yearLabel)
        stackView.addArrangedSubview(durationLabel)
        
        posterImageView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            posterImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            posterImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            posterImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            posterImageView.widthAnchor.constraint(equalToConstant: 100),
            posterImageView.heightAnchor.constraint(equalToConstant: 140),
            
            stackView.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 16),
            stackView.topAnchor.constraint(equalTo: posterImageView.topAnchor, constant: 4),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        ratingLabel.text = movie.displayRating
        genreLabel.text = movie.genre
        yearLabel.text = movie.releaseYear
        durationLabel.text = movie.duration
        imageTask?.cancel()
        self.posterImageView.image = nil
        
        imageTask = Task { @MainActor in
            if let cachedImage = await ImageCache.shared.getImage(forKey: movie.posterURL) {
                if !Task.isCancelled {
                    self.posterImageView.image = cachedImage
                }
            } else {
                if let url = URL(string: movie.posterURL) {
                    do {
                        let (data, _) = try await URLSession.shared.data(from: url)
                        if let image = UIImage(data: data), !Task.isCancelled {
                            await ImageCache.shared.setImage(image, forKey: movie.posterURL)
                            if !Task.isCancelled {
                                self.posterImageView.image = image
                            }
                        }
                    } catch { }
                }
            }
        }
    }
}

class IconLabelView: UIView {
    private let iconView = UIImageView()
    private let label = UILabel()
    
    var text: String? {
        get { label.text }
        set { label.text = newValue }
    }
    
    init(icon: String, color: UIColor) {
        super.init(frame: .zero)
        iconView.image = UIImage(systemName: icon)
        iconView.tintColor = color
        iconView.contentMode = .scaleAspectFit
        label.font = .systemFont(ofSize: 14)
        label.textColor = color
        
        let sv = UIStackView(arrangedSubviews: [iconView, label])
        sv.spacing = 8
        sv.alignment = .center
        addSubview(sv)
        sv.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            sv.leadingAnchor.constraint(equalTo: leadingAnchor),
            sv.trailingAnchor.constraint(equalTo: trailingAnchor),
            sv.topAnchor.constraint(equalTo: topAnchor),
            sv.bottomAnchor.constraint(equalTo: bottomAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 16),
            iconView.heightAnchor.constraint(equalToConstant: 16)
        ])
    }
    
    required init?(coder: NSCoder) { nil }
}
