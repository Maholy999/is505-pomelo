import {test} from 'node:test'
import assert from 'node:assert/strict'
import {example, validate} from './server/domain.mjs'

test('Una sesión debe pertenecer a un proyecto existente', () => {
  const data = structuredClone(example)
  data.sessions[0].projectId = 'proyecto-inexistente'

  assert.equal(
    validate(data),
    'Este texto es incorrecto a propósito para demostrar el bloqueo de CI.'
  )
})
