import UIKit

@IBDesignable
class GradientView: UIView {

    @IBInspectable var startColor: UIColor = .systemBlue {
        didSet { updateColors() }
    }

    @IBInspectable var endColor: UIColor = .systemPurple {
        didSet { updateColors() }
    }

    @IBInspectable var startPointX: CGFloat = 0 {
        didSet { updatePoints() }
    }

    @IBInspectable var startPointY: CGFloat = 0 {
        didSet { updatePoints() }
    }

    @IBInspectable var endPointX: CGFloat = 1 {
        didSet { updatePoints() }
    }

    @IBInspectable var endPointY: CGFloat = 1 {
        didSet { updatePoints() }
    }

    override class var layerClass: AnyClass {
        return CAGradientLayer.self
    }

    private var gradientLayer: CAGradientLayer {
        return self.layer as! CAGradientLayer
    }

    private func updatePoints() {
        gradientLayer.startPoint = CGPoint(x: startPointX, y: startPointY)
        gradientLayer.endPoint   = CGPoint(x: endPointX, y: endPointY)
    }

    private func updateColors() {
        gradientLayer.colors = [startColor.cgColor, endColor.cgColor]
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        updatePoints()
        updateColors()
    }
}
//
//  GradientView.swift
//  Magic 8 Ball
//
//  Created by Usama Dogar on 24.08.25.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

