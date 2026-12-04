<script setup lang="ts">
import { computed, onMounted, onUnmounted, ref, watch } from "vue";
import { on, ready, send } from "../bridge";
import type { Init, List, Vehicle } from "./types";

const info = ref<Init>({ title: "Garage", keeps: "", atHouse: false, bank: 0 });
const rows = ref<Vehicle[]>([]);
const bank = ref(0);
const loaded = ref(false);
const busy = ref(false);
const selectedId = ref<string | null>(null);
const confirmSell = ref(false);
const search = ref("");

const money = (n: number) => "$" + Math.round(n).toLocaleString("en-US");
const statusText: Record<string, string> = { garaged: "In the garage", spawned: "Out", impounded: "Impounded" };

const shown = computed(() => {
  const q = search.value.trim().toLowerCase();
  return q ? rows.value.filter((r) => r.name.toLowerCase().includes(q) || r.plate.toLowerCase().includes(q)) : rows.value;
});
const selected = computed(() => rows.value.find((r) => r.id === selectedId.value) ?? null);

watch(selectedId, () => (confirmSell.value = false));

const offs = [
  on("init", (m) => {
    info.value = m as unknown as Init;
    bank.value = info.value.bank;
  }),
  on("list", (m) => {
    const l = m as unknown as List;
    rows.value = l.rows ?? [];
    bank.value = l.bank;
    loaded.value = true;
    busy.value = false;
    confirmSell.value = false;
    if (!rows.value.some((r) => r.id === selectedId.value)) selectedId.value = rows.value[0]?.id ?? null;
  }),
];

function act(type: string, data: Record<string, unknown> = {}) {
  if (busy.value) return;
  busy.value = true;
  send(type, data);
  // The game answers with a new list; if it doesn't (refused, with a toast), unlock anyway.
  window.setTimeout(() => (busy.value = false), 2500);
}
const takeOut = () => selected.value && act("retrieve", { id: selected.value.id });
const store = () => act("store");
function sell() {
  if (!selected.value) return;
  if (!confirmSell.value) return void (confirmSell.value = true);
  act("sell", { id: selected.value.id });
}
const close = () => send("close");

function onKey(e: KeyboardEvent) {
  if (e.key === "Escape") return close();
  if (e.key === "ArrowDown" || e.key === "ArrowUp") {
    const list = shown.value;
    if (!list.length) return;
    const i = list.findIndex((r) => r.id === selectedId.value);
    const next = e.key === "ArrowDown" ? Math.min(list.length - 1, i + 1) : Math.max(0, i - 1);
    selectedId.value = list[next].id;
    e.preventDefault();
  }
  if (e.key === "Enter" && selected.value?.status !== "spawned") takeOut();
}

onMounted(() => {
  window.addEventListener("keydown", onKey);
  ready();
});
onUnmounted(() => {
  window.removeEventListener("keydown", onKey);
  offs.forEach((off) => off());
});
</script>

<template>
  <div class="garage">
    <header>
      <div>
        <h1>{{ info.title }}</h1>
        <p v-if="info.keeps" class="muted">Keeps {{ info.keeps }}</p>
      </div>
      <div class="bank"><span class="muted">Bank</span> <strong>{{ money(bank) }}</strong></div>
      <button class="x" title="Close (Esc)" @click="close">✕</button>
    </header>

    <div class="body">
      <section class="list">
        <input v-model="search" class="search" placeholder="Search name or plate" />
        <div v-if="!loaded" class="empty muted">Loading the vehicles…</div>
        <div v-else-if="!rows.length" class="empty muted">No {{ info.keeps || "vehicles" }} here yet. Buy one at a shop, or store one you've parked nearby.</div>
        <ul v-else>
          <li
            v-for="r in shown"
            :key="r.id"
            :class="{ on: r.id === selectedId }"
            @click="selectedId = r.id"
            @dblclick="r.status !== 'spawned' && takeOut()"
          >
            <span class="icon" :data-kind="r.kind" aria-hidden="true"></span>
            <span class="name">{{ r.name }}</span>
            <span class="plate">{{ r.plate }}</span>
            <span class="chip" :class="r.status">{{ statusText[r.status] ?? r.status }}</span>
          </li>
        </ul>
      </section>

      <section class="details">
        <template v-if="selected">
          <h2>{{ selected.name }}</h2>
          <dl>
            <dt>Plate</dt>
            <dd>{{ selected.plate }}</dd>
            <dt>Status</dt>
            <dd :class="selected.status">{{ statusText[selected.status] ?? selected.status }}</dd>
            <template v-if="selected.trunk > 0">
              <dt>Trunk</dt>
              <dd>{{ selected.trunk }}</dd>
            </template>
            <template v-if="selected.status === 'impounded'">
              <dt>Release fee</dt>
              <dd class="impounded">{{ money(selected.fee) }}</dd>
            </template>
            <template v-if="!info.atHouse && selected.sell > 0">
              <dt>Sells for</dt>
              <dd class="accent">{{ money(selected.sell) }}</dd>
            </template>
          </dl>
          <p class="muted note">
            <template v-if="selected.status === 'garaged'">Take it out and it appears at the spawn point, locked, with what's in its trunk.</template>
            <template v-else-if="selected.status === 'spawned'">It's out somewhere on the map. Store it at any garage that keeps it.</template>
            <template v-else-if="selected.status === 'impounded'">The police impounded it. The release fee comes from your bank.</template>
          </p>
          <div v-if="confirmSell" class="confirm">
            Sell your {{ selected.name }} ({{ selected.plate }}) for <strong class="accent">{{ money(selected.sell) }}</strong>? It's gone for good.
          </div>
        </template>
        <p v-else class="muted note">Pick a vehicle.</p>
      </section>
    </div>

    <footer>
      <button class="primary" :disabled="busy || !selected || selected.status === 'spawned'" @click="takeOut">
        {{ selected?.status === "impounded" ? `Pay ${money(selected.fee)} and take out` : "Take out" }}
      </button>
      <button :disabled="busy" @click="store">Store nearby vehicle</button>
      <span class="grow"></span>
      <button
        v-if="!info.atHouse"
        :class="confirmSell ? 'danger' : ''"
        :disabled="busy || !selected || selected.status !== 'garaged' || selected.sell <= 0"
        @click="sell"
      >
        {{ confirmSell ? "Yes, sell it" : "Sell" }}
      </button>
      <button v-if="confirmSell" @click="confirmSell = false">Cancel</button>
      <button @click="close">Close</button>
    </footer>
  </div>
</template>

<style lang="scss">
@use "../styles/tokens" as *;
@include reset;
</style>

<style scoped lang="scss">
@use "../styles/tokens" as *;

.garage {
  display: flex;
  flex-direction: column;
  height: 100vh;
  background: $panel;
  border-top: 3px solid $accent;
}
header {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 14px 18px 10px;
  border-bottom: 1px solid $line;
  h1 {
    margin: 0;
    font-size: 22px;
    letter-spacing: 0.06em;
    text-transform: uppercase;
  }
  p {
    margin: 2px 0 0;
    font-size: 13px;
  }
  .bank {
    margin-left: auto;
    font-size: 16px;
  }
  .x {
    background: none;
    border: 0;
    color: $muted;
    font-size: 18px;
    cursor: pointer;
    &:hover {
      color: $text;
    }
  }
}
.muted {
  color: $muted;
}
.accent {
  color: $accent;
}
.body {
  flex: 1;
  display: grid;
  grid-template-columns: 1.35fr 1fr;
  min-height: 0;
}
.list {
  display: flex;
  flex-direction: column;
  min-height: 0;
  border-right: 1px solid $line;
  padding: 10px;
  .search {
    background: $panel-2;
    border: 1px solid $line;
    border-radius: $radius;
    color: $text;
    padding: 7px 10px;
    margin-bottom: 8px;
    font: inherit;
    outline: none;
    user-select: text;
    &:focus {
      border-color: $accent;
    }
  }
  ul {
    list-style: none;
    margin: 0;
    padding: 0;
    overflow-y: auto;
  }
  li {
    display: grid;
    grid-template-columns: 22px 1fr auto auto;
    align-items: center;
    gap: 10px;
    padding: 8px 10px;
    border-radius: $radius;
    cursor: pointer;
    &:hover {
      background: $panel-2;
    }
    &.on {
      background: $panel-2;
      box-shadow: inset 3px 0 0 $accent;
    }
  }
  .name {
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .plate {
    color: $muted;
    font-variant-numeric: tabular-nums;
  }
  .empty {
    padding: 18px 8px;
  }
}
.icon {
  width: 18px;
  height: 18px;
  background: $muted;
  mask: var(--icon) center / contain no-repeat;
  --icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M5 11l1.5-4.5A2 2 0 0 1 8.4 5h7.2a2 2 0 0 1 1.9 1.5L19 11a2 2 0 0 1 2 2v4h-2v1.5a1.5 1.5 0 0 1-3 0V17H8v1.5a1.5 1.5 0 0 1-3 0V17H3v-4a2 2 0 0 1 2-2zm2.1 0h9.8l-1.2-3.6a.6.6 0 0 0-.6-.4H8.9a.6.6 0 0 0-.6.4zM6.5 15a1.5 1.5 0 1 0 0-3 1.5 1.5 0 0 0 0 3zm11 0a1.5 1.5 0 1 0 0-3 1.5 1.5 0 0 0 0 3z'/%3E%3C/svg%3E");
  &[data-kind="air"] {
    --icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M2 5h20v2h-9v2h3a5 5 0 0 1 5 5v1h-3l-2 2H8a5 5 0 0 1-5-5 3 3 0 0 1 3-3h5V7H2zm4 6a1 1 0 0 0-1 1 3 3 0 0 0 3 3h5.2l2-2H19a3 3 0 0 0-3-3zM9 19h9v2H9z'/%3E%3C/svg%3E");
  }
  &[data-kind="ship"] {
    --icon: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath d='M11 3h2v3h4l2 6 2 1-2.6 5.3A4 4 0 0 1 12 18a4 4 0 0 1-6.4.3L3 13l2-1 2-6h4zM8.4 8l-1.2 3.6L12 9.5l4.8 2.1L15.6 8zM2 20c1.5 0 2.4-.5 3.3-1.1.9.6 2.1 1.1 3.7 1.1s2.8-.5 3.7-1.1c.9.6 2.1 1.1 3.6 1.1s2.8-.5 3.7-1.1c.9.6 1.6 1.1 2 1.1v2c-1.4 0-2.6-.4-3.7-1-1 .6-2.3 1-3.9 1s-2.8-.4-3.7-1c-1 .6-2.3 1-3.9 1S3.9 21.6 3 21c-.3.2-.6.4-1 .5z'/%3E%3C/svg%3E");
  }
}
.chip {
  font-size: 12px;
  padding: 2px 8px;
  border-radius: 999px;
  background: rgba($good, 0.14);
  color: $good;
  white-space: nowrap;
  &.spawned {
    background: rgba($muted, 0.16);
    color: $muted;
  }
  &.impounded {
    background: rgba($bad, 0.14);
    color: $bad;
  }
}
.details {
  padding: 14px 18px;
  overflow-y: auto;
  h2 {
    margin: 0 0 10px;
    font-size: 20px;
  }
  dl {
    display: grid;
    grid-template-columns: auto 1fr;
    gap: 6px 16px;
    margin: 0 0 12px;
  }
  dt {
    color: $muted;
  }
  dd {
    margin: 0;
    &.garaged {
      color: $good;
    }
    &.impounded {
      color: $bad;
    }
    &.spawned {
      color: $muted;
    }
  }
  .note {
    line-height: 1.45;
  }
  .confirm {
    margin-top: 12px;
    padding: 10px 12px;
    border: 1px solid rgba($bad, 0.5);
    background: rgba($bad, 0.08);
    border-radius: $radius;
    line-height: 1.45;
  }
}
footer {
  display: flex;
  gap: 8px;
  padding: 10px 18px 14px;
  border-top: 1px solid $line;
  .grow {
    flex: 1;
  }
  button {
    background: $panel-2;
    border: 1px solid $line;
    color: $text;
    padding: 8px 14px;
    border-radius: $radius;
    cursor: pointer;
    &:hover:not(:disabled) {
      border-color: $muted;
    }
    &:disabled {
      opacity: 0.4;
      cursor: default;
    }
    &.primary {
      background: $accent;
      border-color: $accent;
      color: #1a1405;
      font-weight: 700;
    }
    &.danger {
      background: $bad;
      border-color: $bad;
      color: #1d0806;
      font-weight: 700;
    }
  }
}
</style>
