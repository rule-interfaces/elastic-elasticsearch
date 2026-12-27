public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorDependency: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var value: Elastic.Elasticsearch.ScalarValue

        public init(field: String, value: Elastic.Elasticsearch.ScalarValue) {
            self.field = field
            self.value = value
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorSelectOption: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: Elastic.Elasticsearch.ScalarValue

        public init(label: String, value: Elastic.Elasticsearch.ScalarValue) {
            self.label = label
            self.value = value
        }
    }
}
