;; Identity Registry Smart Contract
(define-constant CONTRACT_OWNER tx-sender)
(define-data-var next-identity-id uint u1)
(define-map identities { did: (string-ascii 128) } { owner: principal, name: (string-utf8 100), created-at: uint })
(define-public (create-identity (did (string-ascii 128)) (name (string-utf8 100))) (begin (map-set identities { did: did } { owner: tx-sender, name: name, created-at: u1 }) (ok did)))
(define-read-only (get-identity (did (string-ascii 128))) (map-get? identities { did: did }))
