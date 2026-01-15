//
//  ViewController.swift
//  URLSessionUserDefaultsPractice
//
//  Created by Jean Carlos on 15/09/24.
//

import UIKit

class ViewController: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet weak var textFieldZipCode: UITextField!
    @IBOutlet weak var labelPublicPlace: UILabel!
    @IBOutlet weak var labelNeighborhood: UILabel!
    @IBOutlet weak var labelLocality: UILabel!
    @IBOutlet weak var labelDDD: UILabel!
    @IBOutlet weak var buttonSearch: UIButton!
    
    // MARK: - PROPERTIES
    let service = Service()
    
    // MARK: - LIFE CICLE
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }
    
    // MARK: PRIVATE METHODS
    private func configureUI() {
        textFieldZipCode.keyboardType = .numberPad
        textFieldZipCode.layer.cornerRadius = 6
        textFieldZipCode.layer.borderWidth = 1
        textFieldZipCode.layer.borderColor = UIColor.black.cgColor
        textFieldZipCode.clearButtonMode = .whileEditing
        
        buttonSearch.layer.cornerRadius = 6
        buttonSearch.layer.borderWidth = 1
        buttonSearch.layer.borderColor = UIColor.black.cgColor
    }
    
    private func createAlertView(_ messageError: String) {
        let alert = UIAlertController(title: "Alert", message: messageError, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    private func clearFields() {
        labelPublicPlace.text = "Logradouro:"
        labelLocality.text = "Localidade/UF:"
        labelNeighborhood.text = "Bairro:"
        labelDDD.text = "DDD:"
    }
    
    // MARK: - METHODS
    @IBAction func searchButton(_ sender: Any) {
        guard let zipCode = textFieldZipCode.text else { return }
        service.searchZipCode(zipCode) { result in
            DispatchQueue.main.sync {
                switch result {
                    case let .failure(error):
                        self.createAlertView("Cep não encontrado")
                        self.clearFields()
                        print(error.localizedDescription)
                    case let .success(zipCode):
                        self.labelPublicPlace.text = "Logradouro: \(zipCode.publicPlace)"
                        self.labelLocality.text = "Localidade/UF: \(zipCode.locality)/\(zipCode.uf)"
                        self.labelNeighborhood.text = "Bairro: \(zipCode.neighborhood)"
                        self.labelDDD.text = "DDD: \(zipCode.ddd)"
                }
            }
        }
    }
}

