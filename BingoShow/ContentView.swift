import SwiftUI

struct ContentView: View {
    
    let textToSpeechManager = TextToSpeechManager()
    
    @State var tipoTela: InterfaceType = .configuracoes
    
    @State private var currentBallNumber: String? = ""
    
    @State
    private var pickedNumbers: [Int] = []
    
    @State private var showingAlert = false
    @State private var fimDeJogoAlert = false
    
    @State
    private var availableNumbers: [Int] = Array(1...75)
    
    
    let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    /// reseta o jogo
    func resetGame(){
        currentBallNumber = nil
        availableNumbers = Array(1...75)
        pickedNumbers = []
    }
    
    var body: some View {
        switch tipoTela {
        case .configuracoes:
            configScreen
        case .sorteio:
            tabelaView
        }
    }
    
    private var configScreen: some View {
        VStack {
            Text("Bem-Vindo ao Bingão do Davi! 🎱")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.black)
                .padding()
                .background(.cyan)
                .cornerRadius(8)
            
            
            Spacer()
            Button("Começar 🎯") {
                tipoTela = .sorteio
            }
            .buttonStyle(CustomButtonStyle())
            .padding(32)
        }
        .frame(maxWidth: .infinity)
        .padding(32)
    }
    
    
    private var tabelaView: some View {
        VStack {
            
            // Bola atual
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 200, height: 200)
                    .blur(radius: 20) // Blurs the background circle
                    .opacity(0.7)
                
                Circle()
                    .fill(Color.white)
                    .frame(width: 150, height: 150)
                    .shadow(color: Color.white.opacity(0.2), radius: 5, x: -5, y: -5)
                    .shadow(color: Color.black.opacity(0.4), radius: 5, x: 5, y: 5)
                Text(String(currentBallNumber ?? "?"))
                    .font(.largeTitle)
                
                
            }
            
            Divider()
                .padding(.horizontal, 16)
            Text("Numeros Sorteados: \n\(pickedNumbers.count)")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)
            
            // Bolas já sorteadas
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(pickedNumbers.sorted(), id: \.self) { number in
                        ZStack {
                            Circle()
                                .fill( getBallColor(number: number))
                                .frame(width: 50.0, height: 50.0)
                                .shadow(radius: 10)
                            Text(String(number))
                                .font(.subheadline)
                            
                        }
                        .shadow(radius: 5)
                    }
                }
                .padding()
                .animation(.easeInOut(duration: 1.0), value: pickedNumbers)
            }
            
            Spacer()
            
            // Botão para sortear
            HStack{
                Button("Sortear número") {
                    if availableNumbers.count == 0 {
                        fimDeJogoAlert = true
                    } else {
                        ///pegar um numero random do array availableNumbers e retira-lo da lista
                        availableNumbers.shuffle()
                        let numeroSorteado = availableNumbers.removeLast()
                        currentBallNumber = numeroSorteado.description
                        pickedNumbers.append(numeroSorteado)
                        
                        // Create an instance of the manager (e.g., as a property in your class)
                        
                        DispatchQueue.main.async {
                            textToSpeechManager.speakText("Número \(numeroSorteado)")
                        }
                    }
                }
                .buttonStyle(CustomButtonStyle())
                
                Button("Iniciar novo jogo"){
                    showingAlert = true
                }
                .padding(.horizontal, 40)
                .padding(.vertical, 15)
                .background(Color.red)
                .foregroundColor(.white)
                .clipShape(Capsule()) // Gives rounded ends
                .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5)
            }
            .alert("Esta ação ira reiniciar o jogo, deseja realiza-la?", isPresented: $showingAlert) {
                Button("Sim", role: .destructive) {
                    resetGame()
                }
                Button("Não", role: .cancel) {}
            }
            .alert("Parabéns, o jogo foi concluido.", isPresented: $fimDeJogoAlert) {
                Button("Novo jogo", role: .none) {
                    resetGame()
                }
              
            }
            .padding(.vertical, 32)
        }
        .sensoryFeedback(.increase, trigger: currentBallNumber)
    }
    
    private func getBallColor(number: Int) -> AnyGradient {
        return String(number) == currentBallNumber ? Color.yellow.gradient : Color.green.gradient
    }
}


