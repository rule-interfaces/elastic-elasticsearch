public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherPagerDutyContext: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.WatcherPagerDutyContext.TypeValue
        public var href: String?
        public var src: String?

        public init(type: Elastic.Elasticsearch.WatcherPagerDutyContext.TypeValue, href: String? = nil, src: String? = nil) {
            self.type = type
            self.href = href
            self.src = src
        }
    }
}

extension Elastic.Elasticsearch.WatcherPagerDutyContext.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "link": .link
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .link: "link"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherPagerDutyContext {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case image
        case other(String)
    }
}
