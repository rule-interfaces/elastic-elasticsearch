public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherTimeOfYear: Hashable, Sendable, JSON.Coded {
        public var at: [String]
        public var int: [Elastic.Elasticsearch.WatcherTimeOfYear.Int]
        public var on: [Int64]

        public init(at: [String], int: [Elastic.Elasticsearch.WatcherTimeOfYear.Int], on: [Int64]) {
            self.at = at
            self.int = int
            self.on = on
        }
    }
}

extension Elastic.Elasticsearch.WatcherTimeOfYear.Int {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "january": .january
            case "february": .february
            case "march": .march
            case "april": .april
            case "may": .may
            case "june": .june
            case "july": .july
            case "august": .august
            case "september": .september
            case "october": .october
            case "november": .november
            case "december": .december
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .january: "january"
        case .february: "february"
        case .march: "march"
        case .april: "april"
        case .may: "may"
        case .june: "june"
        case .july: "july"
        case .august: "august"
        case .september: "september"
        case .october: "october"
        case .november: "november"
        case .december: "december"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherTimeOfYear {
    public enum Int: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case january
        case february
        case march
        case april
        case may
        case june
        case july
        case august
        case september
        case october
        case november
        case december
        case other(String)
    }
}
