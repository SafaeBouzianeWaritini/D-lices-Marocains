import '../models/recipe.dart';

// Liste statique de 10 recettes marocaines
List<Recipe> moroccanRecipes = [
  Recipe(
    id: 1,
    name: "Pastilla",
    imageUrl: "Pastilla.jpg", // Assurez-vous d'avoir ce fichier image
    ingredients: "Poulet cuit et émietté, Oignons, Œufs, Amandes frites et moulues mélangées avec du sucre et de la cannelle, Feuilles de pastilla, Beurre fondu et huile, Épices : sel, poivre, gingembre, cannelle",
    instructions: "On fait cuire le poulet avec les oignons et les épices jusqu’à ce qu’il devienne tendre, puis on ajoute les œufs pour obtenir une farce compacte. On mélange les amandes avec le sucre et la cannelle. Dans un moule, on superpose les feuilles de pastilla, la farce au poulet et le mélange d’amandes. Après avoir fermé la pastilla et badigeonné de beurre, on la cuit au four jusqu’à coloration dorée.",
  ),
  Recipe(
    id: 2,
    name: "Harira(Soupe Marocaine)",
    imageUrl: "Harira.jpg",
    ingredients: "Pois chiches trempés, Lentilles, Céleri haché, Coriandre et persil, Oignon haché, Tomates râpées, Concentré de tomate, Mélange de farine et d’eau, Vermicelles(facultatif), Épices : sel, poivre, gingembre, curcuma",
    instructions: "Dans une grande marmite, on met les pois chiches, les lentilles, l’oignon, les tomates, les herbes et les épices, puis on couvre d’eau et on laisse cuire. Lorsque les ingrédients sont presque cuits, on ajoute le concentré de tomate et les vermicelles. Ensuite, on verse progressivement le mélange de farine et d’eau pour épaissir la soupe et on laisse mijoter quelques minutes supplémentaires.",
  ),
  Recipe(
    id: 3,
    name: "Pizza",
    imageUrl: "Pizza.jpg",
    ingredients: "Ingrédients pour la pâte :3 verres de farine, 1 c. à s. de levure, 1 c. à s. de sucre, Sel, Eau tiède, 2 c. à s. d'huile. \n Ingrédients pour la garniture :Sauce tomate, Fromage râpé, Olives, Poivron, thon, charcuterie(facultatif)",
    instructions: "On prépare une pâte souple en mélangeant tous les ingrédients puis en la laissant reposer. On étale ensuite la pâte, on ajoute la sauce tomate puis le fromage et les garnitures choisies. La pizza est cuite au four jusqu’à ce que la pâte et le fromage soient bien dorés.",
  ),
  Recipe(
    id: 4,
    name: "Salade Marocaine",
    imageUrl: "Salade.jpg",
    ingredients: " 4 tomates, 2 concombre, 2 poivrons, 2 carottes râpées, 1 oignon, 1 botte de coriandre, 1 botte de persil, 1 boite de maïs, 1 boite de thon à l'huile, 150 g d'olives vertes ou noires, 2 pommes de terre cuites en dés, 2 betteraves cuites et coupées en dés, 4 cuillères à soupe d'huile d'olive, 1 cuillère de vinaigre, Épices : sel, poivre, cumin",
    instructions: "Commence par laver soigneusement tous les légumes. Coupe les tomates, les concombres et les poivrons en petits dés réguliers pour obtenir une texture harmonieuse. Râpe les carottes et hache finement l’oignon, la coriandre et le persil, puis mets le tout dans un grand saladier. Ajoute ensuite les ingrédients riches : le maïs égoutté, le thon émietté, les olives, les pommes de terre cuites, les betteraves et les œufs durs. Si tu utilises de l’avocat, découpe-le délicatement en dés et ajoute-le à la fin pour qu’il ne s’écrase pas. Dans un petit bol, prépare la vinaigrette marocaine en mélangeant l’huile d’olive, le jus de citron, le sel, le poivre, le cumin et éventuellement le vinaigre. Verse cette sauce sur la salade puis mélange doucement pour bien répartir les saveurs sans écraser les ingrédients. Place la salade au réfrigérateur une trentaine de minutes avant de servir afin qu’elle soit fraîche et encore plus savoureuse.",
  ),
  Recipe(
    id: 5,
    name: "Tajine de poulet",
    imageUrl: "Tajine de poulet.jpg",
    ingredients: "1 poulet coupé en morceaux ou 4 cuisses, 2 oignons émincés, 3 gousses d’ail, Pommes de terre et carottes, Huile d’olive, Gingembre, curcuma, poivre, sel, Coriandre et persil, Un peu d’eau, Citrons confits et olives (facultatif)",
    instructions: "On commence par faire revenir l’oignon et l’ail dans un tajine avec un peu d’huile d’olive jusqu’à ce qu’ils deviennent fondants. On ajoute ensuite les morceaux de poulet et les épices, puis on mélange pour bien imprégner la viande. Les légumes sont déposés au-dessus, puis on verse un peu d’eau et on laisse cuire à feu doux jusqu’à ce que le poulet soit tendre. En fin de cuisson, on ajoute les olives et le citron confit.",
  ),
  Recipe(
    id: 6,
    name: "Couscous",
    imageUrl: "Couscous.jpg",
    ingredients: "500 g de semoule de couscous, Assortiment de légumes : carottes, courgettes, courge, chou, pommes de terre, 1 oignon, 2 tomates, Huile, Sel, poivre, curcuma, gingembre, 500 g de viande, Eau",
    instructions: "On fait revenir l’oignon, la viande et les épices dans une marmite, puis on ajoute les tomates et l’eau pour laisser cuire la viande. Ensuite, on incorpore les légumes selon leur temps de cuisson. Pendant ce temps, on prépare la semoule en la travaillant à la main avec un peu d’eau et en la mettant à cuire à la vapeur en plusieurs étapes. Enfin, on sert la semoule avec les légumes et le bouillon.",
  ),
  Recipe(
    id: 7,
    name: "Thé à la menthe",
    imageUrl: "Thé à la menthe.jpg",
    ingredients: "Thé vert, Menthe fraîche, Eau bouillante, Sucre selon le goût",
    instructions: "On rince d’abord le thé avec un peu d’eau chaude pour enlever l’amertume, puis on ajoute la menthe et le sucre et on verse l’eau bouillante. On laisse infuser quelques minutes avant de servir.",
  ),
  Recipe(
    id: 8,
    name: "Biscuit",
    imageUrl: "Biscuit.jpg",
    ingredients: "1 œuf, 1/2 verre de sucre, 1/2 verre d’huile, 2 verres de farine, Vanille, Levure chimique",
    instructions: "On mélange tous les ingrédients jusqu’à obtenir une pâte homogène. On forme des petits biscuits qu’on place sur une plaque et qu’on fait cuire au four jusqu’à ce qu’ils prennent une légère couleur dorée.",
  ),
  Recipe(
    id: 9,
    name: "Cake",
    imageUrl: "cake.jpg",
    ingredients: "3 œufs, 1 verre de sucre, 1/2 verre d’huile, 1 verre de lait, 2 verres de farine, Cacao, Levure chimique, Vanille",
    instructions: "On fouette les œufs avec le sucre, puis on ajoute l’huile et le lait. On incorpore ensuite la farine, le cacao et la levure avant de verser la préparation dans un moule. Le cake est cuit au four jusqu’à ce qu’il devienne moelleux et bien gonflé.",
  ),
  Recipe(
    id: 10,
    name: "Crepes",
    imageUrl: "Crepes.jpg",
    ingredients: "2 œufs, 1 verre de farine, 1 verre de lait, 1 c. à s. d’huile, Sel, Vanille ou sucre",
    instructions: "On mélange tous les ingrédients pour obtenir une pâte lisse, puis on fait cuire des crêpes fines dans une poêle chaude légèrement graissée. Elles peuvent être servies avec du miel, du chocolat ou de la confiture.",
  ),
];