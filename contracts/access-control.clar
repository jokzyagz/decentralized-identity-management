;; Access Control Smart Contract
(define-constant CONTRACT_OWNER tx-sender)
(define-data-var next-permission-id uint u1)
(define-map permissions { permission-id: uint } { identity: principal, resource-id: (string-ascii 128), permission-type: uint })
(define-public (grant-permission (identity principal) (resource-id (string-ascii 128)) (permission-type uint)) (begin (map-set permissions { permission-id: (var-get next-permission-id) } { identity: identity, resource-id: resource-id, permission-type: permission-type }) (var-set next-permission-id (+ (var-get next-permission-id) u1)) (ok true)))
(define-read-only (get-permission (permission-id uint)) (map-get? permissions { permission-id: permission-id }))
