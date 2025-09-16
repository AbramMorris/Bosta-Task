//
//  CollectionViewCell.swift
//  Bosta
//
//  Created by abram on 16/09/2025.
//

import UIKit

class CollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var labelView: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
//        imageView.contentMode = .scaleAspectFill
//            imageView.clipsToBounds = true
//            imageView.layer.cornerRadius = 8
//            imageView.translatesAutoresizingMaskIntoConstraints = false
//            NSLayoutConstraint.activate([
//                imageView.widthAnchor.constraint(equalToConstant: 100),
//                imageView.heightAnchor.constraint(equalToConstant: 100)
//            ])
//            
//            labelView.font = UIFont.systemFont(ofSize: 12)
//            labelView.textAlignment = .center
//            labelView.backgroundColor = UIColor.black.withAlphaComponent(0.3)
//            labelView.textColor = .white
    }

    func configure(with photo: Photo) {
        labelView.text = photo.title
        
        if let url = URL(string: photo.safeThumbnailUrl) {
            imageView.kf.setImage(
                with: url,
                placeholder: UIImage(systemName: "photo"),
                options: [.transition(.fade(0.3))]
            )
        } else {
            imageView.image = UIImage(systemName: "photo")
        }
    }





}
