import React from 'react';

interface TagSegment {
  text: string;
  bold: boolean;
  italic: boolean;
  underline: boolean;
  color: string | null;
}

/**
 * Safely parses Free Fire rich-text formatting tags such as
 * `[b][c][FF0000]IG: osthir.fapor` into safe React span elements.
 */
export function renderFreeFireBio(raw: string): React.ReactNode {
  if (!raw) return <span className="text-slate-500">(empty)</span>;

  const segments: TagSegment[] = [];
  let bold = false;
  let italic = false;
  let underline = false;
  let color: string | null = null;

  const tokenRegex = /(\[(?:[bciub]|\/[bciu]|[0-9A-Fa-f]{6})\])/g;
  const parts = raw.split(tokenRegex);

  for (const part of parts) {
    if (!part) continue;
    const lower = part.toLowerCase();
    if (lower === '[b]') {
      bold = true;
    } else if (lower === '[/b]') {
      bold = false;
    } else if (lower === '[i]') {
      italic = true;
    } else if (lower === '[/i]') {
      italic = false;
    } else if (lower === '[u]') {
      underline = true;
    } else if (lower === '[/u]') {
      underline = false;
    } else if (lower === '[c]') {
      // [c] opens color group in Free Fire signatures
    } else if (/^\[[0-9a-fA-F]{6}\]$/.test(part)) {
      color = `#${part.slice(1, 7)}`;
    } else {
      segments.push({ text: part, bold, italic, underline, color });
    }
  }

  return (
    <span>
      {segments.map((seg, idx) => (
        <span
          key={idx}
          style={seg.color ? { color: seg.color } : undefined}
          className={[
            seg.bold ? 'font-bold' : '',
            seg.italic ? 'italic' : '',
            seg.underline ? 'underline' : '',
          ]
            .filter(Boolean)
            .join(' ')}
        >
          {seg.text}
        </span>
      ))}
    </span>
  );
}
