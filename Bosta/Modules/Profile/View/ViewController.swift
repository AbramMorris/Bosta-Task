//
//  ViewController.swift
//  Bosta
//
//  Created by abram on 15/09/2025.
//

import UIKit
import Combine

class ViewController: UIViewController ,UITableViewDelegate, UITableViewDataSource{
    private let viewModel = ProfileViewModel()
        private var cancellables = Set<AnyCancellable>()

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.albums.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let album = viewModel.albums[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = album.title
                cell.accessoryType = .disclosureIndicator
                return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let album = viewModel.albums[indexPath.row]
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "SecondView") as? SecondView {
            vc.album = album
            navigationController?.pushViewController(vc, animated: true)
        }
    }

    @IBOutlet weak var name: UILabel!
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var address: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
        title = "Profile"
        bind()
        viewModel.loadData()
        // Do any additional setup after loading the view.
    }
    private func bind() {
           viewModel.$user
               .receive(on: DispatchQueue.main)
               .sink { [weak self] user in
                   self?.name.text = user?.name
                   self?.address.text = user?.address?.full
               }
               .store(in: &cancellables)
           
           viewModel.$albums
               .receive(on: DispatchQueue.main)
               .sink { [weak self] _ in self?.tableView.reloadData() }
               .store(in: &cancellables)
       }

}

