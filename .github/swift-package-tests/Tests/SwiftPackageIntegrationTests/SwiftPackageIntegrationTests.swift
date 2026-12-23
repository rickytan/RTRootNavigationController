import ObjectiveCConsumer
import RTInteractivePush
import RTRootNavigationController
import UIKit
import XCTest

private final class InteractivePushSwiftRootViewController: UIViewController {
    var nextViewController: UIViewController?

    override func rt_nextSibling() -> UIViewController? {
        nextViewController
    }
}

final class SwiftPackageIntegrationTests: XCTestCase {
    @MainActor
    func testSwiftConsumerCanUseNavigationAndCategory() {
        let root = UIViewController()
        let navigation = RTRootNavigationController(rootViewController: root)
        let detail = UIViewController()

        navigation.pushViewController(detail, animated: false)
        detail.rt_disableInteractivePop = true

        XCTAssertTrue(root.rt_navigationController === navigation)
        XCTAssertTrue(detail.rt_navigationController === navigation)
        XCTAssertTrue(navigation.rt_topViewController === detail)
        XCTAssertEqual(navigation.rt_viewControllers.count, 2)
        XCTAssertTrue(detail.rt_disableInteractivePop)
    }

    @MainActor
    func testObjectiveCConsumerCanUseNavigationAndCategory() {
        XCTAssertTrue(ObjectiveCConsumerSmokeTest())
    }

    @MainActor
    func testSwiftConsumerCanUseInteractivePush() {
        let root = InteractivePushSwiftRootViewController()
        let next = UIViewController()
        root.nextViewController = next
        let navigation = RTRootNavigationController(rootViewController: root)

        XCTAssertTrue(navigation.topViewController?.rt_nextSibling() === next)
        root.nextViewController = nil
        XCTAssertNil(navigation.topViewController?.rt_nextSibling())

        navigation.loadViewIfNeeded()

        XCTAssertFalse(navigation.rt_isInteractivePushEnabled)
        navigation.rt_isInteractivePushEnabled = true
        XCTAssertTrue(navigation.rt_interactivePushGestureRecognizer?.view === navigation.view)
        navigation.rt_isInteractivePushEnabled = false
        XCTAssertNil(navigation.rt_interactivePushGestureRecognizer)
    }

    @MainActor
    func testObjectiveCConsumerCanUseInteractivePush() {
        XCTAssertTrue(ObjectiveCConsumerInteractivePushSmokeTest())
    }
}
