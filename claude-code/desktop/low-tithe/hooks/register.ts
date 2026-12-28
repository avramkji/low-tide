import type { Register, ThemeColorInputs, ThemeSetArgs } from 'claude-code'

import { makeColors } from './make-colors.js'

// Low Tithe: the muted, low-glare dark theme from vscode/, for the Claude desktop app.
// The text is deliberately soft (about 5:1 to 6.5:1), not high contrast.
const { theme } = makeColors({
  label: 'Low Tithe',
  only: 'dark',
  dark: {
    roles: { accent: '#6696c4', danger: '#c66a62', success: '#93a05a', warning: '#bb9c55', pro: '#8a8cc4' },
    git: { added: '#93a05a', removed: '#c66a62', modified: '#7a9bb8', merged: '#8a8cc4', closed: '#b87068', conflicting: '#bb7aa0', draft: '#7c8f91' },
    gray: {
      anchors: {
        'surface-0': '#0a232a',
        'surface-1': '#0d2830',
        'surface-2': '#0f2c35',
        'surface-3': '#10303a',
        'text-primary': '#a0aeaa',
        'text-secondary': '#8b9a9a',
        'text-muted': '#7c8f91',
      },
    },
  },
})

// The app tints highlights with the warning fill. Low Tithe's own yellow is too light there:
// soft text would fall under 3:1 and Desktop would then ignore the whole theme.
const dark: ThemeColorInputs = {
  ...theme.inputs.dark,
  'role-warning-fill': '#8f7740',
  'role-warning-fill-hover': '#7f6a39',
}
const colors: ThemeSetArgs['colors'] = { ...theme, inputs: { dark } }

const LOOK: ThemeSetArgs = { colors, overrideColorScheme: 'dark' }

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    await $.theme.set(LOOK)
    return next(e)
  })
}
