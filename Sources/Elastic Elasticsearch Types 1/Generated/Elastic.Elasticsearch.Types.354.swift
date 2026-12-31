public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsHoltWintersModelSettings: Hashable, Sendable, JSON.Coded {
        public var alpha: Double?
        public var beta: Double?
        public var gamma: Double?
        public var pad: Bool?
        public var period: Int64?
        public var type: Elastic.Elasticsearch.AggregationsHoltWintersModelSettings.TypeValue?

        public init(
            alpha: Double? = nil,
            beta: Double? = nil,
            gamma: Double? = nil,
            pad: Bool? = nil,
            period: Int64? = nil,
            type: Elastic.Elasticsearch.AggregationsHoltWintersModelSettings.TypeValue? = nil
        ) {
            self.alpha = alpha
            self.beta = beta
            self.gamma = gamma
            self.pad = pad
            self.period = period
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.AggregationsHoltWintersModelSettings.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "mult": .mult
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .mult: "mult"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsHoltWintersModelSettings {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case mult
        case other(String)
    }
}
