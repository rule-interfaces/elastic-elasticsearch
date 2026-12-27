public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherPagerDutyAction: Hashable, Sendable, JSON.Coded {
        public var attachPayload: Bool
        public var description: String
        public var incidentKey: String
        public var account: String?
        public var client: String?
        public var clientUrl: String?
        public var contexts: [Elastic.Elasticsearch.WatcherPagerDutyContext]?
        public var eventType: Elastic.Elasticsearch.WatcherPagerDutyAction.EventType?
        public var proxy: Elastic.Elasticsearch.WatcherPagerDutyEventProxy?

        public init(
            attachPayload: Bool,
            description: String,
            incidentKey: String,
            account: String? = nil,
            client: String? = nil,
            clientUrl: String? = nil,
            contexts: [Elastic.Elasticsearch.WatcherPagerDutyContext]? = nil,
            eventType: Elastic.Elasticsearch.WatcherPagerDutyAction.EventType? = nil,
            proxy: Elastic.Elasticsearch.WatcherPagerDutyEventProxy? = nil
        ) {
            self.attachPayload = attachPayload
            self.description = description
            self.incidentKey = incidentKey
            self.account = account
            self.client = client
            self.clientUrl = clientUrl
            self.contexts = contexts
            self.eventType = eventType
            self.proxy = proxy
        }
    }
}

extension Elastic.Elasticsearch.WatcherPagerDutyAction.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "resolve": .resolve
            case "acknowledge": .acknowledge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trigger: "trigger"
        case .resolve: "resolve"
        case .acknowledge: "acknowledge"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherPagerDutyAction {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case resolve
        case acknowledge
        case other(String)
    }
}
