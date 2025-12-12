import XCTest
import Combine
@testable import GananceAssessment

@MainActor
final class DeviceSyncViewModelTests: XCTestCase {
    
    var viewModel: DeviceSyncViewModel!
    var mockService: MockDeviceService!
    var mockCache: MockCache!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        mockService = MockDeviceService()
        mockCache = MockCache()
        cancellables = []
        
        viewModel = DeviceSyncViewModel(
            deviceService: mockService,
            cache: mockCache
        )
    }
    
    override func tearDown() {
        viewModel = nil
        mockService = nil
        mockCache = nil
        cancellables = nil
        super.tearDown()
    }
    
    // MARK: - Tests to connectAndSync()
    
    func test_connectAndSync_success_updatesStateAndData() {
        // GIVEN
        mockService.shouldFailConnect = false
        mockService.shouldFailFetch = false
        
        let expectation = XCTestExpectation(description: "State should verify sequence and end in .success")
        
        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .success = state {
                    expectation.fulfill()
                } else if case .failure = state {
                    XCTFail("Should not fail in success scenario")
                }
            }
            .store(in: &cancellables)
        
        // WHEN
        viewModel.connectAndSync()
        
        // THEN
        wait(for: [expectation], timeout: 2.0)
        XCTAssertNotNil(viewModel.healthData, "HealthData debería tener datos")
        XCTAssertNotNil(viewModel.lastSyncDate, "LastSyncDate debería tener fecha")
        XCTAssertNotNil(mockCache.savedData, "El caché debería haber guardado los datos")
    }
    
    func test_connectAndSync_connectionFailure_updatesStateToFailure() {
        // GIVEN
        mockService.shouldFailConnect = true
        
        let expectation = XCTestExpectation(description: "State should end in .failure")
        
        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .failure(let message) = state {
                    XCTAssertEqual(message, "Connection failed")
                    expectation.fulfill()
                } else if case .success = state {
                    XCTFail("Should not succeed when connection fails")
                }
            }
            .store(in: &cancellables)
        
        // WHEN
        viewModel.connectAndSync()
        
        // THEN
        wait(for: [expectation], timeout: 2.0)
        
        XCTAssertNil(viewModel.healthData)
        XCTAssertNil(mockCache.savedData)
    }
}
