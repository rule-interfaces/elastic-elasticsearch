public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlCategory: Hashable, Sendable, JSON.Coded {
        public var categoryId: Int64
        public var examples: [String]
        public var jobId: String
        public var maxMatchingLength: Int64
        public var regex: String
        public var terms: String
        public var resultType: String
        public var mlcategory: String
        public var grokPattern: String?
        public var partitionFieldName: String?
        public var partitionFieldValue: String?
        public var numMatches: Int64?
        public var preferredToCategories: [String]?
        public var p: String?

        public init(
            categoryId: Int64,
            examples: [String],
            jobId: String,
            maxMatchingLength: Int64,
            regex: String,
            terms: String,
            resultType: String,
            mlcategory: String,
            grokPattern: String? = nil,
            partitionFieldName: String? = nil,
            partitionFieldValue: String? = nil,
            numMatches: Int64? = nil,
            preferredToCategories: [String]? = nil,
            p: String? = nil
        ) {
            self.categoryId = categoryId
            self.examples = examples
            self.jobId = jobId
            self.maxMatchingLength = maxMatchingLength
            self.regex = regex
            self.terms = terms
            self.resultType = resultType
            self.mlcategory = mlcategory
            self.grokPattern = grokPattern
            self.partitionFieldName = partitionFieldName
            self.partitionFieldValue = partitionFieldValue
            self.numMatches = numMatches
            self.preferredToCategories = preferredToCategories
            self.p = p
        }
    }
}
