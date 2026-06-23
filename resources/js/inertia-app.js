import { createApp, h } from 'vue'
import { createInertiaApp } from '@inertiajs/vue3'
import { resolvePageComponent } from 'laravel-vite-plugin/inertia-helpers'

import './assets/silab.css';

createInertiaApp({
  title: (title) => {
    const metaApp = document.querySelector('meta[name="application-name"]');
    const appName = metaApp ? metaApp.content : 'SILAB';
    return title ? `${title} – ${appName}` : appName;
  },

  resolve: (name) =>
    resolvePageComponent(
      `./inertia-pages/${name}.vue`,
      import.meta.glob('./inertia-pages/**/*.vue')
    ),

  setup({ el, App, props, plugin }) {
    return createApp({ render: () => h(App, props) })
      .use(plugin)
      .mount(el)
  },

  progress: {
    color: '#3b82f6',
  },
})
