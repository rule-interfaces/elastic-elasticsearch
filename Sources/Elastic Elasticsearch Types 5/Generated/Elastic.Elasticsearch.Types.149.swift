public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmExplainLifecycleLifecycleExplainManaged: Hashable, Sendable, JSON.Coded {
        public var index: String
        public let managed: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged.Managed
        public var skip: Bool
        public var action: String?
        public var actionTime: Elastic.Elasticsearch.DateTime?
        public var actionTimeMillis: Int64?
        public var age: Elastic.Elasticsearch.Duration?
        public var ageInMillis: Int64?
        public var failedStep: String?
        public var failedStepRetryCount: Int64?
        public var indexCreationDate: Elastic.Elasticsearch.DateTime?
        public var indexCreationDateMillis: Int64?
        public var isAutoRetryableError: Bool?
        public var lifecycleDate: Elastic.Elasticsearch.DateTime?
        public var lifecycleDateMillis: Int64?
        public var phase: String?
        public var phaseTime: Elastic.Elasticsearch.DateTime?
        public var phaseTimeMillis: Int64?
        public var policy: String?
        public var previousStepInfo: [String: JSON]?
        public var repositoryName: String?
        public var snapshotName: String?
        public var shrinkIndexName: String?
        public var step: String?
        public var stepInfo: [String: JSON]?
        public var stepTime: Elastic.Elasticsearch.DateTime?
        public var stepTimeMillis: Int64?
        public var phaseExecution: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainPhaseExecution?
        public var timeSinceIndexCreation: Elastic.Elasticsearch.Duration?

        @inline(never)
        public init(
            index: String,
            skip: Bool,
            action: String? = nil,
            actionTime: Elastic.Elasticsearch.DateTime? = nil,
            actionTimeMillis: Int64? = nil,
            age: Elastic.Elasticsearch.Duration? = nil,
            ageInMillis: Int64? = nil,
            failedStep: String? = nil,
            failedStepRetryCount: Int64? = nil,
            indexCreationDate: Elastic.Elasticsearch.DateTime? = nil,
            indexCreationDateMillis: Int64? = nil,
            isAutoRetryableError: Bool? = nil,
            lifecycleDate: Elastic.Elasticsearch.DateTime? = nil,
            lifecycleDateMillis: Int64? = nil,
            phase: String? = nil,
            phaseTime: Elastic.Elasticsearch.DateTime? = nil,
            phaseTimeMillis: Int64? = nil,
            policy: String? = nil,
            previousStepInfo: [String: JSON]? = nil,
            repositoryName: String? = nil,
            snapshotName: String? = nil,
            shrinkIndexName: String? = nil,
            step: String? = nil,
            stepInfo: [String: JSON]? = nil,
            stepTime: Elastic.Elasticsearch.DateTime? = nil,
            stepTimeMillis: Int64? = nil,
            phaseExecution: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainPhaseExecution? = nil,
            timeSinceIndexCreation: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.index = index
            self.skip = skip
            self.action = action
            self.actionTime = actionTime
            self.actionTimeMillis = actionTimeMillis
            self.age = age
            self.ageInMillis = ageInMillis
            self.failedStep = failedStep
            self.failedStepRetryCount = failedStepRetryCount
            self.indexCreationDate = indexCreationDate
            self.indexCreationDateMillis = indexCreationDateMillis
            self.isAutoRetryableError = isAutoRetryableError
            self.lifecycleDate = lifecycleDate
            self.lifecycleDateMillis = lifecycleDateMillis
            self.phase = phase
            self.phaseTime = phaseTime
            self.phaseTimeMillis = phaseTimeMillis
            self.policy = policy
            self.previousStepInfo = previousStepInfo
            self.repositoryName = repositoryName
            self.snapshotName = snapshotName
            self.shrinkIndexName = shrinkIndexName
            self.step = step
            self.stepInfo = stepInfo
            self.stepTime = stepTime
            self.stepTimeMillis = stepTimeMillis
            self.phaseExecution = phaseExecution
            self.timeSinceIndexCreation = timeSinceIndexCreation
            self.managed = .`true`
        }

        private init(
            index: String,
            managed: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged.Managed,
            skip: Bool,
            action: String?,
            actionTime: Elastic.Elasticsearch.DateTime?,
            actionTimeMillis: Int64?,
            age: Elastic.Elasticsearch.Duration?,
            ageInMillis: Int64?,
            failedStep: String?,
            failedStepRetryCount: Int64?,
            indexCreationDate: Elastic.Elasticsearch.DateTime?,
            indexCreationDateMillis: Int64?,
            isAutoRetryableError: Bool?,
            lifecycleDate: Elastic.Elasticsearch.DateTime?,
            lifecycleDateMillis: Int64?,
            phase: String?,
            phaseTime: Elastic.Elasticsearch.DateTime?,
            phaseTimeMillis: Int64?,
            policy: String?,
            previousStepInfo: [String: JSON]?,
            repositoryName: String?,
            snapshotName: String?,
            shrinkIndexName: String?,
            step: String?,
            stepInfo: [String: JSON]?,
            stepTime: Elastic.Elasticsearch.DateTime?,
            stepTimeMillis: Int64?,
            phaseExecution: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainPhaseExecution?,
            timeSinceIndexCreation: Elastic.Elasticsearch.Duration?
        ) {
            self.index = index
            self.managed = managed
            self.skip = skip
            self.action = action
            self.actionTime = actionTime
            self.actionTimeMillis = actionTimeMillis
            self.age = age
            self.ageInMillis = ageInMillis
            self.failedStep = failedStep
            self.failedStepRetryCount = failedStepRetryCount
            self.indexCreationDate = indexCreationDate
            self.indexCreationDateMillis = indexCreationDateMillis
            self.isAutoRetryableError = isAutoRetryableError
            self.lifecycleDate = lifecycleDate
            self.lifecycleDateMillis = lifecycleDateMillis
            self.phase = phase
            self.phaseTime = phaseTime
            self.phaseTimeMillis = phaseTimeMillis
            self.policy = policy
            self.previousStepInfo = previousStepInfo
            self.repositoryName = repositoryName
            self.snapshotName = snapshotName
            self.shrinkIndexName = shrinkIndexName
            self.step = step
            self.stepInfo = stepInfo
            self.stepTime = stepTime
            self.stepTimeMillis = stepTimeMillis
            self.phaseExecution = phaseExecution
            self.timeSinceIndexCreation = timeSinceIndexCreation
        }
    }
}

extension Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged.Managed {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainManaged {
    public enum Managed: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `true`
    }
}
