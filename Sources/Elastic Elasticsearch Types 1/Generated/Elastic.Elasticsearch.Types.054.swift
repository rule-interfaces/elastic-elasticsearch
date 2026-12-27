public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorIngestPipelineParams: Hashable, Sendable, JSON.Coded {
        public var extractBinaryContent: Bool
        public var name: String
        public var reduceWhitespace: Bool
        public var runMlInference: Bool

        public init(extractBinaryContent: Bool, name: String, reduceWhitespace: Bool, runMlInference: Bool) {
            self.extractBinaryContent = extractBinaryContent
            self.name = name
            self.reduceWhitespace = reduceWhitespace
            self.runMlInference = runMlInference
        }
    }
}
