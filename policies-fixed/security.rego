package main

deny contains msg if {
    input.kind == "Deployment"
    container := input.spec.template.spec.containers[_]
    container.securityContext.privileged == true
    msg := sprintf("POLÍTICA DE SEGURIDAD OPA: El contenedor '%v' tiene el modo privilegiado activo (privileged: true), lo cual está prohibido por normativas de la organización.", [container.name])
}

deny contains msg if {
    walk(input.resource, [path, value])
    path[count(path) - 1] == "privileged"
    value == true
    msg := sprintf("Terraform: modo privilegiado en %v.%v", [path[0], path[1]])
}
