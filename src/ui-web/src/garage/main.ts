import { createApp } from "vue";
import Garage from "./Garage.vue";
import { inArma } from "../bridge";
import { installMock } from "./mock";

if (!inArma) installMock();
createApp(Garage).mount("#app");
