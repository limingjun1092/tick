import SwiftUI

struct ContentView: View {
    @State private var count = 0
    @State private var showingAlert = false
    
    var body: some View {
        VStack(spacing: 25) {
            // 标题
            Text("智能计数器")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            // 计数显示
            Text("\(count)")
                .font(.system(size: 80, weight: .bold))
                .foregroundColor(count == 0 ? .primary : (count > 0 ? .green : .red))
                .animation(.easeInOut(duration: 0.2), value: count)
            
            // 按钮区域
            HStack(spacing: 20) {
                // 减1按钮
                Button(action: {
                    withAnimation {
                        self.count = max(-100, self.count - 1)
                    }
                }) {
                    Text("-1")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 100)
                        .background(Color.orange)
                        .cornerRadius(10)
                }
                
                // 加1按钮
                Button(action: {
                    withAnimation {
                        self.count += 1
                    }
                }) {
                    Text("+1")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 100)
                        .background(Color.green)
                        .cornerRadius(10)
                }
            }
            
            HStack(spacing: 20) {
                // 重置按钮
                Button(action: {
                    withAnimation {
                        self.count = 0
                    }
                }) {
                    Text("重置")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 100)
                        .background(Color.red)
                        .cornerRadius(10)
                }
                
                // 设置特定值按钮
                Button(action: {
                    self.showingAlert = true
                }) {
                    Text("设置")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 100)
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .alert("设置计数器值", isPresented: $showingAlert, actions: {
                    TextField("值", value: $count, formatter: NumberFormatter())
                    Button("确定", action: {})
                    Button("取消", role: .cancel, action: {})
                }, message: {
                    Text("请输入新的计数器值")
                })
            }
            
            Spacer()
            
            // 底部说明
            Text("点击按钮调整计数器值")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .preferredColorScheme(.light) // 强制使用亮色模式，移除此行以支持暗黑模式
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
