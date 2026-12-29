PjlEntity subclass: Task [
	action_start: ctx    [ self at: 'status' put: 'in_progress' ]
	action_finalize: ctx [ self at: 'status' put: 'done' ]
	action_cancel: ctx   [ self at: 'status' put: 'cancelled' ]

]
