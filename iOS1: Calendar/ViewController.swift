//
//  ViewController.swift
//  iOS1: Calendar
//
//  Created by Paponsak Temsirisak on 14/9/2568 BE.
//

import UIKit

class ViewController: UIViewController {
    var month:[String] = ["1.jpeg","2.jpeg","3.jpeg","4.jpeg","5.jpeg","6.jpeg","7.jpeg","8.jpeg","9.jpeg","10.jpeg","11.jpeg","12.jpeg"]
    var img:[String] = ["i1.jpg","i2.jpg","i3.jpg","i4.jpg","i5.jpg","i6.jpg","i7.jpg","i8.jpg","i9.jpg","i10.jpg","i11.jpg","i12.jpg"]
    var count = 0
    
    
    
    @IBOutlet weak var segControlOutlet: UISegmentedControl!
    @IBOutlet weak var imgImage: UIImageView!
    @IBOutlet weak var imgCalendar: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func segControl(_ sender: UISegmentedControl) {

        count = sender.selectedSegmentIndex
            imgCalendar.image = UIImage(named: month[count])
            imgImage.image = UIImage(named: img[count])
        
        
    }
    
    @IBAction func btn_back(_ sender: Any) {
        if count==0{
            count = 11
            
        }
        else {
            count -= 1
        }
        imgCalendar.image = UIImage(named: month[count])
        imgImage.image = UIImage(named: img[count])
        segControlOutlet.selectedSegmentIndex = count
    }
    
    @IBAction func btn_next(_ sender: Any) {
        if count>=0 && count<month.count - 1{
        
            count += 1
        }
        else {
            count = 0
            
            
            
        }
        imgCalendar.image = UIImage(named: month[count])
        imgImage.image = UIImage(named: img[count])
        segControlOutlet.selectedSegmentIndex = count

    }
    }


