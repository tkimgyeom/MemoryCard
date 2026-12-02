import SwiftUI
 
struct CardView: View {
 
    // MARK: - Stored properties
 
    // The card this screen shows. The screen remembers it.
    @State var card: Card = Card(
        picture: "🌙",
        isFaceUp: false,
        isMatched: false
    )
 
    // MARK: - Computed properties
 
    var body: some View {
        VStack(spacing: 20) {
 
            // The card: its picture when it is face up, its back when it is face down.
            if card.isFaceUp {
                Text(card.picture)
                    .font(.system(size: 80))
                    .frame(width: 120, height: 180)
                    .background(Color.teal)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                Text("?")
                    .font(.system(size: 80))
                    .foregroundStyle(Color.white)
                    .frame(width: 120, height: 180)
                    .background(Color.purple)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            
            // A message, shown only when the card cannot be turned over.
            if !card.canBeTurnedOver {
                Text("This card cannot be turned over.")
            }
             
            // Turns the card face up. The button is off when the card cannot be turned over.
            Button("Turn Over") {
                card.isFaceUp = true
            }
            .buttonStyle(.borderedProminent)
            .disabled(!card.canBeTurnedOver)
        }
        .padding()
    }
}
 
#Preview {
    CardView()
}
