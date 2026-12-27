public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAliasesResponseBody: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var errors: Bool?

        public init(acknowledged: Bool, errors: Bool? = nil) {
            self.acknowledged = acknowledged
            self.errors = errors
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexTemplateDataStreamConfiguration: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool?
        public var allowCustomRouting: Bool?

        public init(hidden: Bool? = nil, allowCustomRouting: Bool? = nil) {
            self.hidden = hidden
            self.allowCustomRouting = allowCustomRouting
        }
    }
}
