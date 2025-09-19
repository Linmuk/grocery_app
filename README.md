# 🛒 Grocery App

A simple and clean grocery shopping app built with Flutter. This app displays fresh grocery items in a beautiful grid layout with colorful themes for each product category.

## 📱 Features

- **Clean UI Design**: Modern and user-friendly interface
- **Grid Layout**: Items displayed in an organized 2-column grid
- **Color Themes**: Each item has its own color scheme
- **Fresh Items Display**: Shows essential grocery items like fruits
- **State Management**: Uses Provider pattern for efficient data management

## 🏗️ Project Structure

```
lib/
├── components/
│   └── grocery_iten_tile.dart    # Individual item display widget
├── model/
│   └── cart_model.dart           # Data model and state management
└── pages/
    └── home_page.dart            # Main app screen
```

## 🛠️ Technologies Used

- **Flutter**: UI framework
- **Provider**: State management
- **Material Design**: UI components and design system

## 📦 Current Items

The app currently displays these fresh items:

| Item | Price (KSh) | Color Theme |
|------|-------------|-------------|
| 🍎 Apples | 50.00 | Red |
| 🍌 Bananas | 20.00 | Yellow |
| 🍇 Grapes | 100.00 | Blue |
| 🥭 Mangoes | 60.00 | Pink |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>= 3.0.0)
- Dart SDK
- Android Studio / VS Code
- An Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Linmuk/grocery_app.git
   cd grocery_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add your images**
   - Create an `assets/images/` folder in your project root
   - Add the following image files:
     - `aple.jpg`
     - `banana.jpg`
     - `grapes.jpg`
     - `mango.jpg`

4. **Update pubspec.yaml**
   ```yaml
   flutter:
     assets:
       - assets/images/
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## 🎨 App Screenshots

*Screenshots will be added soon*

## 🏛️ Architecture

This app follows a simple but effective architecture:

- **Model Layer**: `CartModel` handles data and business logic
- **View Layer**: Widgets handle UI presentation
- **State Management**: Provider pattern for reactive updates

### Key Components:

1. **CartModel** (`cart_model.dart`)
   - Extends `ChangeNotifier` for state management
   - Stores grocery items data
   - Provides getters for accessing data

2. **HomePage** (`home_page.dart`)
   - Main screen of the application
   - Uses `Consumer<CartModel>` to listen for changes
   - Implements `GridView.builder` for item display

3. **GroceryItemTile** (`grocery_iten_tile.dart`)
   - Reusable widget for individual item display
   - Accepts item properties as parameters
   - Handles item presentation and styling

## 🔄 Future Enhancements

- [ ] Add to cart functionality
- [ ] Shopping cart page
- [ ] Item quantity management
- [ ] Price calculation
- [ ] User authentication
- [ ] Order history
- [ ] Search functionality
- [ ] Categories filter
- [ ] More grocery items

## 📝 Learning Resources

This project demonstrates several Flutter concepts:

- **StatelessWidget vs StatefulWidget**
- **Provider State Management**
- **GridView.builder** for dynamic lists
- **Consumer widgets** for reactive UI
- **Asset management** for images
- **Color theming** and styling

## 🤝 Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request


## 👨‍💻 Author

**Your Name**
- GitHub: [@Linmuk](https://github.com/Linmuk)
- Email: lindahmukami796@gmail.com

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design for the UI components
- Provider package for state management

---

⭐ **If you found this project helpful, please give it a star!** ⭐