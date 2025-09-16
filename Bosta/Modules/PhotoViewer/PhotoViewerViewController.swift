//
//  PhotoViewerViewController.swift
//  Bosta
//
//  Created by abram on 16/09/2025.
//

import UIKit
import Kingfisher

class PhotoViewerViewController: UIViewController {

    @IBOutlet weak var scroll: UIScrollView!
    @IBOutlet weak var image: UIImageView!
    
    var photo: Photo!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        
        setupScrollView()
        loadImage()
        setupShare()
        setupGestures()
    }
    
    private func setupScrollView() {
        scroll.delegate = self
        scroll.minimumZoomScale = 1
        scroll.maximumZoomScale = 4
        
        image.contentMode = .scaleAspectFit
        image.clipsToBounds = true
    }
    
    private func loadImage() {
        guard let photo = photo else { return }
        if let url = URL(string: photo.safeThumbnailUrl) {
            image.kf.setImage(with: url)
        }
    }
    
    private func setupShare() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .action,
            target: self,
            action: #selector(share)
        )
    }
    
    @objc private func share() {
        guard let photo = photo, let url = URL(string: photo.url) else { return }
        let activityVC = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        present(activityVC, animated: true)
    }
    
    private func setupGestures() {
        let doubleTap = UITapGestureRecognizer(target: self, action: #selector(handleDoubleTap(_:)))
        doubleTap.numberOfTapsRequired = 2
        scroll.addGestureRecognizer(doubleTap)
    }
    
    @objc private func handleDoubleTap(_ gesture: UITapGestureRecognizer) {
        if scroll.zoomScale == 1 {
            scroll.setZoomScale(2, animated: true)
        } else {
            scroll.setZoomScale(1, animated: true)
        }
    }
}

extension PhotoViewerViewController: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return image
    }
    
    func scrollViewDidZoom(_ scrollView: UIScrollView) {
        let offsetX = max((scrollView.bounds.width - scrollView.contentSize.width) * 0.5, 0)
        let offsetY = max((scrollView.bounds.height - scrollView.contentSize.height) * 0.5, 0)
        image.center = CGPoint(
            x: scrollView.contentSize.width * 0.5 + offsetX,
            y: scrollView.contentSize.height * 0.5 + offsetY
        )
    }
}
