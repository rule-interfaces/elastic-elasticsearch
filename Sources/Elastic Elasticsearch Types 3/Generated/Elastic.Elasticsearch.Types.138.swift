public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageRuntimeFieldTypes: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var fieldTypes: [Elastic.Elasticsearch.XpackUsageRuntimeFieldsType]

        public init(available: Bool, enabled: Bool, fieldTypes: [Elastic.Elasticsearch.XpackUsageRuntimeFieldsType]) {
            self.available = available
            self.enabled = enabled
            self.fieldTypes = fieldTypes
        }
    }
}
