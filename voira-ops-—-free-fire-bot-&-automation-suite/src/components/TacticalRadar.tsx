import { useEffect, useRef } from 'react';
import type { BotStateSnapshot } from '../types';

interface TacticalRadarProps {
  state: BotStateSnapshot;
}

export function TacticalRadar({ state }: TacticalRadarProps) {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    let animId = 0;
    let angle = 0;

    const render = () => {
      const dpr = window.devicePixelRatio || 1;
      const w = canvas.clientWidth;
      const h = canvas.clientHeight;
      if (w < 48 || h < 48) {
        animId = requestAnimationFrame(render);
        return;
      }
      if (canvas.width !== w * dpr || canvas.height !== h * dpr) {
        canvas.width = w * dpr;
        canvas.height = h * dpr;
      }
      ctx.save();
      ctx.scale(dpr, dpr);
      ctx.clearRect(0, 0, w, h);

      const cx = w / 2;
      const cy = h / 2;
      const radius = Math.max(12, Math.min(cx, cy) - 18);

      // Subtle tactical grid
      ctx.strokeStyle = 'rgba(51, 65, 85, 0.35)';
      ctx.lineWidth = 1;
      for (const frac of [0.25, 0.5, 0.75, 1]) {
        ctx.beginPath();
        ctx.arc(cx, cy, radius * frac, 0, Math.PI * 2);
        ctx.stroke();
      }
      ctx.beginPath();
      ctx.moveTo(cx - radius, cy);
      ctx.lineTo(cx + radius, cy);
      ctx.moveTo(cx, cy - radius);
      ctx.lineTo(cx, cy + radius);
      ctx.stroke();

      // Active radar sweep if in_match or lobby
      if (state.running) {
        angle = (angle + (state.phase === 'in_match' ? 0.035 : 0.015)) % (Math.PI * 2);
        const grad = ctx.createRadialGradient(cx, cy, 4, cx, cy, radius);
        grad.addColorStop(0, 'rgba(16, 185, 129, 0.16)');
        grad.addColorStop(1, 'rgba(16, 185, 129, 0.0)');
        ctx.fillStyle = grad;
        ctx.beginPath();
        ctx.moveTo(cx, cy);
        ctx.arc(cx, cy, radius, angle - 0.55, angle);
        ctx.closePath();
        ctx.fill();

        ctx.strokeStyle = 'rgba(16, 185, 129, 0.55)';
        ctx.lineWidth = 1.5;
        ctx.beginPath();
        ctx.moveTo(cx, cy);
        ctx.lineTo(cx + Math.cos(angle) * radius, cy + Math.sin(angle) * radius);
        ctx.stroke();
      }

      const [bx, , bz] = state.xyz;
      const [zx, zz] = state.zone;
      const scale = radius / 160_000;

      // Safe Zone ring & center relative to bot
      if (state.phase === 'in_match') {
        const zDx = Math.max(-radius, Math.min(radius, (zx - bx) * scale));
        const zDz = Math.max(-radius, Math.min(radius, (zz - bz) * scale));
        const zoneScreenX = cx + zDx;
        const zoneScreenY = cy + zDz;

        ctx.strokeStyle = 'rgba(56, 189, 248, 0.65)';
        ctx.setLineDash([4, 4]);
        ctx.beginPath();
        ctx.arc(zoneScreenX, zoneScreenY, Math.max(18, radius * 0.48), 0, Math.PI * 2);
        ctx.stroke();
        ctx.setLineDash([]);

        // Vector from bot to safe zone
        ctx.strokeStyle = 'rgba(56, 189, 248, 0.35)';
        ctx.beginPath();
        ctx.moveTo(cx, cy);
        ctx.lineTo(zoneScreenX, zoneScreenY);
        ctx.stroke();

        ctx.fillStyle = '#38BDF8';
        ctx.beginPath();
        ctx.arc(zoneScreenX, zoneScreenY, 3, 0, Math.PI * 2);
        ctx.fill();

        // Tracked entities
        for (const ent of state.tracked_entities) {
          const ex = cx + (ent.x - bx) * scale;
          const ez = cy + (ent.z - bz) * scale;
          if (Math.hypot(ex - cx, ez - cy) > radius) continue;
          const isLocked = state.locked_slot === ent.slot;
          ctx.fillStyle = isLocked ? '#F59E0B' : '#F43F5E';
          ctx.beginPath();
          ctx.arc(ex, ez, isLocked ? 4.5 : 3, 0, Math.PI * 2);
          ctx.fill();
        }
      }

      // Bot Center Marker
      ctx.fillStyle = state.running ? '#10B981' : '#64748B';
      ctx.beginPath();
      ctx.arc(cx, cy, 5, 0, Math.PI * 2);
      ctx.fill();
      ctx.strokeStyle = 'rgba(255,255,255,0.6)';
      ctx.lineWidth = 1.5;
      ctx.stroke();

      ctx.restore();
      animId = requestAnimationFrame(render);
    };

    animId = requestAnimationFrame(render);
    return () => cancelAnimationFrame(animId);
  }, [state]);

  return (
    <div className="relative h-64 w-full overflow-hidden rounded-lg border border-slate-800/80 bg-[#0B101B]">
      <canvas ref={canvasRef} className="h-full w-full" />
      <div className="pointer-events-none absolute top-2.5 left-3 flex items-center gap-3 text-[11px] font-mono text-slate-400">
        <span>XYZ ({state.xyz[0]}, {state.xyz[1]}, {state.xyz[2]})</span>
      </div>
      <div className="pointer-events-none absolute bottom-2.5 left-3 right-3 flex items-center justify-between text-[11px] font-mono text-slate-400">
        <span>SAFE ZONE: {state.zone_dist}m</span>
        <span>ENTITIES: {state.entities} · PHASE: {state.move_mode}</span>
      </div>
    </div>
  );
}
