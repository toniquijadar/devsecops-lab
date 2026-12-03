package main

deny contains msg if {
    input.kind == "Deployment"
    container := input.spec.template.spec.containers[_]
    container.securityContext.privileged == true
    msg := sprintf("POLÍTICA DE SEGURIDAD OPA: El contenedor '%v' tiene el modo privilegiado activo (privileged: true), lo cual está prohibido por normativas de la organización.", [container.name])
}
