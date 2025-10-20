//
//  Untitled.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation

@propertyWrapper
struct LocalStorage<T: Codable> {
    private let key: String
    private let defaultValue: T
    private let suite: Suite

    init(key: String, defaultValue: T, suite: Suite = .default) {
        self.key = key
        self.defaultValue = defaultValue
        self.suite = suite
    }

    var wrappedValue: T {
        get {
            guard let data = getUserDefault().object(forKey: key) as? Data else { return defaultValue }

            let value = try? JSONDecoder().decode(T.self, from: data)
            return value ?? defaultValue
        }
        set {
            let data = try? JSONEncoder().encode(newValue)
            getUserDefault().set(data, forKey: key)
        }
    }

    private func getUserDefault() -> UserDefaults {
        switch suite {
            case .default:
                return UserDefaults.standard
            case let .custom(name):
                return UserDefaults(suiteName: name.rawValue)!
        }
    }

}

extension LocalStorage {

    enum Suite {
        case `default`
        case custom(name: Name)

        struct Name: Hashable, Equatable, RawRepresentable, ExpressibleByStringLiteral {
            var rawValue: String

            init(rawValue: String) {
                self.rawValue = rawValue
            }

            init(_ rawValue: String) {
                self.rawValue = rawValue
            }

            init(stringLiteral value: StringLiteralType) {
                rawValue = value
            }
        }
    }

}

extension UserDefaults {
    typealias DefaultLocalStorage = LocalStorage<String>

    func removeAllData(for suite: DefaultLocalStorage.Suite) {
        switch suite {
            case .default:
                removePersistentDomain(forName: Bundle.main.bundleIdentifier!)
            case let .custom(name):
                removePersistentDomain(forName: name.rawValue)
        }
    }

}
