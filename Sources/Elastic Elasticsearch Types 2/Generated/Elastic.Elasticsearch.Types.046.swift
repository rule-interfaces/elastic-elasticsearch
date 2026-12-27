public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataDescription: Hashable, Sendable, JSON.Coded {
        public var format: String?
        public var timeField: String?
        public var timeFormat: String?
        public var fieldDelimiter: String?

        public init(format: String? = nil, timeField: String? = nil, timeFormat: String? = nil, fieldDelimiter: String? = nil) {
            self.format = format
            self.timeField = timeField
            self.timeFormat = timeFormat
            self.fieldDelimiter = fieldDelimiter
        }
    }
}
