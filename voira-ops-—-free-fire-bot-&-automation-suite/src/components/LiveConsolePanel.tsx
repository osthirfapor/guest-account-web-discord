import { useEffect, useMemo, useRef, useState } from 'react';
import { motion } from 'framer-motion';
import { Check, Copy, Search, Terminal, Trash2 } from 'lucide-react';
import type { ToastItem } from '../types';

interface LiveConsolePanelProps {
  logs: string[];
  onClearLogs: () => Promise<void>;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

const LOG_FILTERS = ['ALL', 'BOT', 'UDP', 'GUEST', 'LIKE', 'VISIT', 'SPAM', 'MGR'] as const;

export function LiveConsolePanel({ logs, onClearLogs, addToast }: LiveConsolePanelProps) {
  const [filterTag, setFilterTag] = useState<(typeof LOG_FILTERS)[number]>('ALL');
  const [search, setSearch] = useState('');
  const [autoScroll, setAutoScroll] = useState(true);
  const [copied, setCopied] = useState(false);
  const containerRef = useRef<HTMLDivElement | null>(null);

  const visibleLogs = useMemo(() => {
    const q = search.trim().toLowerCase();
    return logs.filter((line) => {
      if (filterTag !== 'ALL' && !line.includes(`[${filterTag}]`)) return false;
      if (q && !line.toLowerCase().includes(q)) return false;
      return true;
    });
  }, [logs, filterTag, search]);

  useEffect(() => {
    if (autoScroll && containerRef.current) {
      containerRef.current.scrollTop = containerRef.current.scrollHeight;
    }
  }, [visibleLogs, autoScroll]);

  async function handleCopyLogs() {
    try {
      await navigator.clipboard.writeText(visibleLogs.join('\n'));
      setCopied(true);
      addToast({ kind: 'success', title: `Copied ${visibleLogs.length} log line(s)` });
      setTimeout(() => setCopied(false), 1400);
    } catch {
      addToast({ kind: 'error', title: 'Clipboard blocked' });
    }
  }

  return (
    <motion.section
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.2 }}
      className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
    >
      <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-800/80 pb-4">
        <div className="flex items-center gap-2">
          <Terminal className="h-4 w-4 text-emerald-400" />
          <h3 className="font-display text-base font-semibold text-slate-100">
            Live Engine Console ({visibleLogs.length})
          </h3>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <div className="relative">
            <Search className="pointer-events-none absolute top-2 left-2.5 h-3.5 w-3.5 text-slate-500" />
            <input
              type="text"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder="Filter logs..."
              className="w-44 rounded-lg border border-slate-700 bg-[#090D16] py-1.5 pr-3 pl-8 text-xs text-slate-100 placeholder:text-slate-600 focus:border-emerald-500 focus:outline-none"
            />
          </div>

          <label className="inline-flex cursor-pointer items-center gap-1.5 rounded-lg border border-slate-700 bg-[#090D16] px-2.5 py-1.5 text-xs text-slate-300">
            <input
              type="checkbox"
              checked={autoScroll}
              onChange={(e) => setAutoScroll(e.target.checked)}
              className="accent-emerald-500"
            />
            Follow
          </label>

          <button
            type="button"
            onClick={handleCopyLogs}
            className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-2.5 py-1.5 text-xs font-medium text-slate-200 hover:bg-slate-800"
          >
            {copied ? (
              <Check className="h-3.5 w-3.5 text-emerald-400" />
            ) : (
              <Copy className="h-3.5 w-3.5" />
            )}
            Copy
          </button>

          <button
            type="button"
            onClick={onClearLogs}
            className="inline-flex items-center gap-1.5 rounded-lg border border-rose-500/30 bg-rose-500/10 px-2.5 py-1.5 text-xs font-medium text-rose-300 hover:bg-rose-500/20"
          >
            <Trash2 className="h-3.5 w-3.5" />
            Clear
          </button>
        </div>
      </div>

      {/* Category Filter Row */}
      <div className="mt-3 flex flex-wrap gap-1.5">
        {LOG_FILTERS.map((tag) => {
          const active = filterTag === tag;
          return (
            <button
              key={tag}
              type="button"
              onClick={() => setFilterTag(tag)}
              className={`rounded-md px-2.5 py-1 font-mono text-[11px] font-medium transition ${
                active
                  ? 'bg-emerald-500 text-slate-950'
                  : 'border border-slate-800 bg-[#090D16] text-slate-400 hover:text-slate-200'
              }`}
            >
              {tag}
            </button>
          );
        })}
      </div>

      {/* Log Stream Output */}
      <div
        ref={containerRef}
        className="mt-3 h-[480px] overflow-y-auto rounded-lg border border-slate-800/90 bg-[#070A11] p-3.5 font-mono text-xs leading-relaxed"
      >
        {visibleLogs.length === 0 ? (
          <div className="py-12 text-center text-slate-600">No log entries match this filter.</div>
        ) : (
          visibleLogs.map((line, i) => {
            const isErr =
              line.includes('ERROR') || line.includes('FAIL') || line.includes('failed');
            const isOk =
              line.includes('Team Code') ||
              line.includes('Created') ||
              line.includes('OK') ||
              line.includes('CONNECTED');
            return (
              <div
                key={i}
                className={`whitespace-pre-wrap break-all py-0.5 ${
                  isErr ? 'text-rose-400' : isOk ? 'text-emerald-300' : 'text-slate-300'
                }`}
              >
                {line}
              </div>
            );
          })
        )}
      </div>
    </motion.section>
  );
}
