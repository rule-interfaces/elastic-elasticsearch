public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCustomServiceSettings: Hashable, Sendable, JSON.Coded {
        public var request: Elastic.Elasticsearch.InferenceCustomRequestParams
        public var response: Elastic.Elasticsearch.InferenceCustomResponseParams
        public var secretParameters: [String: String]
        public var batchSize: Int64?
        public var headers: [String: String]?
        public var inputType: [String: String]?
        public var queryParameters: [[String]]?
        public var url: String?

        public init(
            request: Elastic.Elasticsearch.InferenceCustomRequestParams,
            response: Elastic.Elasticsearch.InferenceCustomResponseParams,
            secretParameters: [String: String],
            batchSize: Int64? = nil,
            headers: [String: String]? = nil,
            inputType: [String: String]? = nil,
            queryParameters: [[String]]? = nil,
            url: String? = nil
        ) {
            self.request = request
            self.response = response
            self.secretParameters = secretParameters
            self.batchSize = batchSize
            self.headers = headers
            self.inputType = inputType
            self.queryParameters = queryParameters
            self.url = url
        }
    }
}
