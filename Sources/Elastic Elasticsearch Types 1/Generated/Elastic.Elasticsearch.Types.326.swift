public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesPutDataStreamSettingsDataStreamSettingsError: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var error: String

        public init(index: String, error: String) {
            self.index = index
            self.error = error
        }
    }
}
