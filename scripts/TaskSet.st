PjlEntity subclass: TaskSet [

    beforeCreate: ctx [
        (ctx payload) at: 'name' put: 'TestName'.
        ^ctx
    ]

	action_start: ctx    [
        ctx patch: (PjlJsonObject basicNew).
        ctx patch initialize.
        ctx patch at: 'status' put: 'open'.
        ^ctx
    ]

	action_finalize: ctx [ ^ctx ]
	action_cancel: ctx   [ ^ctx ]

    beforeDraftActivate: ctx [
        | draft |
        draft := ctx current at: 'draft'.
        (draft at: 'city') = 'Hannover'
        ifFalse: [self error: 'Stadt ist nicht Hannover'].
        ^ctx
    ]
]