//
//  ViewController.swift
//  exemplo1_restjson
//
//  Created by Usuário Convidado on 08/09/25.
//

import UIKit

var comic:Comic!=nil

class ViewController: UIViewController {
    @IBOutlet weak var lblID: UILabel!
    @IBOutlet weak var lblTitulo: UILabel!
    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var imgMinhaImagem: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


    @IBAction func btnExibir(_ sender: Any) {
    loadComic()
    }
    
    func loadComic(){
        let jsonURLString = "https://xkcd.com/info.0.json"
        let url = URL(string: jsonURLString)
        
        URLSession.shared.dataTask(with: url!) { data, response, error in
            guard let data = data else {return}
            
            do {
                comic = try JSONDecoder().decode(Comic.self, from:data)
                DispatchQueue.main.sync { //tira de background
                    self.lblTitulo.text = comic.title
                    self.lblID.text = String(comic.num)
                    self.lblData.text = comic.day + "/" + comic.month + "/" + comic.year
                    self.imgMinhaImagem.image = self.carregarImagem(urlImagem: comic.img)
                }

            } catch let jsonError{
                print("Error serialization Json", jsonError)
            }
        }
        
        .resume() //metodo obrigatorio para carregar o comic
    }
    
    func carregarImagem(urlImagem:String)-> UIImage?{
        //obtem url valida
        guard let url = URL(string: urlImagem)
        else{
            print("nao foi possivel criar URL")
            return nil
        }
        var image:UIImage? = nil
        do{
            //obtendo dados validos
            let data = try Data(contentsOf: url)
            //Criando imagem
            image = UIImage(data: data)
        }catch {
            print(error.localizedDescription)
        }
        return image
    }
}

