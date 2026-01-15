import Combine
import Foundation

class SuperVipPromoViewModel: ObservableObject {
    
    @Published var modelPublisher: SuperVipPromoModel?
    
    private var cancellables = Set<AnyCancellable>()

    func sendDataToView(withBottomButton: Bool = true) {
        if withBottomButton {
            modelPublisher = mockDataWithBottomButton
        } else {
            modelPublisher = mockDataWithoutBottomButton
        }
    }
}

private extension SuperVipPromoViewModel {
    
    /// Mock данные с нижней кнопкой (состояние 1)
    var mockDataWithBottomButton: SuperVipPromoModel {
        SuperVipPromoModel(
            mainLabelText: "Супер VIP на 30 дней",
            descriptionLabelText: "Только до 15 января вы можете подключить Супер VIP на 30 дней вместо 90 дней. Попробуйте полный безлимит всего за 45 000 UZS.",
            imageName: "premium",
            cashbackLabelText: "Вы получите кешбэк до 15%",
            connectButtonText: "Изменить сейчас",
            bottomButtonText: "Изменить с 6 октября",
            showBottomButton: true
        )
    }
    
    /// Mock данные без нижней кнопки (состояние 2)
    var mockDataWithoutBottomButton: SuperVipPromoModel {
        SuperVipPromoModel(
            mainLabelText: "Супер VIP на 30 дней",
            descriptionLabelText: "Только до 15 января вы можете подключить Супер VIP на 30 дней вместо 90 дней. Попробуйте полный безлимит всего за 45 000 UZS.",
            imageName: "premium",
            cashbackLabelText: "Вы получите кешбэк до 15%",
            connectButtonText: "Подключить",
            bottomButtonText: "",
            showBottomButton: false
        )
    }
}
