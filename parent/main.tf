module "apple" {
    source = "../child/rg"
  
}
module "banana" {
    depends_on = [ module.apple ]
    source = "../child/sg"
  
}
module "pen" {
    depends_on = [ module.apple ]
    source = "../child/vn"
  
}
module "copy" {
    depends_on = [ module.pen ]
    source = "../child/subnet"
}
module "vinit" {
    depends_on = [ module.apple ]
    source = "../child/public ip"
  
}
module "nic" {
    depends_on = [ module.copy,module.apple ]
    source = "../child/nic"
}
module "vm" {
  depends_on = [ module.apple, module.nic ]
  source = "../child/VM"
}