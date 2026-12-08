class Category{

  const Category({ //Cosntructor that requires four fields needed .
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
  });


  final String id;
  final String name;
  final String imageUrl;
  final String description;

//It turns a categoriy from API into category object 
  factory Category.fromJson(Map<String, dynamic> json) {// as string? because It allows even the null values  without crashing .
    return Category( 
      id: json['idCategory'] as String? ?? '', // If the value is null, it will use an empty string as a default value.
      name: json['strCategory'] as String? ?? '',
      imageUrl: json['strCategoryThumb'] as String? ?? '',
      description: json['strCategoryDescription'] as String? ?? '',
    );
  }
}

  
