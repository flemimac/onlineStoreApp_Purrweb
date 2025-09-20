import '../models/products.dart';

class ProductsData {
  static final List<Product> newProducts = [
    Product(
      image: 'assets/images/newImages/serum2.png',
      title: 'Сыворотка',
      description: 'Unstress Total \nSerenity Serum',
      price: '10 195',
    ),
    Product(
      image: 'assets/images/newImages/tonic.png',
      title: 'Тоник',
      description: 'Unstress Revitalizing \nToner',
      price: '3095',
    ),
    Product(
      image: 'assets/images/newImages/tonic.png',
      title: 'Тоник',
      description: 'Unstress Revitalizing \nToner',
      price: '3095',
    ),
  ];

  static final List<Product> saleProducts = [
    Product(
      image: 'assets/images/saleImages/serum.png',
      title: 'Сыворотка',
      description: 'Muse Serum \nSupreme',
      price: '10 195',
      oldPrice: '10 195',
    ),
    Product(
      image: 'assets/images/saleImages/cream.png',
      title: 'Крем',
      description: 'Unstress Revitalizing \nToner',
      price: '1 595',
      oldPrice: '3 195',
    ),
    Product(
      image: 'assets/images/saleImages/cream.png',
      title: 'Крем',
      description: 'Unstress Revitalizing \nToner',
      price: '1 595',
      oldPrice: '3 195',
    ),
  ];

  static final List<Product> hitsProducts = [
    Product(
      image: 'assets/images/hitsImages/serum.png',
      title: 'Сыворотка',
      description: 'Forever Young- Total \nRenewal Serum',
      price: '10 195',
    ),
    Product(
      image: 'assets/images/hitsImages/mask.png',
      title: 'Осветляющая маска',
      description: 'Illustious Mask',
      price: '1 595',
    ),
    Product(
      image: 'assets/images/hitsImages/mask.png',
      title: 'Осветляющая маска',
      description: 'Illustious Mask',
      price: '1 595',
    ),
  ];
}
