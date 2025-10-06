import SwiftUI

struct ContentView: View {
    @State private var weight: String = ""
    @State private var height: String = ""
    @State private var selectedUnit = 0
    @State private var bmi: Double = 0
    @State private var category: String = ""

    let units = ["Metric (kg/cm)", "Imperial (lbs/in)"]

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.purple.opacity(0.6)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("BMI Tracker")
                    .font(.system(size: 42, weight: .bold))
                    .foregroundColor(.white)

                Picker("Unit System", selection: $selectedUnit) {
                    ForEach(0..<units.count, id: \.self) { index in
                        Text(units[index])
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(selectedUnit == 0 ? "Weight (kg)" : "Weight (lbs)")
                            .foregroundColor(.white)
                            .font(.headline)

                        TextField("Enter weight", text: $weight)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text(selectedUnit == 0 ? "Height (cm)" : "Height (inches)")
                            .foregroundColor(.white)
                            .font(.headline)

                        TextField("Enter height", text: $height)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)

                Button(action: calculateBMI) {
                    Text("Calculate BMI")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(15)
                }
                .padding(.horizontal)

                if bmi > 0 {
                    VStack(spacing: 15) {
                        Text("Your BMI")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text(String(format: "%.1f", bmi))
                            .font(.system(size: 60, weight: .bold))
                            .foregroundColor(.white)

                        Text(category)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(categoryColor())
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)

                        Text(getBMIDescription())
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding()
                    .background(Color.white.opacity(0.2))
                    .cornerRadius(20)
                    .padding(.horizontal)
                }

                Spacer()
            }
            .padding(.top, 50)
        }
    }

    func calculateBMI() {
        guard let weightValue = Double(weight),
              let heightValue = Double(height),
              weightValue > 0,
              heightValue > 0 else {
            return
        }

        if selectedUnit == 0 {
            let heightInMeters = heightValue / 100
            bmi = weightValue / (heightInMeters * heightInMeters)
        } else {
            bmi = (weightValue / (heightValue * heightValue)) * 703
        }

        category = getBMICategory(bmi: bmi)
    }

    func getBMICategory(bmi: Double) -> String {
        switch bmi {
        case ..<18.5:
            return "Underweight"
        case 18.5..<25:
            return "Normal Weight"
        case 25..<30:
            return "Overweight"
        default:
            return "Obese"
        }
    }

    func categoryColor() -> Color {
        switch category {
        case "Underweight":
            return .blue
        case "Normal Weight":
            return .green
        case "Overweight":
            return .orange
        case "Obese":
            return .red
        default:
            return .gray
        }
    }

    func getBMIDescription() -> String {
        switch category {
        case "Underweight":
            return "BMI below 18.5"
        case "Normal Weight":
            return "BMI 18.5 - 24.9"
        case "Overweight":
            return "BMI 25 - 29.9"
        case "Obese":
            return "BMI 30 or greater"
        default:
            return ""
        }
    }
}

#Preview {
    ContentView()
}
