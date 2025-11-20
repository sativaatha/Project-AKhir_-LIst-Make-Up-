// Impor model dari folder models (naik satu level)
import '../models/MakeUp_model.dart';

// Nama class sesuai screenshot Anda
class MakeupController {
  // Path aset disesuaikan dengan nama file Anda
  final List<MakeupProductModel> products = [
    MakeupProductModel(
      id: 1,
      name: "Rona Dewy Radiance Foundation",
      description: "Your Skin, But Glowing.",
      price: 279000,
      imagePath: "assets/Rona_Foundation.png",
      category: "Face",
    ),
    MakeupProductModel(
      id: 2,
      name: "Rona Flawless Coverage Concealer",
      description: "Sembunyikan dengan Sempurna.",
      price: 159000,
      imagePath: "assets/Rona_Conceller.png",
      category: "Face",
    ),
    MakeupProductModel(
      id: 3,
      name: "Rona Voluminous Lash Mascara",
      description: "Bulu Mata Dramatis dalam Satu Sapuan.",
      price: 189000,
      imagePath: "assets/Rona_Mascara.png",
      category: "Eyes",
    ),
    MakeupProductModel(
      id: 4,
      name: "Rona Eye Candy Palette",
      description: "Ekspresikan Rona Matamu.",
      price: 320000,
      imagePath: "assets/Rona_Eyeshadow.png",
      category: "Eyes",
    ),
    MakeupProductModel(
      id: 5,
      name: "Rona Sheer Kiss Liptint",
      description: "Rona Bibir Segar Alami.",
      price: 129000,
      imagePath: "assets/Rona_LipTint.png",
      category: "Lips",
    ),
    MakeupProductModel(
      id: 6,
      name: "Rona Velour Matte Lip Cream",
      description: "Kenyamanan Matte, Kemewahan Beludru.",
      price: 145000,
      imagePath: "assets/Rona_LipCream.png",
      category: "Lips",
    ),
    MakeupProductModel(
      id: 7,
      name: "Rona Luminous Skin Tint",
      description: "Kilau Alami Kulit Sehatmu.",
      price: 210000,
      imagePath: "assets/Rona_SkinTint.jpg",
      category: "Face",
    ),
    MakeupProductModel(
      id: 8,
      name: "Rona Poreless Perfecting Primer",
      description: "Kanvas Sempurna untuk Riasan Anda.",
      price: 195000,
      imagePath: "assets/Rona_Primer.png",
      category: "Face",
    ),
    MakeupProductModel(
      id: 9,
      name: "Rona All-Day Glow Setting Spray",
      description: "Kunci Riasanmu, Pancarkan Kilaumu.",
      price: 165000,
      imagePath: "assets/Rona_SettingSpray.png",
      category: "Face",
    ),
    MakeupProductModel(
      id: 10,
      name: "Rona Radiant Glow Cushion",
      description: "Dapatkan complexion sempurna.",
      price: 299000,
      imagePath: "assets/cushion.png",
      category: "Face",
    ),
  ];
}