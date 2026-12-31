public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherTimeOfWeek: Hashable, Sendable, JSON.Coded {
        public var at: [String]
        public var on: [Elastic.Elasticsearch.WatcherTimeOfWeek.On]

        public init(at: [String], on: [Elastic.Elasticsearch.WatcherTimeOfWeek.On]) {
            self.at = at
            self.on = on
        }
    }
}

extension Elastic.Elasticsearch.WatcherTimeOfWeek.On {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sunday": .sunday
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sunday: "sunday"
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherTimeOfWeek {
    public enum On: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sunday
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case other(String)
    }
}
