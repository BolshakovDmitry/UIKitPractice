import UIKit

class EqualSquaresViewController: UIViewController {
    
    @Autolayout private var containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        
        // ✅ Обводка контейнера (тоньше)
        view.layer.borderWidth = 3
        view.layer.borderColor = UIColor.systemGray4.cgColor
        
        return view
    }()
    
    @Autolayout private var redSquare: UIView = {
        let view = UIView()
        view.backgroundColor = .red
        view.layer.borderWidth = 3
        view.layer.borderColor = UIColor.systemGray4.cgColor
        
        return view
    }()
    
    @Autolayout private var blueSquare: UIView = {
        let view = UIView()
        view.backgroundColor = .blue
        view.layer.borderWidth = 3
        view.layer.borderColor = UIColor.systemGray4.cgColor
        
        return view
    }()
    
    @Autolayout private var orangeSquare: UIView = {
        let view = UIView()
        view.backgroundColor = .orange
        view.layer.borderWidth = 3
        view.layer.borderColor = UIColor.systemGray4.cgColor
        
        return view
    }()
    
    @Autolayout private var greenSquare: UIView = {
        let view = UIView()
        view.backgroundColor = .green
        view.layer.borderWidth = 3
        view.layer.borderColor = UIColor.systemGray4.cgColor
        
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(containerView)
        
        containerView.addSubviews([
            redSquare,
            blueSquare,
            orangeSquare,
            greenSquare
        ])
        
        NSLayoutConstraint.activate([
            
            containerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            containerView.widthAnchor.constraint(equalTo: containerView.heightAnchor),
            
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 80),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -80),
            
            redSquare.topAnchor.constraint(equalTo: containerView.topAnchor),
            redSquare.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            
            blueSquare.topAnchor.constraint(equalTo: containerView.topAnchor),
            blueSquare.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            
            orangeSquare.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            orangeSquare.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            
            greenSquare.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            greenSquare.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
        
            redSquare.widthAnchor.constraint(equalTo: blueSquare.widthAnchor),
            redSquare.heightAnchor.constraint(equalTo: blueSquare.heightAnchor),
        
            redSquare.widthAnchor.constraint(equalTo: orangeSquare.widthAnchor),
            redSquare.heightAnchor.constraint(equalTo: orangeSquare.heightAnchor),
            
            redSquare.widthAnchor.constraint(equalTo: greenSquare.widthAnchor),
            redSquare.heightAnchor.constraint(equalTo: greenSquare.heightAnchor),
            
            redSquare.widthAnchor.constraint(equalTo: redSquare.heightAnchor),
            
            blueSquare.leadingAnchor.constraint(equalTo: redSquare.trailingAnchor),
            
            orangeSquare.topAnchor.constraint(equalTo: redSquare.bottomAnchor),
            
            greenSquare.leadingAnchor.constraint(equalTo: orangeSquare.trailingAnchor),
            
            greenSquare.topAnchor.constraint(equalTo: blueSquare.bottomAnchor)
        ])
    }
}

#Preview {
    EqualSquaresViewController()
}
