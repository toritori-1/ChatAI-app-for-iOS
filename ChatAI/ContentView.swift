//
//  ContentView.swift
//  ChatAI
//
//  Created by shoma mentori on 2025/09/06.
//

import SwiftUI

// Message struct definition with required properties
struct Message: Identifiable {
    var id = UUID()
    var role: MessageRole
    var content: String
    var timestamp: Date
}

// Enum to define message roles (user or AI)
enum MessageRole {
    case user
    case assistant
}

struct ContentView: View {
    // State properties for the chat interface
    @State private var messageText = ""
    @State private var messages: [Message] = [
        Message(role: .assistant, content: "こんにちは！何かお手伝いできることはありますか？", timestamp: Date().addingTimeInterval(-3600)),
        Message(role: .user, content: "AIについて教えてください", timestamp: Date().addingTimeInterval(-3500)),
        Message(role: .assistant, content: "AIとは「人工知能」の略称で、人間の知能を模倣し、学習、問題解決、パターン認識などができるコンピューターシステムのことです。現在では機械学習や深層学習などの技術が発展し、様々な分野で活用されています。", timestamp: Date().addingTimeInterval(-3400)),
        Message(role: .user, content: "ありがとう、とても分かりやすいです", timestamp: Date().addingTimeInterval(-3300)),
    ]
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        VStack {
            // Chat header
            HStack {
                Text("ChatAI")
                    .font(.headline)
                    .padding()
                Spacer()
            }
            
            // Message list
            ScrollViewReader { scrollProxy in
                ScrollView {
                    LazyVStack {
                        ForEach(messages) { message in
                            MessageBubble(message: message)
                        }
                        .onChange(of: messages.count) { oldCount, newCount in
                            if let lastMessage = messages.last {
                                scrollProxy.scrollTo(lastMessage.id, anchor: .bottom)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .onTapGesture {
                        // Dismiss keyboard when tapping on the message area
                        isInputFocused = false
                    }
                }
            }
            
            // Input area
            HStack {
                TextField("メッセージを入力", text: $messageText)
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(20)
                    .focused($isInputFocused) // Bind the TextField focus to the state property
                
                Button(action: sendMessage) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.blue)
                }
            }
            .padding()
        }
    }
    
    // Function to send a new message
    func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        
        let newMessage = Message(role: .user, content: messageText, timestamp: Date())
        messages.append(newMessage)
        messageText = ""
        
        // Simulate AI response after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let responseMessage = Message(role: .assistant, content: "これはデモ返答です。実際のAI応答はここに表示されます。", timestamp: Date())
            messages.append(responseMessage)
        }
    }
}

// Custom view for message bubbles
struct MessageBubble: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.role == .user {
                Spacer()
                Text(message.content)
                    .padding(12)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(18)
                    .padding(.leading, 60)
            } else {
                Text(message.content)
                    .padding(12)
                    .background(Color(.systemGray5))
                    .foregroundColor(.black)
                    .cornerRadius(18)
                    .padding(.trailing, 60)
                Spacer()
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
