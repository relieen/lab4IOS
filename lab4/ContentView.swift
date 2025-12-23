import SwiftUI
struct StudentProfileView: View {

    @State private var emailInput: String = "23trokhymuk.i@nltu.lviv.ua"
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.6)]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
    
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 150, height: 150)
                    .foregroundColor(.white)
                    .background(Circle().stroke(Color.white, lineWidth: 4))
                    .clipShape(Circle())
                    .shadow(radius: 10)
                
      
                Text("Trokhymuk Julia")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("UNFU student")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.8))
                
                Divider()
                    .frame(width: 250)
                    .background(Color.white.opacity(0.5))
                
                VStack(alignment: .leading, spacing: 10) {
                    

                    HStack {
                        Image(systemName: "phone.fill")
                            .foregroundColor(.white)
                        Text("+38 (050) 123-45-67")
                            .foregroundColor(.white)
                            .font(.body)
                        Spacer()
                    }
                    
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.white)
                        TextField("Email Address", text: $emailInput)
                            .foregroundColor(.white)
                            .keyboardType(.emailAddress)
                            .padding(8)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(5)
                    }
                    

                    HStack {
                         Spacer()
                         Text("Зроблено за допомогою SwiftUI")
                             .font(.caption)
                             .foregroundColor(.white.opacity(0.7))
                             .offset(y: 30)
                    }
                    
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
            .padding(.top, 50) 
        }
    }
}


struct StudentProfileView_Previews: PreviewProvider {
    static var previews: some View {
        StudentProfileView()
    }
}
