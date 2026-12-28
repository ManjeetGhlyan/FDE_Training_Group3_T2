import { render, screen } from '@testing-library/react'
import { vi } from 'vitest'
import App from './App'

describe('App', () => {
  it('renders the heading', () => {
    vi.spyOn(globalThis, 'fetch').mockResolvedValue(
      Response.json({ status: 'ok', version: '0.1.0' }),
    )
    render(<App />)
    expect(screen.getByRole('heading', { name: 'App' })).toBeInTheDocument()
  })
})
