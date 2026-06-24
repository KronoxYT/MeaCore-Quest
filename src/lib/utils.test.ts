import { describe, it, expect } from 'vitest';
import { cn } from './utils';

describe('utils formatters', () => {
  it('cn() merges tailwind classes safely', () => {
    const defaultClasses = 'px-4 py-2 bg-blue-500';
    const activeClasses = 'bg-red-500';
    
    // Confirms tailwind-merge resolves conflicts correctly
    const result = cn(defaultClasses, activeClasses);
    expect(result).toBe('px-4 py-2 bg-red-500');
  });

  it('cn() handles conditional classes', () => {
    const isActive = true;
    const result = cn('text-sm', isActive && 'font-bold', !isActive && 'hidden');
    expect(result).toBe('text-sm font-bold');
  });
});
