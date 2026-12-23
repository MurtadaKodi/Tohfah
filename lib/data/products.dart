import 'package:flutter/material.dart';

import '../models/product.dart';

const products = [
  Product(
    id: 'P001',
    name: 'حذاء رياضي كلاسيكي',
    category: 'أزياء',
    price: 289,
    description:
        'حذاء يومي يجمع بين الراحة والأناقة. مصنوع من خامات عالية الجودة ونعل مرن يمنحك ثباتاً وراحة طوال اليوم.',
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900&auto=format&fit=crop&q=85',
    icon: Icons.directions_run_rounded,
    color: Color(0xFFF1E7DD),
    rating: 4.8,
  ),
  Product(
    id: 'P002',
    name: 'سماعات لاسلكية',
    category: 'إلكترونيات',
    price: 459,
    description:
        'استمتع بصوت نقي وعزل مريح للضوضاء مع بطارية تدوم طويلاً. تصميم خفيف مناسب للعمل والتنقل.',
    imageUrl:
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=900&auto=format&fit=crop&q=85',
    icon: Icons.headphones_rounded,
    color: Color(0xFFE9E6DF),
    rating: 4.9,
  ),
  Product(
    id: 'P003',
    name: 'ساعة يد أنيقة',
    category: 'إكسسوارات',
    price: 375,
    description:
        'ساعة بتصميم أنيق وتفاصيل دقيقة، تضيف لمسة مميزة لإطلالتك في المناسبات والاستخدام اليومي.',
    imageUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=900&auto=format&fit=crop&q=85',
    icon: Icons.watch_rounded,
    color: Color(0xFFEDE5DB),
    rating: 4.7,
  ),
  Product(
    id: 'P004',
    name: 'حقيبة يومية',
    category: 'أزياء',
    price: 220,
    description:
        'حقيبة عملية بتصميم بسيط ومساحة واسعة لتنظيم أغراضك الأساسية، بخامات متينة وتفاصيل مدروسة.',
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=900&auto=format&fit=crop&q=85',
    icon: Icons.shopping_bag_outlined,
    color: Color(0xFFE9E1D8),
    rating: 4.6,
  ),
  Product(
    id: 'P005',
    name: 'كاميرا فورية',
    category: 'إلكترونيات',
    price: 549,
    description:
        'وثّق أجمل لحظاتك واطبعها فوراً. كاميرا سهلة الاستخدام بتصميم كلاسيكي وصور نابضة بالحياة.',
    imageUrl:
        'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=900&auto=format&fit=crop&q=85',
    icon: Icons.camera_alt_outlined,
    color: Color(0xFFE8E6DF),
    rating: 4.8,
  ),
  Product(
    id: 'P006',
    name: 'نظارة شمسية',
    category: 'إكسسوارات',
    price: 185,
    description:
        'نظارة عصرية بعدسات تحمي من أشعة الشمس، بإطار خفيف يمنحك راحة وأناقة في كل يوم.',
    imageUrl:
        'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=900&auto=format&fit=crop&q=85',
    icon: Icons.remove_red_eye_outlined,
    color: Color(0xFFECE7DF),
    rating: 4.5,
  ),
  Product(
    id: 'P007',
    name: 'حذاء رياضي كلاسيكي',
    category: 'تحف',
    price: 289,
    description:
        'حذاء يومي يجمع بين الراحة والأناقة. مصنوع من خامات عالية الجودة ونعل مرن يمنحك ثباتاً وراحة طوال اليوم.',
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900&auto=format&fit=crop&q=85',
    icon: Icons.directions_run_rounded,
    color: Color(0xFFF1E7DD),
    rating: 4.8,
  ),
  Product(
    id: 'P008',
    name: 'حقيبة يومية',
    category: 'أزياء',
    price: 220,
    description:
        'حقيبة عملية بتصميم بسيط ومساحة واسعة لتنظيم أغراضك الأساسية، بخامات متينة وتفاصيل مدروسة.',
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=900&auto=format&fit=crop&q=85',
    icon: Icons.shopping_bag_outlined,
    color: Color(0xFFE9E1D8),
    rating: 4.6,
  ),
  Product(
    id: 'P009',
    name: 'حقيبة يومية',
    category: 'روائح',
    price: 220,
    description:
        'حقيبة عملية بتصميم بسيط ومساحة واسعة لتنظيم أغراضك الأساسية، بخامات متينة وتفاصيل مدروسة.',
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=900&auto=format&fit=crop&q=85',
    icon: Icons.shopping_bag_outlined,
    color: Color(0xFFE9E1D8),
    rating: 4.6,
  ),
  Product(
    id: 'P010',
    name: 'حقيبة يومية',
    category: 'مباخر',
    price: 220,
    description:
        'حقيبة عملية بتصميم بسيط ومساحة واسعة لتنظيم أغراضك الأساسية، بخامات متينة وتفاصيل مدروسة.',
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=900&auto=format&fit=crop&q=85',
    icon: Icons.shopping_bag_outlined,
    color: Color(0xFFE9E1D8),
    rating: 4.6,
    isNew: true,
    isBestSeller: true,
  ),
];
