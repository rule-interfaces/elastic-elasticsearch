public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesPutDataStreamSettingsIndexSettingResults: Hashable, Sendable, JSON.Coded {
        public var appliedToDataStreamOnly: [String]
        public var appliedToDataStreamAndBackingIndices: [String]
        public var errors: [Elastic.Elasticsearch.IndicesPutDataStreamSettingsDataStreamSettingsError]?

        public init(appliedToDataStreamOnly: [String], appliedToDataStreamAndBackingIndices: [String], errors: [Elastic.Elasticsearch.IndicesPutDataStreamSettingsDataStreamSettingsError]? = nil) {
            self.appliedToDataStreamOnly = appliedToDataStreamOnly
            self.appliedToDataStreamAndBackingIndices = appliedToDataStreamAndBackingIndices
            self.errors = errors
        }
    }
}
